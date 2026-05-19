// lib/screens/home_screen.dart

import 'dart:async';

import 'package:file_picker/file_picker.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:provider/provider.dart';

import '../providers/app_provider.dart';

class HomeScreen extends StatefulWidget {

  const HomeScreen({
    super.key,
  });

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

        connectedDevice =
            deviceName;
      });

    } catch (e) {

      debugPrint(
        "Error loading device: $e",
      );
    }
  }

  Future<void>
      _handleBluetoothEvents(
    MethodCall call,
  ) async {

    if (call.method ==
        "bluetoothConnected") {

      final String deviceName =
          call.arguments;

      setState(() {

        connectedDevice =
            deviceName;
      });
    }
  }

  Widget buildSectionTitle({
    required IconData icon,
    required String title,
  }) {

    return Row(

      children: [

        Icon(
          icon,
          color:
              Colors.cyanAccent,
          size: 24,
        ),

        const SizedBox(
          width: 12,
        ),

        Text(

          title,

          style: const TextStyle(

            fontSize: 18,

            fontWeight:
                FontWeight.bold,
          ),
        ),
      ],
    );
  }

  @override
  Widget build(BuildContext context) {

    final provider =
        Provider.of<AppProvider>(
      context,
    );

    return Scaffold(

      appBar: AppBar(

        title: const Column(

          children: [

            Text(
              "Tata Airlines",
            ),

            SizedBox(height: 4),

            Text(

              "Drive Connected",

              style: TextStyle(

                fontSize: 12,

                color:
                    Colors.white60,

                fontWeight:
                    FontWeight.w400,
              ),
            ),
          ],
        ),
      ),

      body: SingleChildScrollView(

        padding:
            const EdgeInsets.all(
          20,
        ),

        child: Column(

          crossAxisAlignment:
              CrossAxisAlignment
                  .start,

          children: [

            /// CONNECTED DEVICE CARD

            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  24,
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    buildSectionTitle(

                      icon: Icons
                          .bluetooth_rounded,

                      title:
                          "Connected Device",
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    Container(

                      padding:
                          const EdgeInsets
                              .all(18),

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.white
                                .withOpacity(
                          0.05,
                        ),

                        borderRadius:
                            BorderRadius
                                .circular(
                          18,
                        ),
                      ),

                      child: Row(

                        children: [

                          const Icon(

                            Icons.headphones_rounded,

                            color:
                                Colors.white70,
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Expanded(

                            child: Text(

                              connectedDevice,

                              style:
                                  const TextStyle(

                                fontSize:
                                    16,

                                fontWeight:
                                    FontWeight
                                        .w500,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    SizedBox(

                      width:
                          double.infinity,

                      height: 56,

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

                        child:
                            const Text(
                          "SET AS TRIGGER DEVICE",
                        ),
                      ),
                    ),

                    const SizedBox(
                      height: 28,
                    ),

                    buildSectionTitle(

                      icon:
                          Icons.route_rounded,

                      title:
                          "Trigger Device",
                    ),

                    const SizedBox(
                      height: 20,
                    ),

                    Text(

                      provider.selectedDevice
                              .isEmpty
                          ? "No Trigger Device Selected"
                          : provider
                              .selectedDevice,

                      style:
                          const TextStyle(

                        fontSize: 16,

                        color:
                            Colors.white70,
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 28,
            ),

            /// DELAY CARD

            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  24,
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    buildSectionTitle(

                      icon:
                          Icons.timer_rounded,

                      title:
                          "Playback Delay",
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    Center(

                      child: Text(

                        "${provider.delaySeconds.toInt()}s",

                        style:
                            const TextStyle(

                          fontSize: 44,

                          fontWeight:
                              FontWeight.bold,

                          color:
                              Colors.cyanAccent,
                        ),
                      ),
                    ),

                    Slider(

                      value:
                          provider.delaySeconds,

                      min: 0,

                      max: 30,

                      divisions: 30,

                      onChanged:
                          (value) {

                        provider
                            .updateDelay(
                          value,
                        );
                      },
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 28,
            ),

            /// AUDIO CARD

            Card(

              child: Padding(

                padding:
                    const EdgeInsets.all(
                  24,
                ),

                child: Column(

                  crossAxisAlignment:
                      CrossAxisAlignment
                          .start,

                  children: [

                    buildSectionTitle(

                      icon:
                          Icons.music_note_rounded,

                      title:
                          "Welcome Audio",
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    Container(

                      padding:
                          const EdgeInsets
                              .all(18),

                      decoration:
                          BoxDecoration(

                        color:
                            Colors.white
                                .withOpacity(
                          0.05,
                        ),

                        borderRadius:
                            BorderRadius
                                .circular(
                          18,
                        ),
                      ),

                      child: Row(

                        children: [

                          const Icon(

                            Icons
                                .audio_file_rounded,

                            color:
                                Colors.white70,
                          ),

                          const SizedBox(
                            width: 12,
                          ),

                          Expanded(

                            child: Text(

                              provider
                                      .selectedAudioPath
                                      .isEmpty
                                  ? "No Audio Selected"
                                  : provider
                                      .selectedAudioPath,

                              maxLines: 2,

                              overflow:
                                  TextOverflow
                                      .ellipsis,

                              style:
                                  const TextStyle(

                                fontSize:
                                    14,

                                color:
                                    Colors.white70,
                              ),
                            ),
                          ),
                        ],
                      ),
                    ),

                    const SizedBox(
                      height: 24,
                    ),

                    SizedBox(

                      width:
                          double.infinity,

                      height: 56,

                      child:
                          ElevatedButton(

                        onPressed:
                            () async {

                          FilePickerResult?
                              result =
                              await FilePicker
                                  .platform
                                  .pickFiles(
                            type:
                                FileType
                                    .audio,
                          );

                          if (result !=
                              null) {

                            final path =
                                result
                                    .files
                                    .single
                                    .path!;

                            await provider
                                .setAudioPath(
                              path,
                            );
                          }
                        },

                        child:
                            const Text(
                          "SELECT AUDIO",
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            const SizedBox(
              height: 40,
            ),
          ],
        ),
      ),
    );
  }
}