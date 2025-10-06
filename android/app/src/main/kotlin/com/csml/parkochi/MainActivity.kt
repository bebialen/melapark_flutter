package com.csml.parkochi

import io.flutter.embedding.android.FlutterActivity
import android.os.Bundle       // Add this import for Bundle
import android.util.Log        // Add this import for Log

class MainActivity: FlutterActivity() {
    private val TAG = "MainActivity"
//
    override fun onCreate(savedInstanceState: Bundle?) {
        super.onCreate(savedInstanceState)
//
//
//        // Log the Google Maps API key
//        val googleMapsApiKey = getString(R.string.google_maps_key)
//        Log.d(TAG, "Google Maps API Key: $googleMapsApiKey")

    Log.d(TAG, "On create (MainActivity)")
    }
}
