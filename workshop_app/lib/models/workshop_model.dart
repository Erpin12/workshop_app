// lib/models/workshop_model.dart

enum WorkshopStatus { upcoming, ongoing, completed, cancelled }

class Workshop {
  final String id;
  final String title;
  final String description;
  final String instructor;
  final String category;
  final DateTime date;
  final String time;
  final String location;
  final int maxParticipants;
  int registeredParticipants;
  final double price;
  WorkshopStatus status;
  final String imageEmoji;

  Workshop({
    required this.id,
    required this.title,
    required this.description,
    required this.instructor,
    required this.category,
    required this.date,
    required this.time,
    required this.location,
    required this.maxParticipants,
    required this.registeredParticipants,
    required this.price,
    required this.status,
    required this.imageEmoji,
  });

  double get occupancyRate => registeredParticipants / maxParticipants;
  int get availableSlots => maxParticipants - registeredParticipants;
  bool get isFull => registeredParticipants >= maxParticipants;
}

class Participant {
  final String id;
  final String name;
  final String email;
  final String phone;
  final String workshopId;
  final DateTime registrationDate;
  bool attended;

  Participant({
    required this.id,
    required this.name,
    required this.email,
    required this.phone,
    required this.workshopId,
    required this.registrationDate,
    this.attended = false,
  });
}
