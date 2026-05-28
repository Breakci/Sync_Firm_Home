#ifndef MAINWINDOW_H
#define MAINWINDOW_H
#include <QtCore/QtGlobal>
#include <QMainWindow>
#include <QtSerialPort/QSerialPort>
#include <QDialog>

namespace Ui {
class MainWindow;
}

class QIntValidator;
class QLabel;

class MainWindow : public QMainWindow
{
    Q_OBJECT

public:
    struct Settings {
        QString name;
        qint32 baudRate;
        QString stringBaudRate;
        QSerialPort::DataBits dataBits;
        QString stringDataBits;
        QSerialPort::Parity parity;
        QString stringParity;
        QSerialPort::StopBits stopBits;
        QString stringStopBits;
        QSerialPort::FlowControl flowControl;
        QString stringFlowControl;
        bool localEchoEnabled;
    };

    explicit MainWindow(QWidget *parent = 0);
    ~MainWindow();

    Settings settings() const;

private slots:
    void showPortInfo(int idx);
    void port_connect();
    void checkCustomBaudRatePolicy(int idx);
    void checkCustomDevicePathPolicy(int idx);

    void on_start_sample_Button_clicked();

    void on_start_sending_Button_clicked();

    void on_data_process_button_clicked();

private:
    void fillPortsParameters();
    void fillPortsInfo();
    void updateSettings();
    void openSerialPort();
    void closeSerialPort();
    void tx_data_send();
    void rx_data_get();
    void rx_data_clear();

private:
    void showStatusMessage(const QString &message);
    Ui::MainWindow *ui;
    QLabel *status;
    Settings currentSettings;
    QIntValidator *intValidator;
    QSerialPort *serial;

};

#endif // MAINWINDOW_H
