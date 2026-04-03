import 'package:reckit_flutter_task/core/config/enums.dart';
import 'package:reckit_flutter_task/features/home/domain/entities/trip_entity.dart';

class TripModel extends TripEntity {
  const TripModel({
    required super.id,
    required super.status,
    required super.title,
    required super.dates,
    required super.participants,
    required super.unfinishedTasks,
    required super.coverImage,
  });

  /// ✅ fromJson factory
  factory TripModel.fromJson(Map<String, dynamic> json) {
    return TripModel(
      id: json['id'] as String,
      status: TripStatus.fromString(json['status']),
      title: json['title'] as String,
      dates: TripDates.fromJson(json['dates'] as Map<String, dynamic>),
      participants: (json['participants'] as List<dynamic>)
          .map((e) => Participant.fromJson(e as Map<String, dynamic>))
          .toList(),
      unfinishedTasks: json['unfinished_tasks'] as int,
      coverImage: json['cover_image'] as String,
    );
  }

  /// ✅ toJson method
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'status': status.toJson(),
      'title': title,
      'dates': dates.toJson(),
      'participants': participants.map((e) => e.toJson()).toList(),
      'unfinished_tasks': unfinishedTasks,
      'cover_image': coverImage,
    };
  }

  /// ✅ toEntity method
  TripEntity toEntity() => TripEntity(
    id: id,
    status: status,
    title: title,
    dates: dates,
    participants: participants,
    unfinishedTasks: unfinishedTasks,
    coverImage: coverImage,
  );
}
