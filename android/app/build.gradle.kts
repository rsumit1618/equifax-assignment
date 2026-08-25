plugins {
    id("com.android.application")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

android {
    namespace = "equifax.sumit.equifax_assignment"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    defaultConfig {
        applicationId = "equifax.sumit"
        minSdk = flutter.minSdkVersion
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.getByName("debug")
        }
    }

    applicationVariants.all {
        val variant = this
        val vName = variant.versionName ?: "1.0.0"
        val customName = "equifax_v${vName}_${variant.buildType.name}.apk"

        variant.outputs.all {
            val output = this as com.android.build.gradle.internal.api.ApkVariantOutputImpl
            output.outputFileName = customName
        }

        variant.assembleProvider.get().doLast {
            val apkDir = file("${project.layout.buildDirectory.get()}/outputs/flutter-apk")
            val defaultApk = file("$apkDir/app-${variant.buildType.name}.apk")
            val targetApk = file("$apkDir/$customName")
            if (defaultApk.exists()) {
                defaultApk.copyTo(targetApk, overwrite = true)
            }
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
