import java.util.Properties

plugins {
    id("com.android.application")
    // START: FlutterFire Configuration
    id("com.google.gms.google-services")
    // END: FlutterFire Configuration
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin")
}

val localProps = Properties().also { props ->
    rootProject.file("local.properties")
        .takeIf { it.exists() }
        ?.inputStream()
        ?.use { props.load(it) }
}

val androidMapsSdkKey =
    localProps.getProperty("ANDROID_MAPS_SDK_KEY")
        ?: localProps.getProperty("MAPS_SDK_KEY")
        ?: error(
            "ANDROID_MAPS_SDK_KEY or MAPS_SDK_KEY must be set in android/local.properties",
        )

// Release signing — reads from android/key.properties (not committed to git).
// Copy key.properties.example → key.properties and fill in your keystore details.
val keyProps = Properties().also { props ->
    rootProject.file("key.properties")
        .takeIf { it.exists() }
        ?.inputStream()
        ?.use { props.load(it) }
}

android {
    namespace = "com.pixelmind.capitalofuniverse"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
        isCoreLibraryDesugaringEnabled = true
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    signingConfigs {
        create("release") {
            keyAlias = keyProps.getProperty("keyAlias") ?: ""
            keyPassword = keyProps.getProperty("keyPassword") ?: ""
            storeFile = keyProps.getProperty("storeFile")?.let { file(it) }
            storePassword = keyProps.getProperty("storePassword") ?: ""
        }
    }

    defaultConfig {
        applicationId = "com.pixelmind.capitalofuniverse"
        ndk {
            abiFilters.addAll(listOf("armeabi-v7a", "arm64-v8a", "x86_64"))
        }
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
        manifestPlaceholders["MAPS_SDK_KEY"] = androidMapsSdkKey
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("release")
        }
    }
}

flutter {
    source = "../.."
}

dependencies {
    coreLibraryDesugaring("com.android.tools:desugar_jdk_libs:2.1.4")
}
