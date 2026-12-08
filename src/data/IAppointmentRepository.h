#pragma once
#include <QDate>
#include <QList>
#include "domain/Appointment.h"

namespace clinicis::data {

// Контракт доступа к записям на приём (см. диаграмму классов, приложение А).
class IAppointmentRepository {
public:
    virtual ~IAppointmentRepository() = default;

    // false, если ограничение EXCLUDE отклонило вставку (слот уже занят).
    virtual bool insert(const domain::Appointment& a) = 0;
    virtual QList<domain::Appointment> findByDoctor(int doctorId, const QDate& day) = 0;
    virtual QList<domain::Appointment> findByPatient(int patientId) = 0;
    virtual bool updateStatus(int id, domain::AppointmentStatus status) = 0;
};

} // namespace clinicis::data
