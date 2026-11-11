plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "com.mpkitao.flutter_todo"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        // 実体は productFlavors 側で上書きする。フレーバーなしビルドは想定しない。
        applicationId = "com.mpkitao.fluttertodo"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            // リリース署名は未設定。デバッグ鍵で flutter run --release できる状態にしておく。
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    // 4 環境を別アプリとして並べて入れる。表示名は各フレーバーの strings.xml。
    flavorDimensions += "env"
    productFlavors {
        create("local") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo.local"
        }
        create("develop") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo.dev"
        }
        create("staging") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo.stg"
        }
        create("production") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo"
        }
    }
}

kotlin {
    compilerOptions {
        jvmTarget = org.jetbrains.kotlin.gradle.dsl.JvmTarget.JVM_17
    }
}

flutter {
    source = "../.."
}
