class UploadFileHelper {
  final List<int> stream;
  String fieldName;
  final String path;
  final String fileName;
  final int length;

  UploadFileHelper({
    required this.stream,
    required this.fileName,
    required this.length,
    required this.path,
    this.fieldName = 'file',
  });

  String get lengthInMB {
    final double sizeInMb = length / (1024 * 1024);
    return '${sizeInMb.toStringAsFixed(3)} MB';
  }

  Map<String, dynamic> toJson() {
    final map = <String, dynamic>{};
    map['fileName'] = fileName;
    map['path'] = path;
    map['fileName'] = fileName;
    map['length'] = length;
    map['stream'] = stream;
    return map;
  }
}
