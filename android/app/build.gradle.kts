plugins {
    id("com.android.application")
    id("kotlin-android")
    // El plugin de Flutter debe ir después de Android
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")    
}

android {
    namespace = "com.bodytech.pokemon"
    
    // SDK 36 requiere Gradle 8.11.1 y AGP 8.7.2+
    compileSdk = 36 
    
    ndkVersion = flutter.ndkVersion ?: "27.0.12077973"

    compileOptions {
        // Importante: AGP 8.x requiere al menos Java 17
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        applicationId = "com.bodytech.pokemon"
        minSdk = flutter.minSdkVersion
        targetSdk = 36
        multiDexEnabled = true
    }



        buildTypes {
            getByName("release") {
                isMinifyEnabled = false
                isShrinkResources = false
                signingConfig = signingConfigs.getByName("debug")
        }
    }

}

flutter {
    source = "../.."
}

dependencies {
    implementation("androidx.multidex:multidex:2.0.1")
}
