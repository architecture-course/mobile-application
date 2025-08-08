import 'dart:convert';
import 'package:http/http.dart' as http;

class LightService {
  final String apiBaseUrl;

  LightService({required this.apiBaseUrl});

  /// Controla el estado de un foco específico o todos
  /// roomName: "sala", "cosina", "dormitorio", "todos"
  /// isOn: true para "on", false para "off"
  Future<Map<String, dynamic>> controlLight({
    required String roomName,
    required bool isOn,
  }) async {
    final body = {
      'estado': isOn ? 'on' : 'off',
    };

    final response = await http
        .patch(
          Uri.parse('$apiBaseUrl/led/nombre/${roomName}'),
          headers: {'Content-Type': 'application/json'},
          body: json.encode(body),
        )
        .timeout(Duration(seconds: 10));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error del servidor: ${response.statusCode}');
    }
  }

  /// Método para compatibilidad con código existente
  /// Obtiene el estado del primer foco por defecto
  Future<Map<String, dynamic>> getLightStatus([String? roomName]) async {
    String room = roomName ?? 'sala';
    final response = await http.get(
      Uri.parse('$apiBaseUrl/led/nombre/${room}/status'),
      headers: {'Content-Type': 'application/json'},
    ).timeout(Duration(seconds: 10));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error del servidor: ${response.statusCode}');
    }
  }

  /// Método específico con parámetros nombrados
  Future<Map<String, dynamic>> getLightStatusByRoom({required String roomName}) async {
    final response = await http.get(
      Uri.parse('$apiBaseUrl/led/nombre/${roomName}/status'),
      headers: {'Content-Type': 'application/json'},
    ).timeout(Duration(seconds: 10));

    if (response.statusCode == 200) {
      return json.decode(response.body);
    } else {
      throw Exception('Error del servidor: ${response.statusCode}');
    }
  }

  /// Enciende un foco específico
  Future<Map<String, dynamic>> turnOnLight({required String roomName}) async {
    return await controlLight(roomName: roomName, isOn: true);
  }

  /// Apaga un foco específico
  Future<Map<String, dynamic>> turnOffLight({required String roomName}) async {
    return await controlLight(roomName: roomName, isOn: false);
  }

  /// Método para compatibilidad con código existente
  /// currentState: estado actual del foco
  Future<Map<String, dynamic>> toggleLight(bool currentState, [String? roomName]) async {
    String room = roomName ?? 'sala';
    return await controlLight(roomName: room, isOn: !currentState);
  }

  /// Método específico con parámetros nombrados
  Future<Map<String, dynamic>> toggleLightByRoom({
    required String roomName,
    required bool currentState,
  }) async {
    return await controlLight(roomName: roomName, isOn: !currentState);
  }

  /// Obtiene el estado de todos los focos
  Future<Map<String, dynamic>> getAllLightsStatus() async {
    return await getLightStatusByRoom(roomName: "todos");
  }

  /// Enciende todos los focos
  Future<Map<String, dynamic>> turnOnAllLights() async {
    return await controlLight(roomName: "todos", isOn: true);
  }

  /// Apaga todos los focos
  Future<Map<String, dynamic>> turnOffAllLights() async {
    return await controlLight(roomName: "todos", isOn: false);
  }

  /// Alterna todos los focos
  Future<Map<String, dynamic>> toggleAllLights({required bool anyLightOn}) async {
    return await controlLight(roomName: "todos", isOn: !anyLightOn);
  }
}
