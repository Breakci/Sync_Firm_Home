#include "mainwindow.h"
#include <QIntValidator>
#include <QLineEdit>
#include <QtSerialPort/QSerialPortInfo>
#include <QMessageBox>
#include <math.h>
#include "ui_mainwindow.h"

static const char blankString[] = QT_TRANSLATE_NOOP("SettingsDialog", "N/A");

MainWindow::MainWindow(QWidget *parent) :
    QMainWindow(parent),
    ui(new Ui::MainWindow)
{
    ui->setupUi(this);

    intValidator = new QIntValidator(0, 4000000, this);

    ui->baudRateBox->setInsertPolicy(QComboBox::NoInsert);

    status = new QLabel;
    ui->statusBar->addWidget(status);

    serial = new QSerialPort(this);

    connect(ui->ConnectButton, &QPushButton::clicked,
            this, &MainWindow::port_connect);

    connect(ui->DisconnectButton, &QPushButton::clicked,
            this, &MainWindow::closeSerialPort);

    connect(ui->send_tx_data, &QPushButton::clicked,
            this, &MainWindow::tx_data_send);

    connect(serial, &QSerialPort::readyRead,
            this, &MainWindow::rx_data_get);

    connect(ui->rx_data_text_clear_Button, &QPushButton::clicked,
            this, &MainWindow::rx_data_clear);


    connect(ui->serialPortInfoListBox, static_cast<void (QComboBox::*)(int)>(&QComboBox::currentIndexChanged),
            this, &MainWindow::showPortInfo);
    connect(ui->baudRateBox,  static_cast<void (QComboBox::*)(int)>(&QComboBox::currentIndexChanged),
            this, &MainWindow::checkCustomBaudRatePolicy);
    connect(ui->serialPortInfoListBox,  static_cast<void (QComboBox::*)(int)>(&QComboBox::currentIndexChanged),
            this, &MainWindow::checkCustomDevicePathPolicy);

    fillPortsParameters();
    fillPortsInfo();

    updateSettings();

    ui->rx_data_text->setLineWrapMode(QTextEdit::WidgetWidth);

}

MainWindow::~MainWindow()
{
    delete ui;
}


MainWindow::Settings MainWindow::settings() const
{
    return currentSettings;
}

void MainWindow::showPortInfo(int idx)
{
    if (idx == -1)
        return;

    QStringList list = ui->serialPortInfoListBox->itemData(idx).toStringList();
    ui->descriptionLabel->setText(tr("Description: %1").arg(list.count() > 1 ? list.at(1) : tr(blankString)));
    ui->manufacturerLabel->setText(tr("Manufacturer: %1").arg(list.count() > 2 ? list.at(2) : tr(blankString)));
    ui->serialNumberLabel->setText(tr("Serial number: %1").arg(list.count() > 3 ? list.at(3) : tr(blankString)));
    ui->locationLabel->setText(tr("Location: %1").arg(list.count() > 4 ? list.at(4) : tr(blankString)));
    ui->vidLabel->setText(tr("Vendor Identifier: %1").arg(list.count() > 5 ? list.at(5) : tr(blankString)));
    ui->pidLabel->setText(tr("Product Identifier: %1").arg(list.count() > 6 ? list.at(6) : tr(blankString)));
}

void MainWindow::port_connect()
{
    updateSettings();
    openSerialPort();
}

void MainWindow::checkCustomBaudRatePolicy(int idx)
{
    bool isCustomBaudRate = !ui->baudRateBox->itemData(idx).isValid();
    ui->baudRateBox->setEditable(isCustomBaudRate);
    if (isCustomBaudRate) {
        ui->baudRateBox->clearEditText();
        QLineEdit *edit = ui->baudRateBox->lineEdit();
        edit->setValidator(intValidator);
    }
}

void MainWindow::checkCustomDevicePathPolicy(int idx)
{
    bool isCustomPath = !ui->serialPortInfoListBox->itemData(idx).isValid();
    ui->serialPortInfoListBox->setEditable(isCustomPath);
    if (isCustomPath)
        ui->serialPortInfoListBox->clearEditText();
}

