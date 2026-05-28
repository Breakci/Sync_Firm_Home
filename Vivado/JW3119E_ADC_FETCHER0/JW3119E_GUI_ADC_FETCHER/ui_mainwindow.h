/********************************************************************************
** Form generated from reading UI file 'mainwindow.ui'
**
** Created by: Qt User Interface Compiler version 5.9.0
**
** WARNING! All changes made in this file will be lost when recompiling UI file!
********************************************************************************/

#ifndef UI_MAINWINDOW_H
#define UI_MAINWINDOW_H

#include <QtCore/QVariant>
#include <QtWidgets/QAction>
#include <QtWidgets/QApplication>
#include <QtWidgets/QButtonGroup>
#include <QtWidgets/QCheckBox>
#include <QtWidgets/QComboBox>
#include <QtWidgets/QGridLayout>
#include <QtWidgets/QGroupBox>
#include <QtWidgets/QHeaderView>
#include <QtWidgets/QLabel>
#include <QtWidgets/QMainWindow>
#include <QtWidgets/QMenu>
#include <QtWidgets/QMenuBar>
#include <QtWidgets/QPushButton>
#include <QtWidgets/QStatusBar>
#include <QtWidgets/QTextEdit>
#include <QtWidgets/QToolBar>
#include <QtWidgets/QVBoxLayout>
#include <QtWidgets/QWidget>

QT_BEGIN_NAMESPACE

class Ui_MainWindow
{
public:
    QAction *actionAuthor_JasonWei;
    QWidget *centralWidget;
    QGroupBox *selectBox;
    QGridLayout *gridLayout;
    QComboBox *serialPortInfoListBox;
    QLabel *descriptionLabel;
    QLabel *manufacturerLabel;
    QLabel *serialNumberLabel;
    QLabel *locationLabel;
    QLabel *vidLabel;
    QLabel *pidLabel;
    QGroupBox *parametersBox;
    QGridLayout *gridLayout_2;
    QLabel *baudRateLabel;
    QComboBox *baudRateBox;
    QLabel *dataBitsLabel;
    QComboBox *dataBitsBox;
    QLabel *parityLabel;
    QComboBox *parityBox;
    QLabel *stopBitsLabel;
    QComboBox *stopBitsBox;
    QLabel *flowControlLabel;
    QComboBox *flowControlBox;
    QPushButton *ConnectButton;
    QGroupBox *additionalOptionsGroupBox;
    QVBoxLayout *verticalLayout;
    QCheckBox *localEchoCheckBox;
    QPushButton *DisconnectButton;
    QTextEdit *rx_data_text;
    QPushButton *rx_data_text_clear_Button;
    QTextEdit *tx_data_text;
    QPushButton *send_tx_data;
    QPushButton *start_sample_Button;
    QPushButton *start_sending_Button;
    QCheckBox *checkBox_x16_format_send;
    QCheckBox *checkBox_x16_format_get;
    QPushButton *data_process_button;
    QTextEdit *data_average;
    QTextEdit *data_sd;
    QLabel *label;
    QLabel *label_2;
    QLabel *label_3;
    QTextEdit *data_num;
    QMenuBar *menuBar;
    QMenu *menuAbout;
    QToolBar *mainToolBar;
    QStatusBar *statusBar;

