import 'package:equatable/equatable.dart';
import 'package:reckit_flutter_task/core/config/enums.dart';

class TripEntity extends Equatable {
  final String id;
  final TripStatus status;
  final String title;
  final TripDates dates;
  final List<Participant> participants;
  final int unfinishedTasks;
  final String coverImage;

  const TripEntity({
    required this.id,
    required this.status,
    required this.title,
    required this.dates,
    required this.participants,
    required this.unfinishedTasks,
    required this.coverImage,
  });

  @override
  List<Object?> get props => [
    id,
    status,
    title,
    dates,
    participants,
    unfinishedTasks,
    coverImage,
  ];
}

class TripDates extends Equatable {
  final String start;
  final String end;

  const TripDates({required this.start, required this.end});

  factory TripDates.fromJson(Map<String, dynamic> json) =>
      TripDates(start: json['start'] as String, end: json['end'] as String);

  Map<String, dynamic> toJson() => {'start': start, 'end': end};

  @override
  List<Object?> get props => [start, end];
}

class Participant extends Equatable {
  final String name;
  final String avatarUrl;

  const Participant({required this.name, required this.avatarUrl});

  factory Participant.fromJson(Map<String, dynamic> json) => Participant(
    name: json['name'] as String,
    avatarUrl: json['avatar_url'] as String,
  );

  Map<String, dynamic> toJson() => {'name': name, 'avatar_url': avatarUrl};

  @override
  List<Object?> get props => [name, avatarUrl];
}
