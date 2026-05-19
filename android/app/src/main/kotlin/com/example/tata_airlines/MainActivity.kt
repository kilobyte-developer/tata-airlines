package com.example.tata_airlines

import android.bluetooth.BluetoothAdapter
import android.bluetooth.BluetoothDevice
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter

import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private val CHANNEL =
        "tata_airlines/bluetooth"

    override fun configureFlutterEngine(
        flutterEngine: FlutterEngine
    ) {

        super.configureFlutterEngine(
            flutterEngine
        )

        MethodChannel(
            flutterEngine.dartExecutor.binaryMessenger,
            CHANNEL
        ).setMethodCallHandler { call, result ->

            if (call.method == "getConnectedDevice") {

                val bluetoothAdapter =
                    BluetoothAdapter.getDefaultAdapter()

                val bondedDevices =
                    bluetoothAdapter?.bondedDevices

                var connectedDevice =
                    "No Device Connected"

                bondedDevices?.forEach { device ->

                    if (device.bondState ==
                        BluetoothDevice.BOND_BONDED
                    ) {

                        connectedDevice =
                            device.name
                    }
                }

                result.success(
                    connectedDevice
                )

            } else if (
                call.method == "startService"
            ) {

                val serviceIntent =
                    Intent(
                        this,
                        BluetoothForegroundService::class.java
                    )

                startForegroundService(
                    serviceIntent
                )

                result.success(
                    "Service Started"
                )

            } else if (
                call.method == "updateDelay"
            ) {

                val delay =
                    call.arguments as Int

                BluetoothForegroundService.delaySeconds =
                    delay.toLong()

                result.success(true)

            } else if (
                call.method == "updateSelectedDevice"
            ) {

                val device =
                    call.arguments as String

                BluetoothForegroundService.selectedDevice =
                    device

                result.success(true)

            } else if (
                call.method == "saveAudioPath"
            ) {

                val path =
                    call.arguments as String

                val prefs =
                    getSharedPreferences(
                        "TataAirlinesPrefs",
                        MODE_PRIVATE
                    )

                prefs.edit()
                    .putString(
                        "audioPath",
                        path
                    )
                    .apply()

                result.success(true)
            }
        }

        val bluetoothReceiver =
            object : BroadcastReceiver() {

                override fun onReceive(
                    context: Context?,
                    intent: Intent?
                ) {

                    if (intent?.action ==
                        BluetoothDevice.ACTION_ACL_CONNECTED
                    ) {

                        val device:
                                BluetoothDevice? =
                            intent.getParcelableExtra(
                                BluetoothDevice.EXTRA_DEVICE
                            )

                        val deviceName =
                            device?.name
                                ?: "Unknown Device"

                        MethodChannel(
                            flutterEngine.dartExecutor.binaryMessenger,
                            CHANNEL
                        ).invokeMethod(
                            "bluetoothConnected",
                            deviceName
                        )
                    }
                }
            }

        val filter = IntentFilter(
            BluetoothDevice.ACTION_ACL_CONNECTED
        )

        registerReceiver(
            bluetoothReceiver,
            filter
        )
    }
}