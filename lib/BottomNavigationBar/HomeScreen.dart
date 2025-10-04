import 'package:cloud_firestore/cloud_firestore.dart';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:firebase_messaging/firebase_messaging.dart';
import 'package:flutter/material.dart';
import 'package:oladoc/CardListenerScreen/VideoCallScreen.dart';
import 'package:oladoc/Services/fcm_services.dart';
import 'package:oladoc/utiles/Constant.dart';
import 'package:permission_handler/permission_handler.dart';
import '../Services/localNotificationServices.dart';
import '../widgets/Custom_app_bar.dart' show CustomAppBar;
import '../widgets/Service_cards.dart';
import '../widgets/Subscription_plan_card.dart';
import '../widgets/latest_healthzone.dart';
import '../widgets/sideDrawer.dart' show Sidedrawer;
import '../widgets/specialized_health_card.dart';
import '../widgets/specilalizations_grid_card.dart';

class HomeScreen extends StatefulWidget {
  @override
  State<HomeScreen> createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  final _firestore = FirebaseFirestore.instance;
  final _currentUser = FirebaseAuth.instance.currentUser;

  @override
  void initState()  {
    super.initState();
    _initFCM();
    _listenIncomingCalls();
  }
  Future<void> _initFCM() async {
    await FcmService.saveTokenToFirestore();
    FirebaseMessaging.onMessage.listen((RemoteMessage message) {
      print('Foreground message received: ${message.notification?.title}');
      LocalNotificationService.showNotification(message);
    });
  }

  void _listenIncomingCalls() {
    if (_currentUser == null) return;

    _firestore
        .collection('calls')
        .where('receiverId', isEqualTo: _currentUser!.uid)
        .where('status', isEqualTo: 'ringing')
        .snapshots()
        .listen((snapshot) {
      print("Incoming calls snapshot: ${snapshot.docs.length}");
      for (var doc in snapshot.docs) {
        final data = doc.data();
        final callerName = data['callerName'] ?? 'Unknown';
        final roomId = data['channelName'] ?? doc.id;
        print("Incoming call from: $callerName, callerName: $roomId, docId: ${doc.id}");
        // Agar dialog already open nahi hai to show karo
        if (mounted) {
          _showIncomingCallDialog(callerName, roomId, doc.id);
        }
      }
    });
  }
  void _showIncomingCallDialog(
      String callerName, String roomId, String callDocId) {
    showDialog(
      context: context,
      barrierDismissible: false,
      builder: (context) => AlertDialog(
        title: Text("Incoming Call"),
        content: Text("Call from $callerName"),
        actions: [
          TextButton(
            onPressed: () {
              // Decline the call
              _firestore.collection('calls').doc(callDocId).update({
                'status': 'declined',
              });
              Navigator.pop(context);
            },
            child: const Text("Decline"),
          ),
          ElevatedButton(
            onPressed: () async {
              // Accept the call
              _firestore.collection('calls').doc(callDocId).update({
                'status': 'accepted',
              });
              Navigator.pop(context);

              await [Permission.camera, Permission.microphone].request();

              Navigator.push(
                context,
                MaterialPageRoute(
                  builder: (context) => VideoCallScreen(
                    token: AppConstants.videoSdkToken,
                    roomId: roomId,
                  ),
                ),
              );
            },
            child: const Text("Accept"),
          ),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      drawer: const Sidedrawer(),
      floatingActionButton: FloatingActionButton(
        onPressed: () {
          print("Add functionality");
        },
        child: Image.asset(
          "assets/images/telephone.png",
          width: 35,
          height: 35,
          color: Colors.white,
        ),
        shape: CircleBorder(),
        backgroundColor: Color(0xFFFF9C13),
      ),
      body: CustomScrollView(
        slivers: [
          CustomAppBar(),
          ServiceCards(channel: "testchannel"),
          SpecializedHealthCard(),
          SpecializationsGrid(),
          LatestHealthZone(),
          SubscriptionPlanCard(),
        ],
      ),
    );
  }
}
