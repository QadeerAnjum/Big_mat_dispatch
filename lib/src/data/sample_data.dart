import 'package:flutter/material.dart';
import 'package:big_mat_dispatch/src/data/models.dart';

// Placeholder data for development
class SampleData {
  static final List<Map<String, dynamic>> chats = [];
  static final List<Map<String, dynamic>> loads = [];
  static final List<Map<String, dynamic>> drivers = [];
  static final List<Map<String, dynamic>> trucks = [];
  static final List<Map<String, dynamic>> notifications = [];
  static final List<Map<String, dynamic>> documents = [];
  static final List<Map<String, dynamic>> lessees = [];
  static final List<Map<String, dynamic>> maintenanceTemplates = [];
  static final List<Map<String, dynamic>> financialMetrics = [];
  static final List<Map<String, dynamic>> revenuePerLoad = [];
  
  // Placeholder getters
  static List<Map<String, dynamic>> get chatsList => chats;
  static List<Map<String, dynamic>> get loadsList => loads;
  static List<Map<String, dynamic>> get driversList => drivers;
  static List<Map<String, dynamic>> get trucksList => trucks;
  static List<Map<String, dynamic>> get notificationsList => notifications;
  static List<Map<String, dynamic>> get documentsList => documents;
  static List<Map<String, dynamic>> get lesseesList => lessees;
  
  // Default instances for type conversion
  static DispatchLoad get loadsFirst {
    if (loads.isNotEmpty) {
      final load = loads.first;
      return DispatchLoad(
        id: load['id'] ?? '1',
        loadNumber: load['loadNumber'] ?? 'LD-001',
        status: load['status'] ?? 'pending',
        origin: load['origin'] ?? '',
        destination: load['destination'] ?? '',
        rate: (load['rate'] ?? 0.0).toDouble(),
      );
    }
    return DispatchLoad(
      id: '1',
      loadNumber: 'LD-001',
      status: 'pending',
      origin: '',
      destination: '',
      rate: 0.0,
    );
  }
  
  static ChatPreview get chatsFirst {
    if (chats.isNotEmpty) {
      final chat = chats.first;
      return ChatPreview(
        id: chat['id'] ?? '1',
        name: chat['name'] ?? 'Chat',
        lastMessage: chat['lastMessage'] ?? '',
        timestamp: chat['timestamp'] ?? DateTime.now(),
        unreadCount: chat['unreadCount'] ?? 0,
      );
    }
    return ChatPreview(
      id: '1',
      name: 'Chat',
      lastMessage: '',
      timestamp: DateTime.now(),
    );
  }
  
  static TruckProfileData get trucksFirst {
    if (trucks.isNotEmpty) {
      final truck = trucks.first;
      return TruckProfileData(
        id: truck['id'] ?? '1',
        number: truck['number'] ?? 'T-001',
        type: truck['type'] ?? 'Dry Van',
        status: truck['status'] ?? 'available',
      );
    }
    return TruckProfileData(
      id: '1',
      number: 'T-001',
      type: 'Dry Van',
      status: 'available',
    );
  }
  
  static DriverProfileData get driversFirst {
    if (drivers.isNotEmpty) {
      final driver = drivers.first;
      return DriverProfileData(
        id: driver['id'] ?? '1',
        name: driver['name'] ?? 'Driver',
        phone: driver['phone'] ?? '',
        email: driver['email'] ?? '',
        status: driver['status'] ?? 'available',
        initials: driver['initials'] ?? 'D',
      );
    }
    return DriverProfileData(
      id: '1',
      name: 'Driver',
      phone: '',
      email: '',
      status: 'available',
      initials: 'D',
    );
  }
  
  static LesseeData get lesseesFirst {
    if (lessees.isNotEmpty) {
      final lessee = lessees.first;
      return LesseeData(
        id: lessee['id'] ?? '1',
        name: lessee['name'] ?? 'Lessee',
        contact: lessee['contact'] ?? '',
        phone: lessee['phone'] ?? '',
        email: lessee['email'] ?? '',
        truckNumbers: List<String>.from(lessee['truckNumbers'] ?? []),
      );
    }
    return LesseeData(
      id: '1',
      name: 'Lessee',
      contact: '',
      phone: '',
      email: '',
      truckNumbers: [],
    );
  }
}

