import 'package:meta/meta.dart';
import 'dart:convert';

MemberResponseModel memberResponseModelFromJson(String str) => MemberResponseModel.fromJson(json.decode(str));

String memberResponseModelToJson(MemberResponseModel data) => json.encode(data.toJson());

class MemberResponseModel {
    int idMember;
    String name;

    MemberResponseModel({
        required this.idMember,
        required this.name,
    });

    factory MemberResponseModel.fromJson(Map<String, dynamic> json) => MemberResponseModel(
        idMember: json["idMember"],
        name: json["name"],
    );

    Map<String, dynamic> toJson() => {
        "idMember": idMember,
        "name": name,
    };
}
