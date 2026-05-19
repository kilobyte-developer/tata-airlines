package com.example.tata_airlines

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.Service
import android.bluetooth.BluetoothDevice
import android.content.BroadcastReceiver
import android.content.Context
import android.content.Intent
import android.content.IntentFilter
import android.media.MediaPlayer
import android.os.Build
import android.os.Handler
import android.os.IBinder
import android.os.Looper

class BluetoothForegroundService : Service() {

    private val channelId =
        "tata_airlines_service"

    private lateinit var mediaPlayer:
            MediaPlayer

    private val bluetoothReceiver =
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

                    val prefs =
                        getSharedPreferences(
                            "FlutterSharedPreferences",
                            MODE_PRIVATE
                        )

                    val selectedDevice =
                        prefs.getString(
                            "flutter.selectedDevice",
                            ""
                        )

                    val delaySeconds =
                        prefs.getLong(
                            "flutter.delaySeconds",
                            5L
                        )

                    // Ignore other devices
                    if (deviceName !=
                        selectedDevice
                    ) {
                        return
                    }

                    Handler(
                        Looper.getMainLooper()
                    ).postDelayed({

                        mediaPlayer =
                            MediaPlayer.create(
                                applicationContext,
                                R.raw.welcome
                            )

                        mediaPlayer.start()

                    }, delaySeconds * 1000)
                }
            }
        }

    override fun onCreate() {
        super.onCreate()

        createNotificationChannel()

        val filter =
            IntentFilter(
                BluetoothDevice.ACTION_ACL_CONNECTED
            )

        registerReceiver(
            bluetoothReceiver,
            filter
        )

        val notification:
                Notification =
            Notification.Builder(
                this,
                channelId
            )
                .setContentTitle(
                    "Tata Airlines"
                )
                .setContentText(
                    "Bluetooth listener active"
                )
                .setSmallIcon(
                    android.R.drawable.ic_media_play
                )
                .build()

        startForeground(
            1,
            notification
        )
    }

    override fun onDestroy() {
        super.onDestroy()

        unregisterReceiver(
            bluetoothReceiver
        )
    }

    override fun onBind(
        intent: Intent?
    ): IBinder? {
        return null
    }

    private fun createNotificationChannel() {

        if (Build.VERSION.SDK_INT >=
            Build.VERSION_CODES.O
        ) {

            val serviceChannel =
                NotificationChannel(
                    channelId,
                    "Tata Airlines Service",
                    NotificationManager.IMPORTANCE_LOW
                )

            val manager =
                getSystemService(
                    NotificationManager::class.java
                )

            manager.createNotificationChannel(
                serviceChannel
            )
        }
    }
}