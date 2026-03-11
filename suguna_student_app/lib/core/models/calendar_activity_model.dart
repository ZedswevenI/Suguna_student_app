class CalendarActivityModel {
  final String? id;
  final String? tenantId;
  final String? activityId;
  final String? batchCode;
  final String? centerCode;
  final String? activityName;
  final int? sno;
  final int? startDate;
  final int? endDate;
  final int? actualStartDate;
  final int? actualEndDate;
  final String? remarks;
  final String? status;
  final bool? isdeleted;
  final String? createdBy;
  final String? updatedBy;
  final String? createdAt;
  final String? updatedAt;
  final int? v;

  CalendarActivityModel({
    this.id,
    this.tenantId,
    this.activityId,
    this.batchCode,
    this.centerCode,
    this.activityName,
    this.sno,
    this.startDate,
    this.endDate,
    this.actualStartDate,
    this.actualEndDate,
    this.remarks,
    this.status,
    this.isdeleted,
    this.createdBy,
    this.updatedBy,
    this.createdAt,
    this.updatedAt,
    this.v,
  });

  factory CalendarActivityModel.fromJson(Map<String, dynamic> json) {
    return CalendarActivityModel(
      id: json['_id'],
      tenantId: json['tenantId'],
      activityId: json['activityId'],
      batchCode: json['batchCode'],
      centerCode: json['centerCode'],
      activityName: json['activityName'],
      sno: json['sno'],
      startDate: json['startDate'],
      endDate: json['endDate'],
      actualStartDate: json['actualStartDate'],
      actualEndDate: json['actualEndDate'],
      remarks: json['remarks'],
      status: json['status'],
      isdeleted: json['isdeleted'],
      createdBy: json['createdBy'],
      updatedBy: json['updatedBy'],
      createdAt: json['createdAt'],
      updatedAt: json['updatedAt'],
      v: json['__v'],
    );
  }

  Map<String, dynamic> toJson() {
    return {
      '_id': id,
      'tenantId': tenantId,
      'activityId': activityId,
      'batchCode': batchCode,
      'centerCode': centerCode,
      'activityName': activityName,
      'sno': sno,
      'startDate': startDate,
      'endDate': endDate,
      'actualStartDate': actualStartDate,
      'actualEndDate': actualEndDate,
      'remarks': remarks,
      'status': status,
      'isdeleted': isdeleted,
      'createdBy': createdBy,
      'updatedBy': updatedBy,
      'createdAt': createdAt,
      'updatedAt': updatedAt,
      '__v': v,
    };
  }
}
