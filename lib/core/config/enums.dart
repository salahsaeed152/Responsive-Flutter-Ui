import 'dart:ui';

enum ImageFormat { image, svg }

enum ImageType { assets, network, file, memory }

enum TripStatus {
  proposalSent,
  pendingApproval,
  readyForTravel;

  // Parse string to enum
  static TripStatus fromString(String value) {
    switch (value.toLowerCase()) {
      case 'proposal sent':
        return TripStatus.proposalSent;
      case 'pending approval':
        return TripStatus.pendingApproval;
      case 'ready for travel':
        return TripStatus.readyForTravel;
      default:
        throw ArgumentError('Unknown TripStatus: $value');
    }
  }

  // Convert enum to readable string
  String get label {
    switch (this) {
      case TripStatus.proposalSent:
        return 'Proposal Sent';
      case TripStatus.pendingApproval:
        return 'Pending Approval';
      case TripStatus.readyForTravel:
        return 'Ready for travel';
    }
  }

  // Convert enum to JSON-friendly string
  String toJson() => label;

  // Get color based on status
  Color get color {
    switch (this) {
      case TripStatus.pendingApproval:
        return const Color(0xFFC25F30); // 🟠 orange
      case TripStatus.readyForTravel:
        return const Color(0xFF33BFED); // 🔵 blue
      case TripStatus.proposalSent:
        return const Color(0xFFFFC268); // 🟡 yellow
    }
  }
}
