// Data model classes for the app
import 'package:flutter/material.dart';

class DispatchLoad {
  final String id;
  final String loadNumber;
  final String status;
  final String origin;
  final String destination;
  final double rate;
  final String? truckNumber;
  final String? driverName;
  final DateTime? pickupDate;
  final DateTime? deliveryDate;
  
  DispatchLoad({
    required this.id,
    required this.loadNumber,
    required this.status,
    required this.origin,
    required this.destination,
    required this.rate,
    this.truckNumber,
    this.driverName,
    this.pickupDate,
    this.deliveryDate,
  });
}

class RouteStop {
  final String id;
  final String address;
  final String city;
  final String state;
  final String zipCode;
  final DateTime? scheduledTime;
  final String type; // 'pickup' or 'delivery'
  
  RouteStop({
    required this.id,
    required this.address,
    required this.city,
    required this.state,
    required this.zipCode,
    this.scheduledTime,
    required this.type,
  });
}

class ChatPreview {
  final String id;
  final String name;
  final String lastMessage;
  final DateTime timestamp;
  final int unreadCount;
  final String? avatarUrl;
  
  ChatPreview({
    required this.id,
    required this.name,
    required this.lastMessage,
    required this.timestamp,
    this.unreadCount = 0,
    this.avatarUrl,
  });
}

class TruckProfileData {
  final String id;
  final String number;
  final String type;
  final String status;
  final String? driverName;
  final double? mileage;
  final DateTime? lastMaintenance;
  
  TruckProfileData({
    required this.id,
    required this.number,
    required this.type,
    required this.status,
    this.driverName,
    this.mileage,
    this.lastMaintenance,
  });
}

class DriverProfileData {
  final String id;
  final String name;
  final String phone;
  final String email;
  final String status;
  final String? truckNumber;
  final double? milesThisWeek;
  final int? loadsCompleted;
  final String initials;
  
  DriverProfileData({
    required this.id,
    required this.name,
    required this.phone,
    required this.email,
    required this.status,
    this.truckNumber,
    this.milesThisWeek,
    this.loadsCompleted,
    required this.initials,
  });
}

class LesseeData {
  final String id;
  final String name;
  final String contact;
  final String phone;
  final String email;
  final List<String> truckNumbers;
  
  LesseeData({
    required this.id,
    required this.name,
    required this.contact,
    required this.phone,
    required this.email,
    required this.truckNumbers,
  });
}

class FinancialMetric {
  final String id;
  final String label;
  final double value;
  final String? trend;
  final Color? color;
  
  FinancialMetric({
    required this.id,
    required this.label,
    required this.value,
    this.trend,
    this.color,
  });
}

