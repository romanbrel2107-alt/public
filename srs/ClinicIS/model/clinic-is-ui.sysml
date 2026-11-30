// Информационная система частной медицинской клиники — графическая часть спецификации требований (SRS)
// Язык описания: SysML v2 (текстовая нотация)
// Автор: ФИО_СТУДЕНТА, гр. НОМЕР_ГРУППЫ
package ClinicIS {
    private import ScalarValues::*;

    // ------------------------------------------------------------
    // 1. Контекст и варианты использования
    // ------------------------------------------------------------
    package UseCases {
        part def ClinicApp {
            doc /* Desktop-приложение для записи пациентов на приём и ведения расписания врачей */
        }
        part def Registrar {
            doc /* Регистратор — основной пользователь, оформляет записи */
        }
        part def Doctor {
            doc /* Врач — просматривает своё расписание и вносит заключения */
        }
        part def Administrator {
            doc /* Администратор клиники — графики врачей и отчёты */
        }
        part def SmtpServer {
            doc /* Почтовый сервер клиники (SMTP), отправка напоминаний пациентам */
        }
        part def OperatingSystem {
            doc /* ОС Windows: печать талонов, сохранение файлов */
        }

        use case def 'Просмотр расписания приёмов' {
            subject app : ClinicApp;
            actor registrar : Registrar;
            actor doctor : Doctor;
            objective {
                doc /* Пользователь видит приёмы выбранных врачей за день или неделю */
            }
        }
        use case def 'Поиск пациента и ведение карточки' {
            subject app : ClinicApp;
            actor registrar : Registrar;
        }
        use case def 'Запись пациента на приём' {
            subject app : ClinicApp;
            actor registrar : Registrar;
        }
        use case def 'Подбор ближайшего свободного времени' {
            subject app : ClinicApp;
            actor registrar : Registrar;
        }
        use case def 'Перенос и отмена записи' {
            subject app : ClinicApp;
            actor registrar : Registrar;
        }
        use case def 'Отметка явки пациента' {
            subject app : ClinicApp;
            actor registrar : Registrar;
        }
        use case def 'Отправка напоминания пациенту' {
            subject app : ClinicApp;
            actor smtp : SmtpServer;
        }
        use case def 'Печать талона на приём' {
            subject app : ClinicApp;
            actor registrar : Registrar;
            actor os : OperatingSystem;
        }
        use case def 'Внесение заключения по визиту' {
            subject app : ClinicApp;
            actor doctor : Doctor;
        }
        use case def 'Управление графиками врачей' {
            subject app : ClinicApp;
            actor admin : Administrator;
        }
        use case def 'Формирование отчёта о загрузке' {
            subject app : ClinicApp;
            actor admin : Administrator;
            actor os : OperatingSystem;
        }
    }

    // ------------------------------------------------------------
    // 2. Элементы пользовательского интерфейса (библиотека)
    // ------------------------------------------------------------
    package Widgets {
        abstract part def UIElement {
            attribute caption : String;
        }
        part def Window :> UIElement;
        part def Panel :> UIElement;
        part def Button :> UIElement;
        part def Label :> UIElement;
        part def TextField :> UIElement;
        part def CheckBox :> UIElement;
        part def ComboBox :> UIElement {
            attribute items : String[*];
        }
        part def TabBar :> UIElement {
            attribute tabs : String[*];
        }
        part def ListView :> UIElement;
        part def Table :> UIElement {
            attribute columns : String[*];
        }
        part def StatusBar :> UIElement;
    }

    // ------------------------------------------------------------
    // 3. Мокапы экранов (UI-01 ... UI-04)
    // ------------------------------------------------------------
    package Screens {
        private import Widgets::*;

        // UI-01 Главное окно — расписание приёмов
        part mainWindow : Window {
            :>> caption = "Информационная система клиники";
            part navigation : TabBar {
                :>> tabs = ("Расписание", "Пациенты", "Администрирование");
            }
            part toolbar : Panel {
                part btnPrev : Button { :>> caption = "<"; }
                part lblDate : Label { :>> caption = "Чт 26 ноя 2026"; }
                part btnNext : Button { :>> caption = ">"; }
                part btnToday : Button { :>> caption = "Сегодня"; }
                part cbView : ComboBox { :>> items = ("День", "Неделя"); }
                part btnNewAppointment : Button { :>> caption = "Новая запись"; }
                part btnRefresh : Button { :>> caption = "Обновить"; }
            }
            part filterPanel : Panel {
                part doctors : ListView { :>> caption = "Врачи"; }
                part patientSearch : TextField { :>> caption = "Поиск пациента"; }
                part onlyFree : CheckBox { :>> caption = "Только свободные слоты"; }
            }
            part scheduleTable : Table {
                :>> columns = ("Время", "Врач", "Специальность", "Каб.", "Пациент", "Услуга", "Статус");
            }
            part statusBar : StatusBar {
                :>> caption = "Пользователь: registrar1 (Регистратор) · Соединение с БД установлено";
            }
        }

        // UI-02 Запись на приём
        part appointmentForm : Window {
            :>> caption = "Новая запись на приём";
            part patientPanel : Panel {
                part tfPatient : TextField { :>> caption = "Пациент"; }
                part btnNewPatient : Button { :>> caption = "Новый пациент"; }
                part lblPatientInfo : Label;
            }
            part visitPanel : Panel {
                part cbSpecialty : ComboBox { :>> items = ("Терапевт", "Кардиолог", "Невролог"); }
                part cbDoctor : ComboBox;
                part cbService : ComboBox;
                part tfDate : TextField { :>> caption = "Дата"; }
                part btnFindSlot : Button { :>> caption = "Подобрать ближайшее время"; }
            }
            part slots : Table { :>> columns = ("Дата", "Время", "Врач", "Кабинет"); }
            part conflictBanner : Label {
                :>> caption = "Пересечение по времени: у пациента уже есть запись";
            }
            part options : Panel {
                part cbReminder : ComboBox { :>> items = ("за 24 ч и за 2 ч", "за 24 ч", "за 2 ч", "не напоминать"); }
                part chkTicket : CheckBox { :>> caption = "Напечатать талон"; }
            }
            part actions : Panel {
                part btnSave : Button { :>> caption = "Записать"; }
                part btnCancel : Button { :>> caption = "Отмена"; }
            }
        }

        // UI-03 Карточка пациента
        part patientCard : Window {
            :>> caption = "Карточка пациента";
            part header : Panel {
                part lblName : Label;
                part lblInfo : Label;
                part chkConsent : CheckBox { :>> caption = "Согласие на обработку персональных данных получено"; }
                part btnEdit : Button { :>> caption = "Редактировать"; }
            }
            part upcoming : Table { :>> columns = ("Дата", "Время", "Врач", "Услуга", "Статус"); }
            part visits : Table { :>> columns = ("Дата", "Врач", "Услуга", "Статус", "Заключение"); }
            part actions : Panel {
                part btnNewAppointment : Button { :>> caption = "Новая запись"; }
                part btnConclusion : Button { :>> caption = "Внести заключение"; }
                part btnPrintTicket : Button { :>> caption = "Печать талона"; }
            }
        }

        // UI-04 Администрирование: график врача и отчёт о загрузке
        part adminScreen : Window {
            :>> caption = "Администрирование";
            part doctorSchedule : Panel {
                part cbDoctor : ComboBox;
                part template : Table { :>> columns = ("День", "Начало", "Конец", "Перерыв", "Каб."); }
                part cbSlotLength : ComboBox { :>> items = ("15 мин", "20 мин", "30 мин", "60 мин"); }
                part btnSaveSchedule : Button { :>> caption = "Сохранить график"; }
                part btnAddDoctor : Button { :>> caption = "Добавить врача"; }
            }
            part loadReport : Panel {
                part tfFrom : TextField;
                part tfTo : TextField;
                part btnBuild : Button { :>> caption = "Сформировать"; }
                part report : Table { :>> columns = ("Врач", "Слотов", "Занято", "Загрузка", "Неявки"); }
                part btnExportCsv : Button { :>> caption = "Экспорт в CSV"; }
            }
        }
    }
}