void MainWindow::fillPortsParameters()
{
    ui->baudRateBox->addItem(QStringLiteral("9600"), QSerialPort::Baud9600);
    ui->baudRateBox->addItem(QStringLiteral("19200"), QSerialPort::Baud19200);
    ui->baudRateBox->addItem(QStringLiteral("38400"), QSerialPort::Baud38400);
    ui->baudRateBox->addItem(QStringLiteral("115200"), QSerialPort::Baud115200);
    ui->baudRateBox->addItem(tr("Custom"));

    ui->dataBitsBox->addItem(QStringLiteral("5"), QSerialPort::Data5);
    ui->dataBitsBox->addItem(QStringLiteral("6"), QSerialPort::Data6);
    ui->dataBitsBox->addItem(QStringLiteral("7"), QSerialPort::Data7);
    ui->dataBitsBox->addItem(QStringLiteral("8"), QSerialPort::Data8);
    ui->dataBitsBox->setCurrentIndex(3);

    ui->parityBox->addItem(tr("None"), QSerialPort::NoParity);
    ui->parityBox->addItem(tr("Even"), QSerialPort::EvenParity);
    ui->parityBox->addItem(tr("Odd"), QSerialPort::OddParity);
    ui->parityBox->addItem(tr("Mark"), QSerialPort::MarkParity);
    ui->parityBox->addItem(tr("Space"), QSerialPort::SpaceParity);

    ui->stopBitsBox->addItem(QStringLiteral("1"), QSerialPort::OneStop);
#ifdef Q_OS_WIN
    ui->stopBitsBox->addItem(tr("1.5"), QSerialPort::OneAndHalfStop);
#endif
    ui->stopBitsBox->addItem(QStringLiteral("2"), QSerialPort::TwoStop);

    ui->flowControlBox->addItem(tr("None"), QSerialPort::NoFlowControl);
    ui->flowControlBox->addItem(tr("RTS/CTS"), QSerialPort::HardwareControl);
    ui->flowControlBox->addItem(tr("XON/XOFF"), QSerialPort::SoftwareControl);
}

void MainWindow::fillPortsInfo()
{
    ui->serialPortInfoListBox->clear();
    QString description;
    QString manufacturer;
    QString serialNumber;
    const auto infos = QSerialPortInfo::availablePorts();
    for (const QSerialPortInfo &info : infos) {
        QStringList list;
        description = info.description();
        manufacturer = info.manufacturer();
        serialNumber = info.serialNumber();
        list << info.portName()
             << (!description.isEmpty() ? description : blankString)
             << (!manufacturer.isEmpty() ? manufacturer : blankString)
             << (!serialNumber.isEmpty() ? serialNumber : blankString)
             << info.systemLocation()
             << (info.vendorIdentifier() ? QString::number(info.vendorIdentifier(), 16) : blankString)
             << (info.productIdentifier() ? QString::number(info.productIdentifier(), 16) : blankString);

        ui->serialPortInfoListBox->addItem(list.first(), list);
    }

    ui->serialPortInfoListBox->addItem(tr("Custom"));
}

void MainWindow::updateSettings()
{
    currentSettings.name = ui->serialPortInfoListBox->currentText();

    if (ui->baudRateBox->currentIndex() == 4) {
        currentSettings.baudRate = ui->baudRateBox->currentText().toInt();
    } else {
        currentSettings.baudRate = static_cast<QSerialPort::BaudRate>(
                    ui->baudRateBox->itemData(ui->baudRateBox->currentIndex()).toInt());
    }
    currentSettings.stringBaudRate = QString::number(currentSettings.baudRate);

    currentSettings.dataBits = static_cast<QSerialPort::DataBits>(
                ui->dataBitsBox->itemData(ui->dataBitsBox->currentIndex()).toInt());
    currentSettings.stringDataBits = ui->dataBitsBox->currentText();

    currentSettings.parity = static_cast<QSerialPort::Parity>(
                ui->parityBox->itemData(ui->parityBox->currentIndex()).toInt());
    currentSettings.stringParity = ui->parityBox->currentText();

    currentSettings.stopBits = static_cast<QSerialPort::StopBits>(
                ui->stopBitsBox->itemData(ui->stopBitsBox->currentIndex()).toInt());
    currentSettings.stringStopBits = ui->stopBitsBox->currentText();

    currentSettings.flowControl = static_cast<QSerialPort::FlowControl>(
                ui->flowControlBox->itemData(ui->flowControlBox->currentIndex()).toInt());
    currentSettings.stringFlowControl = ui->flowControlBox->currentText();

    currentSettings.localEchoEnabled = ui->localEchoCheckBox->isChecked();
}

/*----------------------------------------------------------------------------------*/
/*----------------------------------------------------------------------------------*/
/*----------------------------------------------------------------------------------*/
void MainWindow::showStatusMessage(const QString &message)
{
    status->setText(message);
}

