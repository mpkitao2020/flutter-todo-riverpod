import java.util.Properties
import java.io.FileInputStream

plugins {
    id("com.android.application")
    // Flutter Gradle Plugin は Android と Kotlin の後に適用する。
    id("dev.flutter.flutter-gradle-plugin")
    id("com.google.gms.google-services")
    id("com.google.firebase.crashlytics")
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

    val keyProperties = Properties()
    val keyPropertiesFile = rootProject.file("key.properties")
    val hasReleaseKeystore = keyPropertiesFile.exists()
    if (hasReleaseKeystore) {
        keyProperties.load(FileInputStream(keyPropertiesFile))
    }

    signingConfigs {
        if (hasReleaseKeystore) {
            create("release") {
                keyAlias = keyProperties.getProperty("keyAlias")
                keyPassword = keyProperties.getProperty("keyPassword")
                storeFile = file(keyProperties.getProperty("storeFile"))
                storePassword = keyProperties.getProperty("storePassword")
            }
        }
    }

    buildTypes {
        release {
            // key.properties が無い間はデバッグ鍵で flutter run --release できる。
            signingConfig = if (hasReleaseKeystore) {
                signingConfigs.getByName("release")
            } else {
                signingConfigs.getByName("debug")
            }
        }
    }

    // 4 環境を別アプリとして並べて入れる。表示名は各フレーバーの strings.xml。
    flavorDimensions += "env"
    productFlavors {
        create("local") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo.local"
            manifestPlaceholders["authLinkHost"] = "fluttertodo-mpk-dev.firebaseapp.com"
        }
        create("develop") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo.dev"
            manifestPlaceholders["authLinkHost"] = "fluttertodo-mpk-dev.firebaseapp.com"
        }
        create("staging") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo.stg"
            manifestPlaceholders["authLinkHost"] = "fluttertodo-mpk-dev.firebaseapp.com"
        }
        create("production") {
            dimension = "env"
            applicationId = "com.mpkitao.fluttertodo"
            manifestPlaceholders["authLinkHost"] = "fluttertodo-mpk-prod.firebaseapp.com"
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
