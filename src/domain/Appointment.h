#pragma once
#include <QDateTime>

namespace clinicis::domain {

enum class AppointmentStatus { Planned, Completed, Cancelled, NoShow };

class TimeSlot {
public:
    TimeSlot(QDateTime start, int durationMin) : start_(start), durationMin_(durationMin) {}
    QDateTime start() const { return start_; }
    QDateTime end() const { return start_.addSecs(durationMin_ * 60); }
    bool overlaps(const TimeSlot& o) const { return start_ < o.end() && o.start_ < end(); }
private:
    QDateTime start_;
    int durationMin_;
};

class Appointment {
public:
    Appointment(int patientId, int doctorId, int roomId, int serviceId, TimeSlot slot)
        : patientId_(patientId), doctorId_(doctorId), roomId_(roomId),
          serviceId_(serviceId), slot_(slot) {}
    bool isActive() const { return status_ == AppointmentStatus::Planned; }
    bool canMarkNoShow(const QDateTime& now) const { return isActive() && now >= slot_.start(); }
    void cancel() { status_ = AppointmentStatus::Cancelled; }
    int id() const { return id_; }
    int patientId() const { return patientId_; }
    int doctorId() const { return doctorId_; }
    int roomId() const { return roomId_; }
    int serviceId() const { return serviceId_; }
    TimeSlot slot() const { return slot_; }
    AppointmentStatus status() const { return status_; }
private:
    int id_ = 0;
    int patientId_, doctorId_, roomId_, serviceId_;
    TimeSlot slot_;
    AppointmentStatus status_ = AppointmentStatus::Planned;
};

} // namespace clinicis::domain
