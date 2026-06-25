// To parse this JSON data, do
//
//     final dioExample = dioExampleFromJson(jsonString);

import 'dart:convert';

DioExample dioExampleFromJson(String str) => DioExample.fromJson(json.decode(str));

String dioExampleToJson(DioExample data) => json.encode(data.toJson());

class DioExample {
  List<Datum> data;
  Meta meta;

  DioExample({
    required this.data,
    required this.meta,
  });

  factory DioExample.fromJson(Map<String, dynamic> json) => DioExample(
    data: List<Datum>.from(json["data"].map((x) => Datum.fromJson(x))),
    meta: Meta.fromJson(json["meta"]),
  );

  Map<String, dynamic> toJson() => {
    "data": List<dynamic>.from(data.map((x) => x.toJson())),
    "meta": meta.toJson(),
  };
}

class Datum {
  String id;
  String collectionId;
  int projectId;
  dynamic appUserId;
  int createdBy;
  DateTime createdAt;
  DateTime updatedAt;
  dynamic deletedAt;
  Data data;

  Datum({
    required this.id,
    required this.collectionId,
    required this.projectId,
    required this.appUserId,
    required this.createdBy,
    required this.createdAt,
    required this.updatedAt,
    required this.deletedAt,
    required this.data,
  });

  factory Datum.fromJson(Map<String, dynamic> json) => Datum(
    id: json["id"],
    collectionId: json["collection_id"],
    projectId: json["project_id"],
    appUserId: json["app_user_id"],
    createdBy: json["created_by"],
    createdAt: DateTime.parse(json["created_at"]),
    updatedAt: DateTime.parse(json["updated_at"]),
    deletedAt: json["deleted_at"],
    data: Data.fromJson(json["data"]),
  );

  Map<String, dynamic> toJson() => {
    "id": id,
    "collection_id": collectionId,
    "project_id": projectId,
    "app_user_id": appUserId,
    "created_by": createdBy,
    "created_at": createdAt.toIso8601String(),
    "updated_at": updatedAt.toIso8601String(),
    "deleted_at": deletedAt,
    "data": data.toJson(),
  };
}

class Data {
  String name;
  double price;
  String category;
  bool inStock;

  Data({
    required this.name,
    required this.price,
    required this.category,
    required this.inStock,
  });

  factory Data.fromJson(Map<String, dynamic> json) => Data(
    name: json["name"],
    price: json["price"]?.toDouble(),
    category: json["category"],
    inStock: json["in_stock"],
  );

  Map<String, dynamic> toJson() => {
    "name": name,
    "price": price,
    "category": category,
    "in_stock": inStock,
  };
}

class Meta {
  int page;
  int limit;
  int total;
  int pages;

  Meta({
    required this.page,
    required this.limit,
    required this.total,
    required this.pages,
  });

  factory Meta.fromJson(Map<String, dynamic> json) => Meta(
    page: json["page"],
    limit: json["limit"],
    total: json["total"],
    pages: json["pages"],
  );

  Map<String, dynamic> toJson() => {
    "page": page,
    "limit": limit,
    "total": total,
    "pages": pages,
  };
}
