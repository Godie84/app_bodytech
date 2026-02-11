// Top-level build file where you can add configuration options common to all sub-projects/modules.
buildscript {
    val kotlinVersion = "1.9.25"

    repositories {
        google()
        mavenCentral()
    }

    dependencies {
        // IMPORTANTE: No uses Gradle 8.11.1 para el plugin de Android, usa una versión compatible
        classpath("com.android.tools.build:gradle:8.2.0")  // Cambiado de 8.11.1 a 8.2.0
        classpath("org.jetbrains.kotlin:kotlin-gradle-plugin:$kotlinVersion")
        classpath("com.google.gms:google-services:4.4.2")
    }
}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// NO necesitas extra.apply aquí, Flutter maneja esto automáticamente