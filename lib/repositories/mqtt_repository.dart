import 'dart:convert';
import 'dart:io';

import 'package:flutter/services.dart';
import 'package:flutter_background_service/flutter_background_service.dart';
import 'package:flutter_local_notifications/flutter_local_notifications.dart';
import 'package:get_it/get_it.dart';
import 'package:hive/hive.dart';
import 'package:mqtt_client/mqtt_client.dart';
import 'package:mqtt_client/mqtt_server_client.dart';
import 'package:path_provider/path_provider.dart';
import 'package:quick_change_over/models/user.dart';
import 'package:quick_change_over/utils/custom_toast.dart';

import '../utils/constant.dart';

class MqttRepository {
  var pongCount = 0; // Pong counter

  /// Create a [AndroidNotificationChannel] for heads up notifications
  static AndroidNotificationChannel androidChannel = AndroidNotificationChannel(
    'high_importance_channel', // id
    'High Importance Notifications', // title
    // 'This channel is used for important notifications.', // description
    importance: Importance.max,
    enableVibration: true,
    playSound: true,
    enableLights: true,
  );

  Future<int> setupMqtt() async {
    final service = GetIt.I<FlutterBackgroundService>();
    try {
      if (await service.isRunning()) {
        service.invoke('refresh');
      } else {
        await service.configure(
            iosConfiguration: IosConfiguration(),
            androidConfiguration: AndroidConfiguration(
              // this will be executed when app is in foreground or background in separated isolate
              onStart: setMqtt,

              // auto start service
              autoStart: true,
              autoStartOnBoot: true,
              isForegroundMode: true,

              notificationChannelId: androidChannel
                  .id, // this must match with notification channel you created above.
              initialNotificationTitle: 'Quick Change Over',
              initialNotificationContent: 'Sistem notifikasi aktif',
            ));
        // service.startService();
      }
    } catch (e) {
      print(e);
    }

    return 1;
  }

