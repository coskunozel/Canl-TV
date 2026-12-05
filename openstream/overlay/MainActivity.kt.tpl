package {PKG}

import android.content.pm.PackageManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.engine.FlutterEngine
import io.flutter.plugin.common.MethodChannel

class MainActivity : FlutterActivity() {
    override fun configureFlutterEngine(flutterEngine: FlutterEngine) {
        super.configureFlutterEngine(flutterEngine)
        MethodChannel(flutterEngine.dartExecutor.binaryMessenger, "org.openstream/security")
            .setMethodCallHandler { call, result ->
                if (call.method == "installedPackages") {
                    val pkgs = call.argument<List<String>>("packages") ?: emptyList()
                    val found = pkgs.filter {
                        try {
                            packageManager.getPackageInfo(it, 0)
                            true
                        } catch (e: PackageManager.NameNotFoundException) {
                            false
                        }
                    }
                    result.success(found)
                } else {
                    result.notImplemented()
                }
            }
    }
}
