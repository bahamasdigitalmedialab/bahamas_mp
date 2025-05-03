import 'package:flutter/material.dart';

class MpTeamProvider extends ChangeNotifier {
  List<TeamMember> teamList = [
    TeamMember(
        isActivated: false,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
    TeamMember(
        isActivated: true,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
    TeamMember(
        isActivated: true,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
    TeamMember(
        isActivated: false,
        title: "John Doe",
        role: "Forum Manager",
        mail: "Estherhoward@gmail.com"),
  ];
}

class TeamMember {
  final String title;
  final String role;
  final String mail;
  final bool isActivated;

  TeamMember({
    required this.title,
    required this.role,
    required this.mail,
    required this.isActivated,
  });
}
