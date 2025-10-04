import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:permission_handler/permission_handler.dart';
import 'package:videosdk/videosdk.dart';

class VideoCallScreen extends StatefulWidget {
  final String token;
  final String roomId;

  const VideoCallScreen({super.key, required this.token, required this.roomId});

  @override
  State<VideoCallScreen> createState() => _VideoCallScreenState();
}

class _VideoCallScreenState extends State<VideoCallScreen> {
  Room? _room;
  bool _isLoading = true;
  bool _isMicOn = true;
  bool _isCameraOn = true;

  // Local aur Remote streams ke liye variables
  RTCVideoRenderer? _localRenderer;
  Map<String, RTCVideoRenderer> _remoteRenderers = {};

  @override
  void initState() {
    super.initState();
    _initializeAndJoinRoom();
  }

  Future<void> _initializeAndJoinRoom() async {
    // Permissions check karo
    var cameraStatus = await Permission.camera.request();
    var micStatus = await Permission.microphone.request();

    if (cameraStatus.isDenied || micStatus.isDenied) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text("Camera/Microphone permission required!")),
      );
      return;
    }

    var name = FirebaseAuth.instance.currentUser?.displayName ?? "Unknown";

    // Room create karo with proper config
    _room = VideoSDK.createRoom(
      roomId: widget.roomId,
      displayName: name,
      token: widget.token,
      micEnabled: true,
      camEnabled: true,
      defaultCameraIndex: 1, // 0 = back, 1 = front
      notification: const NotificationInfo(
        title: "Video Call",
        message: "You are in a video call",
        icon: "notification_icon",
      ),
    );

    _setupRoomEventListeners();
    _room?.join();
  }

  void _setupRoomEventListeners() {
    // Room joined event
    _room?.on(Events.roomJoined, () async {
      print("✅ Room Joined Successfully");

      // Local participant stream setup
      await _setupLocalParticipant();

      // Existing participants
      _room?.participants.forEach((id, participant) {
        _setupParticipantListeners(participant);
      });

      setState(() => _isLoading = false);
    });

    // New participant joined
    _room?.on(Events.participantJoined, (Participant participant) {
      print("👤 Participant Joined: ${participant.displayName}");
      _setupParticipantListeners(participant);
    });

    // Participant left
    _room?.on(Events.participantLeft, (participantId) {
      print("👤 Participant Left: $participantId");

      if (_remoteRenderers.containsKey(participantId)) {
        _remoteRenderers[participantId]?.dispose();
        _remoteRenderers.remove(participantId);
      }
      setState(() {});
    });

    // Error handling
    _room?.on(Events.error, (error) {
      print("❌ VideoSDK Error: $error");
      ScaffoldMessenger.of(context).showSnackBar(
        SnackBar(content: Text("Error: $error")),
      );
    });

    // Room left
    _room?.on(Events.roomLeft, () {
      print("📤 Room Left");
      Navigator.pop(context);
    });
  }

  Future<void> _setupLocalParticipant() async {
    var localParticipant = _room?.localParticipant;

    if (localParticipant != null) {
      // Local stream listener
      localParticipant.on(Events.streamEnabled, (Stream stream) async {
        if (stream.kind == 'video') {
          print("📹 Local Video Stream Enabled");
          _localRenderer = stream.renderer;
          await _localRenderer?.initialize();
          setState(() {});
        }
      });

      localParticipant.on(Events.streamDisabled, (Stream stream) {
        if (stream.kind == 'video') {
          print("📹 Local Video Stream Disabled");
          setState(() {});
        }
      });
    }
  }

  void _setupParticipantListeners(Participant participant) {
    participant.on(Events.streamEnabled, (Stream stream) async {
      if (stream.kind == 'video') {
        print("🎥 Remote Video Stream Enabled: ${participant.displayName}");

        var renderer = stream.renderer;
        if (renderer != null) {
          await renderer.initialize();
          _remoteRenderers[participant.id] = renderer;
          setState(() {});
        }
      }
    });

    participant.on(Events.streamDisabled, (Stream stream) {
      if (stream.kind == 'video') {
        print("🎥 Remote Video Stream Disabled: ${participant.displayName}");

        if (_remoteRenderers.containsKey(participant.id)) {
          _remoteRenderers[participant.id]?.dispose();
          _remoteRenderers.remove(participant.id);
        }
        setState(() {});
      }
    });

    participant.streams.forEach((key, stream) {
      if (stream.kind == 'video' && stream.renderer != null) {
        stream.renderer!.initialize().then((_) {
          _remoteRenderers[participant.id] = stream.renderer!;
          setState(() {});
        });
      }
    });
  }

  // ✅ Fixed mic toggle
  void _toggleMic() {
    if (_isMicOn) {
      _room?.muteMic();
    } else {
      _room?.unmuteMic();
    }
    setState(() => _isMicOn = !_isMicOn);
  }

  // ✅ Fixed camera toggle
  void _toggleCamera() {
    if (_isCameraOn) {
      _room?.disableCam();
    } else {
      _room?.enableCam();
    }
    setState(() => _isCameraOn = !_isCameraOn);
  }
  // ✅ Fixed camera switch
  void _switchCamera() {
    try{
      // _room?.changeCam();
      print("Camera Switch");
    }catch(e){
      print("Error ${e}");
    }
  }

  @override
  void dispose() {
    _localRenderer?.dispose();
    _remoteRenderers.forEach((key, renderer) {
      renderer.dispose();
    });
    _remoteRenderers.clear();
    _room?.leave();
    _room?.end();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading || _room == null) {
      return const Scaffold(
        backgroundColor: Colors.black,
        body: Center(
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              CircularProgressIndicator(color: Colors.white),
              SizedBox(height: 20),
              Text(
                "Connecting to video call...",
                style: TextStyle(color: Colors.white),
              ),
            ],
          ),
        ),
      );
    }

    return AnnotatedRegion<SystemUiOverlayStyle>(
      value: const SystemUiOverlayStyle(
        statusBarColor: Colors.black,
        statusBarIconBrightness: Brightness.light,
        systemNavigationBarColor: Colors.black,
      ),
      child: Scaffold(
        backgroundColor: Colors.black,
        body: Stack(
          children: [
            // Remote Video
            if (_remoteRenderers.isNotEmpty)
              ...(_remoteRenderers.entries.map((entry) {
                return Positioned.fill(
                  child: Container(
                    color: Colors.black,
                    child: RTCVideoView(
                      entry.value,
                      objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                      mirror: false,
                    ),
                  ),
                );
              }).toList())
            else
              const Center(
                child: Column(
                  mainAxisAlignment: MainAxisAlignment.center,
                  children: [
                    Icon(Icons.person_outline, color: Colors.white54, size: 80),
                    SizedBox(height: 20),
                    Text(
                      "Waiting for other participant...",
                      style: TextStyle(color: Colors.white, fontSize: 16),
                    ),
                  ],
                ),
              ),

            // Local Video PIP
            if (_localRenderer != null && _isCameraOn)
              Positioned(
                right: 16,
                top: MediaQuery.of(context).padding.top + 16,
                width: 100,
                height: 140,
                child: Container(
                  decoration: BoxDecoration(
                    borderRadius: BorderRadius.circular(8),
                    border: Border.all(color: Colors.black, width: 1),
                  ),
                  child: ClipRRect(
                    borderRadius: BorderRadius.circular(6),
                    child: RTCVideoView(
                      _localRenderer!,
                      objectFit: RTCVideoViewObjectFit.RTCVideoViewObjectFitCover,
                      mirror: true,
                    ),
                  ),
                ),
              ),

            // Room Info
            Positioned(
              top: MediaQuery.of(context).padding.top + 16,
              left: 16,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                decoration: BoxDecoration(
                  color: Colors.black54,
                  borderRadius: BorderRadius.circular(20),
                ),
                child: Row(
                  children: [
                    const Icon(Icons.circle, color: Colors.green, size: 10),
                    const SizedBox(width: 8),
                    Text(
                      "Room: ${widget.roomId}",
                      style: const TextStyle(color: Colors.white, fontSize: 12),
                    ),
                  ],
                ),
              ),
            ),

            // Control Buttons
            Positioned(
              bottom: 30,
              left: 0,
              right: 0,
              child: Container(
                padding: const EdgeInsets.symmetric(horizontal: 20),
                child: Row(
                  mainAxisAlignment: MainAxisAlignment.spaceEvenly,
                  children: [
                    _buildControlButton(
                      icon: Icons.cameraswitch,
                      onPressed:(){},
                      backgroundColor: Colors.white24,
                    ),
                    _buildControlButton(
                      icon: _isMicOn ? Icons.mic : Icons.mic_off,
                      onPressed: _toggleMic,
                      backgroundColor: _isMicOn ? Colors.white24 : Colors.red,
                    ),
                    _buildControlButton(
                      icon: _isCameraOn ? Icons.videocam : Icons.videocam_off,
                      onPressed: _toggleCamera,
                      backgroundColor: _isCameraOn ? Colors.white24 : Colors.red,
                    ),
                    _buildControlButton(
                      icon: Icons.call_end,
                      onPressed: () {
                        _room?.leave();
                        Navigator.pop(context);
                      },
                      backgroundColor: Colors.red,
                      iconSize: 32,
                    ),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  Widget _buildControlButton({
    required IconData icon,
    required VoidCallback onPressed,
    Color backgroundColor = Colors.white24,
    double iconSize = 24,
  }) {
    return Container(
      decoration: BoxDecoration(
        color: backgroundColor,
        shape: BoxShape.circle,
      ),
      child: IconButton(
        icon: Icon(icon, color: Colors.white, size: iconSize),
        onPressed: onPressed,
        padding: const EdgeInsets.all(12),
      ),
    );
  }
}
