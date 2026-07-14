package com.example.lris_faq_flutter

import android.content.pm.PackageManager
import android.os.Bundle
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel
import com.robotemi.sdk.Robot
import com.robotemi.sdk.TtsRequest
import com.robotemi.sdk.listeners.OnRobotReadyListener

class MainActivity: FlutterActivity(), OnRobotReadyListener {
    private val CHANNEL = "com.lris.faq/temi"
    private var robot: Robot? = null

    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        try {
            robot = Robot.getInstance()
        } catch (e: Exception) {
            // Not on Temi
        }
    }

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).setMethodCallHandler { call, result ->
            when (call.method) {
                "isOnTemi" -> {
                    result.success(robot != null)
                }
                "speak" -> {
                    val text = call.argument<String>("text") ?: ""
                    try {
                        robot?.speak(TtsRequest.create(text, isShowOnConversationLayer = false))
                        result.success(null)
                    } catch (e: Exception) {
                        result.error("ERROR", e.message, null)
                    }
                }
                "cancelTts" -> {
                    try {
                        robot?.cancelAllTtsRequests()
                        result.success(null)
                    } catch (e: Exception) {
                        result.error("ERROR", e.message, null)
                    }
                }
                else -> {
                    result.notImplemented()
                }
            }
        }
    }

    override fun onStart() {
        super.onStart()
        try { robot?.addOnRobotReadyListener(this) } catch (e: Exception) {}
    }

    override fun onStop() {
        super.onStop()
        try { robot?.removeOnRobotReadyListener(this) } catch (e: Exception) {}
    }

    override fun onRobotReady(isReady: Boolean) {
        if (isReady) {
            try {
                val activityInfo = packageManager.getActivityInfo(componentName, PackageManager.GET_META_DATA)
                robot?.onStart(activityInfo)
                robot?.setKioskModeOn(true)
            } catch (e: Exception) {}
        }
    }
}