/*Serial Connect*/
void MainWindow::openSerialPort()
{
    auto p = settings();
    serial->setPortName(p.name);
    serial->setBaudRate(p.baudRate);
    serial->setDataBits(p.dataBits);
    serial->setParity(p.parity);
    serial->setStopBits(p.stopBits);
    serial->setFlowControl(p.flowControl);
    if (serial->open(QIODevice::ReadWrite)) {
        ui->ConnectButton->setEnabled(false);
        ui->DisconnectButton->setEnabled(true);
        ui->selectBox->setEnabled(false);
        ui->parametersBox->setEnabled(false);

        showStatusMessage(tr("Connected to %1 : %2, %3, %4, %5, %6")
                          .arg(p.name).arg(p.stringBaudRate).arg(p.stringDataBits)
                          .arg(p.stringParity).arg(p.stringStopBits).arg(p.stringFlowControl));
    } else {
        QMessageBox::critical(this, tr("Error"), serial->errorString());

        showStatusMessage(tr("Open error"));
    }
}

void MainWindow::closeSerialPort()
{
    if (serial->isOpen())
        serial->close();

    ui->selectBox->setEnabled(true);
    ui->parametersBox->setEnabled(true);
    ui->ConnectButton->setEnabled(true);

    showStatusMessage(tr("Disconnected"));
}

/*Sending*/
void MainWindow::tx_data_send()
{
    QByteArray tx_data;
        //获取输入窗口sendData的数据
        QString Data = ui->tx_data_text->toPlainText();
        if(!ui->checkBox_x16_format_send->isChecked())    tx_data = Data.toUtf8();//转换成utf8格式的字节流发送
        else                                              tx_data = QByteArray::fromHex (Data.toLatin1().data());//按十六进制编码发送
        // 写入发送缓存区
        serial->write(tx_data);

}

bool OK ;
/*Reading*/
void MainWindow::rx_data_get()
{
    /*读取串口收到的数据*/
    QByteArray byte_data = serial->readAll();
    QString strDisplay;
    QString str = byte_data.toHex().data();
            str = str.toUpper();//转换为大写
            for(int i = 0;i<str.length();i+=2)
                    {
                        QString st = str.mid(i,2);//返回一个字符串 从指定位置返回n个字符
                        strDisplay += st;
                        strDisplay += " ";//每个字节中间的空格
                    }

    ui->rx_data_text->insertPlainText(strDisplay);
}

void MainWindow::rx_data_clear()
{
    /*读取串口收到的数据*/
    ui->rx_data_text->clear();
}

void MainWindow::on_start_sample_Button_clicked()
{
    QString sample_str = "00";
    QByteArray sample_code= QByteArray::fromHex (sample_str.toLatin1().data());;
        serial->write(sample_code);
}

void MainWindow::on_start_sending_Button_clicked()
{
    const char send_code = 0x01;
        serial->write(&send_code);
}

void MainWindow::on_data_process_button_clicked()
{
    QString all_data = ui->rx_data_text->toPlainText();
    if(all_data.isEmpty())
        return;

    QByteArray all_data_byte = QByteArray::fromHex (all_data.toLatin1().data());

    int data_length = all_data_byte.length();

    if(data_length&0x00000001)
        return;

    data_length = data_length/2 ;
    ui->data_num->clear();
    ui->data_num->insertPlainText(QString::number(data_length,10));



    quint16 all_data_2byte [data_length] = {0};
    int i ;
    for(i=0;i<data_length;i++)
    {
        all_data_2byte[i] = all_data_byte[i*2]*256 + all_data_byte[i*2+1] ;
    }

    long long sum =0;
    for(i=0;i<data_length;i++)
    {
        sum += all_data_2byte[i];
    }
    double average = sum / data_length ;
    ui->data_average->clear();
    ui->data_average->insertPlainText(QString::number(average));

    double sum_decede_ave = 0;
    double decede_average ;
    for(i=0;i<data_length;i++)
    {
        decede_average = all_data_2byte[i] - average ;
        decede_average = decede_average * decede_average ;
        sum_decede_ave += decede_average ;
    }

    sum_decede_ave = sum_decede_ave/(data_length-1);
    sum_decede_ave = sqrt(sum_decede_ave);
    ui->data_sd->clear();
    ui->data_sd->insertPlainText(QString::number(sum_decede_ave));

}
















