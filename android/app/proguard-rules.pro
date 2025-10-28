# Prevent ML Kit text recognition classes from being removed by R8
-keep class com.google.mlkit.** { *; }
-dontwarn com.google.mlkit.**

# Keep Firebase ML model classes
-keep class com.google.firebase.** { *; }
-dontwarn com.google.firebase.**

# Keep Kotlin metadata (just to be safe)
-keep class kotlin.Metadata { *; }

# Keep classes for image processing
-keep class com.google.android.gms.** { *; }
-dontwarn com.google.android.gms.**