    void setupUi(QMainWindow *MainWindow)
    {
        if (MainWindow->objectName().isEmpty())
            MainWindow->setObjectName(QStringLiteral("MainWindow"));
        MainWindow->resize(1239, 633);
        actionAuthor_JasonWei = new QAction(MainWindow);
        actionAuthor_JasonWei->setObjectName(QStringLiteral("actionAuthor_JasonWei"));
        centralWidget = new QWidget(MainWindow);
        centralWidget->setObjectName(QStringLiteral("centralWidget"));
        selectBox = new QGroupBox(centralWidget);
        selectBox->setObjectName(QStringLiteral("selectBox"));
        selectBox->setGeometry(QRect(10, 10, 331, 160));
        gridLayout = new QGridLayout(selectBox);
        gridLayout->setSpacing(6);
        gridLayout->setContentsMargins(11, 11, 11, 11);
        gridLayout->setObjectName(QStringLiteral("gridLayout"));
        serialPortInfoListBox = new QComboBox(selectBox);
        serialPortInfoListBox->setObjectName(QStringLiteral("serialPortInfoListBox"));
        QSizePolicy sizePolicy(QSizePolicy::Preferred, QSizePolicy::Fixed);
        sizePolicy.setHorizontalStretch(0);
        sizePolicy.setVerticalStretch(0);
        sizePolicy.setHeightForWidth(serialPortInfoListBox->sizePolicy().hasHeightForWidth());
        serialPortInfoListBox->setSizePolicy(sizePolicy);

        gridLayout->addWidget(serialPortInfoListBox, 0, 0, 1, 1);

        descriptionLabel = new QLabel(selectBox);
        descriptionLabel->setObjectName(QStringLiteral("descriptionLabel"));

        gridLayout->addWidget(descriptionLabel, 1, 0, 1, 1);

        manufacturerLabel = new QLabel(selectBox);
        manufacturerLabel->setObjectName(QStringLiteral("manufacturerLabel"));

        gridLayout->addWidget(manufacturerLabel, 2, 0, 1, 1);

        serialNumberLabel = new QLabel(selectBox);
        serialNumberLabel->setObjectName(QStringLiteral("serialNumberLabel"));

        gridLayout->addWidget(serialNumberLabel, 3, 0, 1, 1);

        locationLabel = new QLabel(selectBox);
        locationLabel->setObjectName(QStringLiteral("locationLabel"));

        gridLayout->addWidget(locationLabel, 4, 0, 1, 1);

        vidLabel = new QLabel(selectBox);
        vidLabel->setObjectName(QStringLiteral("vidLabel"));

        gridLayout->addWidget(vidLabel, 5, 0, 1, 1);

        pidLabel = new QLabel(selectBox);
        pidLabel->setObjectName(QStringLiteral("pidLabel"));

        gridLayout->addWidget(pidLabel, 6, 0, 1, 1);

        parametersBox = new QGroupBox(centralWidget);
        parametersBox->setObjectName(QStringLiteral("parametersBox"));
        parametersBox->setGeometry(QRect(10, 170, 251, 160));
        gridLayout_2 = new QGridLayout(parametersBox);
        gridLayout_2->setSpacing(6);
        gridLayout_2->setContentsMargins(11, 11, 11, 11);
        gridLayout_2->setObjectName(QStringLiteral("gridLayout_2"));
        baudRateLabel = new QLabel(parametersBox);
        baudRateLabel->setObjectName(QStringLiteral("baudRateLabel"));

        gridLayout_2->addWidget(baudRateLabel, 0, 0, 1, 1);

        baudRateBox = new QComboBox(parametersBox);
        baudRateBox->setObjectName(QStringLiteral("baudRateBox"));

        gridLayout_2->addWidget(baudRateBox, 0, 1, 1, 1);

        dataBitsLabel = new QLabel(parametersBox);
        dataBitsLabel->setObjectName(QStringLiteral("dataBitsLabel"));

        gridLayout_2->addWidget(dataBitsLabel, 1, 0, 1, 1);

        dataBitsBox = new QComboBox(parametersBox);
        dataBitsBox->setObjectName(QStringLiteral("dataBitsBox"));

        gridLayout_2->addWidget(dataBitsBox, 1, 1, 1, 1);

        parityLabel = new QLabel(parametersBox);
        parityLabel->setObjectName(QStringLiteral("parityLabel"));

        gridLayout_2->addWidget(parityLabel, 2, 0, 1, 1);

        parityBox = new QComboBox(parametersBox);
        parityBox->setObjectName(QStringLiteral("parityBox"));

        gridLayout_2->addWidget(parityBox, 2, 1, 1, 1);

        stopBitsLabel = new QLabel(parametersBox);
        stopBitsLabel->setObjectName(QStringLiteral("stopBitsLabel"));

        gridLayout_2->addWidget(stopBitsLabel, 3, 0, 1, 1);

        stopBitsBox = new QComboBox(parametersBox);
        stopBitsBox->setObjectName(QStringLiteral("stopBitsBox"));

        gridLayout_2->addWidget(stopBitsBox, 3, 1, 1, 1);

        flowControlLabel = new QLabel(parametersBox);
        flowControlLabel->setObjectName(QStringLiteral("flowControlLabel"));

        gridLayout_2->addWidget(flowControlLabel, 4, 0, 1, 1);

        flowControlBox = new QComboBox(parametersBox);
        flowControlBox->setObjectName(QStringLiteral("flowControlBox"));

        gridLayout_2->addWidget(flowControlBox, 4, 1, 1, 1);

        ConnectButton = new QPushButton(centralWidget);
        ConnectButton->setObjectName(QStringLiteral("ConnectButton"));
        ConnectButton->setGeometry(QRect(10, 400, 151, 31));
        additionalOptionsGroupBox = new QGroupBox(centralWidget);
        additionalOptionsGroupBox->setObjectName(QStringLiteral("additionalOptionsGroupBox"));
        additionalOptionsGroupBox->setGeometry(QRect(10, 340, 309, 51));
        verticalLayout = new QVBoxLayout(additionalOptionsGroupBox);
        verticalLayout->setSpacing(6);
        verticalLayout->setContentsMargins(11, 11, 11, 11);
        verticalLayout->setObjectName(QStringLiteral("verticalLayout"));
        localEchoCheckBox = new QCheckBox(additionalOptionsGroupBox);
        localEchoCheckBox->setObjectName(QStringLiteral("localEchoCheckBox"));
        localEchoCheckBox->setChecked(true);

        verticalLayout->addWidget(localEchoCheckBox);

        DisconnectButton = new QPushButton(centralWidget);
        DisconnectButton->setObjectName(QStringLiteral("DisconnectButton"));
        DisconnectButton->setGeometry(QRect(170, 400, 151, 31));
        rx_data_text = new QTextEdit(centralWidget);
        rx_data_text->setObjectName(QStringLiteral("rx_data_text"));
        rx_data_text->setGeometry(QRect(350, 10, 861, 161));
        rx_data_text_clear_Button = new QPushButton(centralWidget);
        rx_data_text_clear_Button->setObjectName(QStringLiteral("rx_data_text_clear_Button"));
        rx_data_text_clear_Button->setGeometry(QRect(350, 180, 151, 31));
        tx_data_text = new QTextEdit(centralWidget);
        tx_data_text->setObjectName(QStringLiteral("tx_data_text"));
        tx_data_text->setGeometry(QRect(340, 440, 171, 51));
        send_tx_data = new QPushButton(centralWidget);
        send_tx_data->setObjectName(QStringLiteral("send_tx_data"));
        send_tx_data->setGeometry(QRect(520, 460, 151, 31));
        start_sample_Button = new QPushButton(centralWidget);
        start_sample_Button->setObjectName(QStringLiteral("start_sample_Button"));
        start_sample_Button->setGeometry(QRect(520, 500, 151, 31));
        start_sending_Button = new QPushButton(centralWidget);
        start_sending_Button->setObjectName(QStringLiteral("start_sending_Button"));
        start_sending_Button->setGeometry(QRect(520, 540, 151, 31));
        checkBox_x16_format_send = new QCheckBox(centralWidget);
        checkBox_x16_format_send->setObjectName(QStringLiteral("checkBox_x16_format_send"));
        checkBox_x16_format_send->setGeometry(QRect(520, 440, 81, 16));
        checkBox_x16_format_get = new QCheckBox(centralWidget);
        checkBox_x16_format_get->setObjectName(QStringLiteral("checkBox_x16_format_get"));
        checkBox_x16_format_get->setGeometry(QRect(510, 190, 81, 16));
        data_process_button = new QPushButton(centralWidget);
        data_process_button->setObjectName(QStringLiteral("data_process_button"));
        data_process_button->setGeometry(QRect(600, 180, 151, 31));
        data_average = new QTextEdit(centralWidget);
        data_average->setObjectName(QStringLiteral("data_average"));
        data_average->setGeometry(QRect(520, 270, 71, 31));
        data_sd = new QTextEdit(centralWidget);
        data_sd->setObjectName(QStringLiteral("data_sd"));
        data_sd->setGeometry(QRect(650, 270, 71, 31));
        label = new QLabel(centralWidget);
        label->setObjectName(QStringLiteral("label"));
        label->setGeometry(QRect(540, 310, 54, 12));
        label_2 = new QLabel(centralWidget);
        label_2->setObjectName(QStringLiteral("label_2"));
        label_2->setGeometry(QRect(670, 310, 54, 12));
        label_3 = new QLabel(centralWidget);
        label_3->setObjectName(QStringLiteral("label_3"));
        label_3->setGeometry(QRect(410, 310, 54, 12));
        data_num = new QTextEdit(centralWidget);
        data_num->setObjectName(QStringLiteral("data_num"));
        data_num->setGeometry(QRect(390, 270, 71, 31));
        MainWindow->setCentralWidget(centralWidget);
        menuBar = new QMenuBar(MainWindow);
        menuBar->setObjectName(QStringLiteral("menuBar"));
        menuBar->setGeometry(QRect(0, 0, 1239, 23));
        menuAbout = new QMenu(menuBar);
        menuAbout->setObjectName(QStringLiteral("menuAbout"));
        MainWindow->setMenuBar(menuBar);
        mainToolBar = new QToolBar(MainWindow);
        mainToolBar->setObjectName(QStringLiteral("mainToolBar"));
        MainWindow->addToolBar(Qt::TopToolBarArea, mainToolBar);
        statusBar = new QStatusBar(MainWindow);
        statusBar->setObjectName(QStringLiteral("statusBar"));
        MainWindow->setStatusBar(statusBar);

        menuBar->addAction(menuAbout->menuAction());
        menuAbout->addAction(actionAuthor_JasonWei);

        retranslateUi(MainWindow);

        QMetaObject::connectSlotsByName(MainWindow);
    } // setupUi

