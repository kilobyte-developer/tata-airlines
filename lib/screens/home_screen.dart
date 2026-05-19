import 'dart:async';

import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';
import '../services/audio_service.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({super.key});

  @override
  State<HomeScreen> createState() =>
      _HomeScreenState();
}

class _HomeScreenState
    extends State<HomeScreen> {

  static const platform =
      MethodChannel(
    'tata_airlines/bluetooth',
  );

  String connectedDevice =
      "No Device Connected";

  @override
  void initState() {
    super.initState();

    platform.setMethodCallHandler(
      _handleBluetoothEvents,
    );

    _loadConnectedDevice();

    _startForegroundService();
  }

  Future<void>
      _startForegroundService() async {

    try {

      await platform.invokeMethod(
        'startService',
      );

    } catch (e) {

      debugPrint(
        "Error starting service: $e",
      );
    }
  }

  Future<void>
      _loadConnectedDevice() async {

    try {

      final String deviceName =
          await platform.invokeMethod(
        'getConnectedDevice',
      );

      setState(() {
        connectedDevice = deviceName;
      });

    } catch (e) {

      debugPrint(
        "Error loading device: $e",
      );
    }
  }

  Future<void> _handleBluetoothEvents(
      MethodCall call) async {

    if (call.method ==
        "bluetoothConnected") {

      final String deviceName =
          call.arguments;

      final provider =
          Provider.of<AppProvider>(
        context,
        listen: false,
      );

      setState(() {
        connectedDevice = deviceName;
      });

      if (deviceName !=
          provider.selectedDevice) {
        return;
      }

      
    }
  }

  @override
  Widget build(BuildContext context) {

    final provider =
        Provider.of<AppProvider>(
      context,
    );

    return Scaffold(

      appBar: AppBar(
        title: const Text(
          "Tata Airlines",
        ),
        centerTitle: true,
      ),

      body: Padding(
        padding:
            const EdgeInsets.all(20),

        child: Column(
          crossAxisAlignment:
              CrossAxisAlignment.start,

          children: [

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      "Connected Device",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      connectedDevice,
                      style:
                          const TextStyle(
                        fontSize: 16,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    SizedBox(
                      width:
                          double.infinity,
                      height: 50,

                      child:
                          ElevatedButton(
                        onPressed:
                            connectedDevice ==
                                    "No Device Connected"
                                ? null
                                : () async {

                                    await provider
                                        .setSelectedDevice(
                                      connectedDevice,
                                    );
                                  },

                        child: const Text(
                          "SET AS TRIGGER DEVICE",
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    const Text(
                      "Selected Trigger Device",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 10,
                    ),

                    Text(
                      provider
                              .selectedDevice
                              .isEmpty
                          ? "No Device Selected"
                          : provider
                              .selectedDevice,

                      style:
                          const TextStyle(
                        fontSize: 16,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            Card(
              child: Padding(
                padding:
                    const EdgeInsets.all(20),

                child: Column(
                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    const Text(
                      "Playback Delay",
                      style: TextStyle(
                        fontSize: 18,
                        fontWeight:
                            FontWeight.bold,
                      ),
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Slider(
                      value: provider
                          .delaySeconds,

                      min: 0,
                      max: 30,
                      divisions: 30,

                      label:
                          "${provider.delaySeconds.toInt()} sec",

                      onChanged:
                          (value) {

                        provider
                            .updateDelay(
                          value,
                        );
                      },
                    ),

                    Text(
                      "${provider.delaySeconds.toInt()} seconds",
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(height: 20),

            SizedBox(
              width: double.infinity,
              height: 55,

              child: ElevatedButton(
                onPressed: () async {

                  await Future.delayed(
                    Duration(
                      seconds: provider
                          .delaySeconds
                          .toInt(),
                    ),
                  );

                  await AudioService
                      .playWelcomeAudio();
                },

                child: const Text(
                  "TEST PLAYBACK",
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }
}