package com.example.tata_airlines

import android.app.Notification
import android.app.NotificationChannel
import android.app.NotificationManager
import android.app.PendingIntent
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
import android.widget.Toast

class BluetoothForegroundService : Service() {

    companion object {

        var selectedDevice = ""

        var delaySeconds = 5L
    }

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

                    if (deviceName != selectedDevice) {
                        return
                    }

                    val prefs =
                        getSharedPreferences(
                            "TataAirlinesPrefs",
                            MODE_PRIVATE
                        )

                    val audioPath =
                        prefs.getString(
                            "audioPath",
                            ""
                        ) ?: ""

                    Handler(
                        Looper.getMainLooper()
                    ).postDelayed({

                        if (audioPath.isNotEmpty()) {

                            mediaPlayer = MediaPlayer()

                            mediaPlayer.setDataSource(
                                audioPath
                            )

                            mediaPlayer.prepare()

                            mediaPlayer.start()
                        }

                    }, delaySeconds * 1000)
                }
            }
        }

    override fun onCreate() {
        super.onCreate()

        Toast.makeText(
            this,
            "Tata Airlines Service Running",
            Toast.LENGTH_SHORT
        ).show()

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

    override fun onStartCommand(
        intent: Intent?,
        flags: Int,
        startId: Int
    ): Int {

        return START_STICKY
    }

    override fun onTaskRemoved(
        rootIntent: Intent?
    ) {

        val restartServiceIntent =
            Intent(
                applicationContext,
                BluetoothForegroundService::class.java
            )

        restartServiceIntent.setPackage(
            packageName
        )

        val restartPendingIntent =
            PendingIntent.getService(
                this,
                1,
                restartServiceIntent,
                PendingIntent.FLAG_ONE_SHOT or
                        PendingIntent.FLAG_IMMUTABLE
            )

        val alarmService =
            getSystemService(
                Context.ALARM_SERVICE
            ) as android.app.AlarmManager

        alarmService.set(
            android.app.AlarmManager.ELAPSED_REALTIME,
            android.os.SystemClock.elapsedRealtime() + 1000,
            restartPendingIntent
        )

        super.onTaskRemoved(
            rootIntent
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