  @pragma('vm:entry-point')
  static Future<int> setMqtt(ServiceInstance serviceInstance) async {
    // final client = MqttServerClient('127.0.0.1', '');
     final client = MqttServerClient('10.192.9.11', '');
    // final client = MqttServerClient('techpack-iot.duckdns.org', ''); // DEV

    final dir = await getApplicationDocumentsDirectory();
    Hive.registerAdapter(UserAdapter());
    final box = await Hive.openLazyBox(boxUser, path: '${dir.path}/hive_db');
    final user = await box.get(kUserData) as User;
    final String clientId = user.uuid;
    final String topicC = user.roleId.toString();
    final String topic2C = user.email.toString();


    serviceInstance.on('stopService').listen((event) {
      serviceInstance.stopSelf();

      try {
        client.unsubscribe('qco/${user.roleId}');
        client.unsubscribe("handheld/alert/$topic2C");
        client.disconnect();
      } catch (e) {
        print(e);
      }
    });

    serviceInstance.on('refresh').listen((event) {
      try {
        client.unsubscribe('qco/${user.roleId}');
        client.unsubscribe("handheld/alert/$topic2C");
        client.disconnect();
      } catch (e) {
        print(e);
      }
    });

    /// A websocket URL must start with ws:// or wss:// or Dart will throw an exception, consult your websocket MQTT broker
    /// for details.
    /// To use websockets add the following lines -:
    /// client.useWebSocket = true;
    /// client.port = 80;  ( or whatever your WS port is)
    /// There is also an alternate websocket implementation for specialist use, see useAlternateWebSocketImplementation
    /// Note do not set the secure flag if you are using wss, the secure flags is for TCP sockets only.
    /// You can also supply your own websocket protocol list or disable this feature using the websocketProtocols
    /// setter, read the API docs for further details here, the vast majority of brokers will support the client default
    /// list so in most cases you can ignore this.

    /// Set logging on if needed, defaults to off
    client.logging(on: true);

    /// Set the correct MQTT protocol for mosquito
    client.setProtocolV311();
    client.port = 1883;

    /// If you intend to use a keep alive you must set it here otherwise keep alive will be disabled.
    client.keepAlivePeriod = 20;

    /// The connection timeout period can be set if needed, the default is 5 seconds.
    client.connectTimeoutPeriod = 8000; // milliseconds

    /// Add the unsolicited disconnection callback
    client.onDisconnected = () async {
      print('EXAMPLE::OnDisconnected client callback - Client disconnection');
      try {
        client.connect().then((value) {
          var topic = "qco/$topicC";
          var topic2 = "handheld/alert/$topic2C";
          client.subscribe(topic, MqttQos.atLeastOnce);
          client.subscribe(topic2, MqttQos.atLeastOnce);
        });
      } catch (e) {
        // Raised by the client when connection fails.
        CustomToast.showToastSuccess('Disconnected from mqtt');
        FlutterLocalNotificationsPlugin().show(
          9999,
          'Disconected',
          'Sambungan anda terputus, untuk menerima notifikasi tolong buka kembali aplikasi Quick Change Over',
          NotificationDetails(
            android: AndroidNotificationDetails(
              androidChannel.id,
              androidChannel.name,
              // androidChannel.description,
            ),
          ),
        );
        if (client.connectionStatus!.disconnectionOrigin ==
            MqttDisconnectionOrigin.solicited) {
          print(
              'EXAMPLE::OnDisconnected callback is solicited, this is correct');
        } else {
          print(
              'EXAMPLE::OnDisconnected callback is unsolicited or none, this is incorrect - exiting');
        }
      }
    };

    /// Add the successful connection callback
    client.onConnected = onConnected;

    /// Add a subscribed callback, there is also an unsubscribed callback if you need it.
    /// You can add these before connection or change them dynamically after connection if
    /// you wish. There is also an onSubscribeFail callback for failed subscriptions, these
    /// can fail either because you have tried to subscribe to an invalid topic or the broker
    /// rejects the subscribe request.
    client.onSubscribed = onSubscribed;

    /// Set a ping received callback if needed, called whenever a ping response(pong) is received
    /// from the broker.
    client.pongCallback = pong;

    /// Create a connection message to use or use the default one. The default one sets the
    /// client identifier, any supplied username/password and clean session,
    /// an example of a specific one below.
    final connMess = MqttConnectMessage()
        .withClientIdentifier(clientId)
        .withWillTopic('qco') // If you set this you must set a will message
        .withWillMessage('subscribing to qco/$topicC')
        // .startClean() // Non persistent session for testing
        .withWillQos(MqttQos.atLeastOnce);
    print('EXAMPLE::Mosquitto client connecting....');

    client.connectionMessage = connMess;

    /// Connect the client, any errors here are communicated by raising of the appropriate exception. Note
    /// in some circumstances the broker will just disconnect us, see the spec about this, we however will
    /// never send malformed messages.
    try {
      await client.connect();
    } on NoConnectionException catch (e) {
      // Raised by the client when connection fails.
      print('EXAMPLE::client exception - $e');
      CustomToast.showToastError('client exception - $e');
      await Clipboard.setData(ClipboardData(text: "client exception - $e"));
      client.disconnect();
      return 0;
    } on SocketException catch (e) {
      // Raised by the socket layer
      print('EXAMPLE::socket exception - $e');
      CustomToast.showToastError('socket exception - $e');
      await Clipboard.setData(ClipboardData(text: "socket exception - $e"));
      client.disconnect();
      return 0;
    }

    /// Check we are connected
    if (client.connectionStatus!.state == MqttConnectionState.connected) {
      print('EXAMPLE::Mosquitto client connected');
    } else {
      /// Use status here rather than state if you also want the broker return code.
      print(
          'EXAMPLE::ERROR Mosquitto client connection failed - disconnecting, status is ${client.connectionStatus}');
      client.disconnect();
      return (0);
    }

    /// Ok, lets try a subscription
    print('EXAMPLE::Subscribing to the $topicC topic');
    // const topic = '#'; // Not a wildcard topic
    var topic = "qco/$topicC"; // Not a wildcard topic
    client.subscribe(topic, MqttQos.atLeastOnce);
    
    // Subscribe to additional topics
    var topic2 = "handheld/alert/$topic2C";
    client.subscribe(topic2, MqttQos.atLeastOnce);
    print('EXAMPLE::Subscribing to the $topic2 topic');

    client.updates!.listen((List<MqttReceivedMessage<MqttMessage?>>? c) {
      final recMess = c![0].payload as MqttPublishMessage;
      final pt = MqttPublishPayload.bytesToStringAsString(recMess.payload.message);
      final ptx = pt.toString();


      String topic = c[0].topic;

      // Apply different logic based on the topic
      if (topic == "qco/$topicC") {
        final message = Map<String, String>.from(json.decode(pt));

        // Logic for topic1
        // Show notification or perform other actions
        FlutterLocalNotificationsPlugin().show(
          recMess.payload.hashCode,
          message['title'],
          message['body'],
          NotificationDetails(
            android: AndroidNotificationDetails(
              androidChannel.id,
              androidChannel.name,
            ),
          ),
        );
      } else if (topic == "handheld/alert/$topic2C") {
        FlutterLocalNotificationsPlugin().show(
          recMess.payload.hashCode,
          "eShopFloor", // Hardcoded title
          pt, // Use payload as notification body
          NotificationDetails(
            android: AndroidNotificationDetails(
              androidChannel.id,
              androidChannel.name,
              ),
            ),
          );
      } else {
          final message = Map<String, String>.from(json.decode(pt));

          FlutterLocalNotificationsPlugin().show(
          recMess.payload.hashCode,
          message['title'],
          message['body'],
          NotificationDetails(
            android: AndroidNotificationDetails(
              androidChannel.id,
              androidChannel.name,
            ),
          ),
        );
      }

      print('EXAMPLE::Change notification:: topic is <$topic>, payload is <-- $pt -->');
      print('');
    });


    /// The client has a change notifier object(see the Observable class) which we then listen to to get
    /// notifications of published updates to each subscribed topic.

    /// If needed you can listen for published messages that have completed the publishing
    /// handshake which is Qos dependant. Any message received on this stream has completed its
    /// publishing handshake with the broker.
    // client.published!.listen((MqttPublishMessage message) {
    //   print(
    //       'EXAMPLE::Published notification:: topic is ${message.variableHeader!.topicName}, with Qos ${message.header!.qos}');
    // });

    /// Lets publish to our topic
    /// Use the payload builder rather than a raw buffer
    /// Our known topic to publish to
    // const pubTopic = 'Dart/Mqtt_client/testtopic';
    // final builder = MqttClientPayloadBuilder();
    // builder.addString('Hello from mqtt_client');

    /// Subscribe to it
    // print('EXAMPLE::Subscribing to the Dart/Mqtt_client/testtopic topic');
    // client.subscribe(pubTopic, MqttQos.exactlyOnce);

    /// Publish it
    // print('EXAMPLE::Publishing our topic');
    // client.publishMessage(pubTopic, MqttQos.exactlyOnce, builder.payload!);

    /// Ok, we will now sleep a while, in this gap you will see ping request/response
    /// messages being exchanged by the keep alive mechanism.
    // print('EXAMPLE::Sleeping....');
    // await MqttUtilities.asyncSleep(60);

    /// Finally, unsubscribe and exit gracefully
    // print('EXAMPLE::Unsubscribing');
    // client.unsubscribe(topic);

    /// Wait for the unsubscribe message from the broker if you wish.
    // await MqttUtilities.asyncSleep(2);
    // client.disconnect();
    return 1;
  }

  /// The subscribed callback
  static void onSubscribed(String topic) {
    print('EXAMPLE::Subscription confirmed for topic $topic');
        CustomToast.showToastSuccess(
        'Subscribed to topic : $topic');
  }
  

  /// The successful connect callback
  static void onConnected() {
    print(
        'EXAMPLE::OnConnected client callback - Client connection was successful');
    CustomToast.showToastSuccess(
        'Koneksi dengan sistem Notifikasi telah diperbarui');
  }

  /// Pong callback
  static void pong() {
    print('EXAMPLE::Ping response client callback invoked');
  }
}