    void retranslateUi(QMainWindow *MainWindow)
    {
        MainWindow->setWindowTitle(QApplication::translate("MainWindow", "JW3119E_ADC_FETCHER", Q_NULLPTR));
        actionAuthor_JasonWei->setText(QApplication::translate("MainWindow", "Author:JasonWei", Q_NULLPTR));
        selectBox->setTitle(QApplication::translate("MainWindow", "Select Serial Port", Q_NULLPTR));
        descriptionLabel->setText(QApplication::translate("MainWindow", "Description:", Q_NULLPTR));
        manufacturerLabel->setText(QApplication::translate("MainWindow", "Manufacturer:", Q_NULLPTR));
        serialNumberLabel->setText(QApplication::translate("MainWindow", "Serial number:", Q_NULLPTR));
        locationLabel->setText(QApplication::translate("MainWindow", "Location:", Q_NULLPTR));
        vidLabel->setText(QApplication::translate("MainWindow", "Vendor ID:", Q_NULLPTR));
        pidLabel->setText(QApplication::translate("MainWindow", "Product ID:", Q_NULLPTR));
        parametersBox->setTitle(QApplication::translate("MainWindow", "Select Parameters", Q_NULLPTR));
        baudRateLabel->setText(QApplication::translate("MainWindow", "BaudRate:", Q_NULLPTR));
        dataBitsLabel->setText(QApplication::translate("MainWindow", "Data bits:", Q_NULLPTR));
        parityLabel->setText(QApplication::translate("MainWindow", "Parity:", Q_NULLPTR));
        stopBitsLabel->setText(QApplication::translate("MainWindow", "Stop bits:", Q_NULLPTR));
        flowControlLabel->setText(QApplication::translate("MainWindow", "Flow control:", Q_NULLPTR));
        ConnectButton->setText(QApplication::translate("MainWindow", "Connect", Q_NULLPTR));
        additionalOptionsGroupBox->setTitle(QApplication::translate("MainWindow", "Additional options", Q_NULLPTR));
        localEchoCheckBox->setText(QApplication::translate("MainWindow", "Local echo", Q_NULLPTR));
        DisconnectButton->setText(QApplication::translate("MainWindow", "Disconnect", Q_NULLPTR));
        rx_data_text_clear_Button->setText(QApplication::translate("MainWindow", "Clear", Q_NULLPTR));
        send_tx_data->setText(QApplication::translate("MainWindow", "Send text data", Q_NULLPTR));
        start_sample_Button->setText(QApplication::translate("MainWindow", "Start Sample", Q_NULLPTR));
        start_sending_Button->setText(QApplication::translate("MainWindow", "Start Sending Data", Q_NULLPTR));
        checkBox_x16_format_send->setText(QApplication::translate("MainWindow", "16\350\277\233\345\210\266\345\217\221\351\200\201", Q_NULLPTR));
        checkBox_x16_format_get->setText(QApplication::translate("MainWindow", "16\350\277\233\345\210\266\346\216\245\346\224\266", Q_NULLPTR));
        data_process_button->setText(QApplication::translate("MainWindow", "Data Processing", Q_NULLPTR));
        label->setText(QApplication::translate("MainWindow", "\345\271\263\345\235\207\345\200\274", Q_NULLPTR));
        label_2->setText(QApplication::translate("MainWindow", "\346\240\207\345\207\206\345\267\256", Q_NULLPTR));
        label_3->setText(QApplication::translate("MainWindow", "\346\225\260\351\207\217", Q_NULLPTR));
        menuAbout->setTitle(QApplication::translate("MainWindow", "About", Q_NULLPTR));
    } // retranslateUi

};

namespace Ui {
    class MainWindow: public Ui_MainWindow {};
} // namespace Ui

QT_END_NAMESPACE

#endif // UI_MAINWINDOW_H
