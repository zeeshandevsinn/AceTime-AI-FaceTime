import 'package:livekit_client/livekit_client.dart';
import 'package:flutter/foundation.dart';
class LiveKitService {
  Room? room;
  Future<Room> connect({required String wsUrl, required String token}) async {
    final roomOptions = const RoomOptions(
      adaptiveStream: true,
      dynacast: true,
    );
    final connectOptions = const ConnectOptions();
   // room = await LiveKitClient.connect(wsUrl, token, roomOptions: roomOptions,
       // connectOptions: connectOptions);
    return room!;
  }
  Future<void> enableMic(bool enable) async {
    final local = room?.localParticipant;
    if (enable) {
      await local?.setMicrophoneEnabled(true);
    } else {
      await local?.setMicrophoneEnabled(false);
    }

  }
  Future<void> enableCamera(bool enable) async {
    final local = room?.localParticipant;
    if (enable) {
      await local?.setCameraEnabled(true);
    } else {
      await local?.setCameraEnabled(false);
    }
  }
  Future<void> disconnect() async {
    await room?.disconnect();
  }
}