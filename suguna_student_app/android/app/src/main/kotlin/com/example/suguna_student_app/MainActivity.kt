package com.example.suguna_student_app

import android.os.Bundle
import android.view.WindowManager
import io.flutter.embedding.android.FlutterActivity
import io.flutter.embedding.android.RenderMode

class MainActivity : FlutterActivity() {

    // Force TextureView instead of SurfaceView — renders in the normal view layer
    override fun getRenderMode(): RenderMode {
        return RenderMode.texture
    }

    override fun onPostResume() {
        super.onPostResume()
        // Clear FLAG_SECURE AFTER Flutter engine is fully loaded
        window.clearFlags(WindowManager.LayoutParams.FLAG_SECURE)
    }
}
