package com.nandrapng.veylo

import android.app.Activity
import android.app.role.RoleManager
import android.content.Intent
import android.net.Uri
import android.os.Build
import android.provider.Settings
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {

    private var channel: MethodChannel? = null
    private var pending: Map<String, String>? = null

    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        channel = MethodChannel(flutterEngine.dartExecutor.binaryMessenger, CHANNEL).also {
            it.setMethodCallHandler { call, result ->
                when (call.method) {
                    METHOD_INITIAL -> {
                        result.success(pending)
                        pending = null
                    }
                    METHOD_OPEN_BROWSER -> {
                        val url = call.arguments as? String
                        result.success(url != null && openInBrowser(url))
                    }
                    METHOD_IS_HANDLER -> result.success(isLinkHandler())
                    METHOD_REQUEST_ROLE -> result.success(requestHandlerRole())
                    else -> result.notImplemented()
                }
            }
        }
        pending = extract(intent)
    }

    override fun onNewIntent(intent: Intent) {
        super.onNewIntent(intent)
        setIntent(intent)
        val value = extract(intent) ?: return
        val current = channel
        if (current == null) {
            pending = value
        } else {
            current.invokeMethod(METHOD_INTAKE, value)
        }
    }

    private fun extract(intent: Intent?): Map<String, String>? {
        if (intent == null) return null
        return when (intent.action) {
            Intent.ACTION_VIEW -> {
                val data = intent.dataString?.trim()
                if (data.isNullOrEmpty()) null else mapOf("kind" to "link", "value" to data)
            }
            Intent.ACTION_SEND -> {
                if (intent.type?.startsWith("text/") != true) return null
                val value = intent.getStringExtra(Intent.EXTRA_TEXT)?.trim()
                if (value.isNullOrEmpty()) null else mapOf("kind" to "text", "value" to value)
            }
            else -> null
        }
    }

    private fun isLinkHandler(): Boolean {
        return try {
            val probe = Intent(Intent.ACTION_VIEW, Uri.parse("https://veylo.app"))
                .addCategory(Intent.CATEGORY_BROWSABLE)
            val resolved = packageManager.resolveActivity(probe, 0)
            resolved?.activityInfo?.packageName == packageName
        } catch (_: Exception) {
            false
        }
    }

    private fun requestHandlerRole(): Boolean {
        if (Build.VERSION.SDK_INT >= Build.VERSION_CODES.Q) {
            try {
                val manager = getSystemService(RoleManager::class.java)
                if (manager != null && manager.isRoleAvailable(RoleManager.ROLE_BROWSER)) {
                    if (manager.isRoleHeld(RoleManager.ROLE_BROWSER)) return true
                    startActivityForResult(
                        manager.createRequestRoleIntent(RoleManager.ROLE_BROWSER),
                        REQUEST_BROWSER_ROLE,
                    )
                    return true
                }
            } catch (_: Exception) {
            }
        }
        return try {
            startActivity(Intent(Settings.ACTION_MANAGE_DEFAULT_APPS_SETTINGS))
            true
        } catch (_: Exception) {
            false
        }
    }

    private fun openInBrowser(url: String): Boolean {
        return try {
            val view = Intent(Intent.ACTION_VIEW, Uri.parse(url))
                .addCategory(Intent.CATEGORY_BROWSABLE)
                .addFlags(Intent.FLAG_ACTIVITY_NEW_TASK)
            val browserCandidates = listOf(
                "com.android.chrome",
                "com.chrome.beta",
                "com.chrome.dev",
                "com.brave.browser",
                "org.mozilla.firefox",
                "org.mozilla.firefox_beta",
                "com.microsoft.emmx",
                "com.opera.browser",
                "com.opera.mini.native",
                "com.sec.android.app.sbrowser",
                "com.vivaldi.browser",
                "com.duckduckgo.mobile.android",
                "com.ecosia.android",
                "com.qwant.liberty",
                "com.android.browser",
                "com.mi.globalbrowser",
                "com.heytap.browser",
                "com.UCMobile.intl",
            )
            val target = browserCandidates.firstOrNull { candidate ->
                try {
                    packageManager.getPackageInfo(candidate, 0)
                    packageManager.resolveActivity(
                        Intent(view).setPackage(candidate),
                        0,
                    ) != null
                } catch (_: Exception) {
                    false
                }
            } ?: packageManager
                .queryIntentActivities(view, 0)
                .mapNotNull { it.activityInfo?.packageName }
                .firstOrNull { it != packageName }
            if (target == null) return false
            view.setPackage(target)
            startActivity(view)
            true
        } catch (_: Exception) {
            false
        }
    }

    override fun onActivityResult(requestCode: Int, resultCode: Int, data: Intent?) {
        super.onActivityResult(requestCode, resultCode, data)
        if (requestCode == REQUEST_BROWSER_ROLE) {
            channel?.invokeMethod(METHOD_ROLE_CHANGED, resultCode == Activity.RESULT_OK)
        }
    }

    companion object {
        private const val CHANNEL = "veylo/intake"
        private const val METHOD_INITIAL = "initialIntake"
        private const val METHOD_INTAKE = "intake"
        private const val METHOD_OPEN_BROWSER = "openInBrowser"
        private const val METHOD_IS_HANDLER = "isLinkHandler"
        private const val METHOD_REQUEST_ROLE = "requestHandlerRole"
        private const val METHOD_ROLE_CHANGED = "roleChanged"
        private const val REQUEST_BROWSER_ROLE = 4101

        private val BROWSERS = listOf(
            "com.android.chrome",
            "com.brave.browser",
            "org.mozilla.firefox",
            "com.sec.android.app.sbrowser",
            "com.opera.browser",
            "com.microsoft.emmx",
            "com.vivaldi.browser",
            "com.duckduckgo.mobile.android",
            "com.android.browser",
        )
    }
}
