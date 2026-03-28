import 'dart:convert';

CustomerCareModel customerDetailsResponseFromJson(dynamic str) =>
    CustomerCareModel.fromJson(str);

String handlerDetailsResponseToJson(CustomerCareModel data) =>
    json.encode(data.toJson());

class CustomerCareModel {
  int? id;
  String? name;
  String? contactNo;

  CustomerCareModel({this.id, this.name, this.contactNo});

  factory CustomerCareModel.fromJson(Map<String, dynamic> json)=>
      CustomerCareModel(
        id:json["id"],
        name:json["name"],
        contactNo:json["contactNo"]
      );

  Map<String,dynamic> toJson() => {
    "id":id,
    "name":name,
    "contactNo":contactNo
  };

  // CustomerCareModel.fromJson(Map<String, dynamic> json) {
  //   id = json['id'];
  //   name = json['name'];
  //   contactNo = json['contactNo'];
  // }
  //
  // Map<String, dynamic> toJson() {
  //   final Map<String, dynamic> data = new Map<String, dynamic>();
  //   data['id'] = this.id;
  //   data['name'] = this.name;
  //   data['contactNo'] = this.contactNo;
  //   return data;
  // }
}