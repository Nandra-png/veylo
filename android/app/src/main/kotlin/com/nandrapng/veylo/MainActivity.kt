package com.nandrapng.veylo

import android.content.Intent
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private var channel: MethodChannel? = null
    private var pending: String? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).also {
            it.setMethodCallHandler { call, result ->
                if (call.method == METHOD_INITIAL) {
                    result.success(pending)
                    pending = null
                } else {
                    result.notImplemented()
                }
            }
        }
        pending = extract(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        val value = extract(intent) ?: return
        val current = channel
        if (current == null) {
            pending = value
        } else {
            current.invokeMethod(METHOD_SHARED, value)
        }
    }

    private fun extract(intent: Intent?): String? {
        if (intent == null) return null
        if (intent.action != Intent.ACTION_SEND) return null
        if (intent.type?.startsWith("text/") != true) return null
        val value = intent.getStringExtra(Intent.EXTRA_TEXT)?.trim()
        if (value.isNullOrEmpty()) return null
        return value
    }

    companion object {
        private const val CHANNEL = "veylo/share"
        private const val METHOD_INITIAL = "initialShared"
        private const val METHOD_SHARED = "shared"
    }
}
