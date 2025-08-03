package com.flipmatch.hafizai.hafizai

import io.flutter.embedding.android.FlutterActivity
import android.os.Bundle
import android.view.WindowManager

class MainActivity : FlutterActivity() {
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
        
        // Flutter'ın kendi splash screen'ini devre dışı bırak
        window.setFlags(
            WindowManager.LayoutParams.FLAG_FULLSCREEN,
            WindowManager.LayoutParams.FLAG_FULLSCREEN
        )
        
        // Arka planı şeffaf yap
        window.setBackgroundDrawableResource(android.R.color.transparent)
    }
}
