import java.util.Properties

plugins {
    id("com.android.application")
    id("kotlin-android")
    // The Flutter Gradle Plugin must be applied after the Android and Kotlin Gradle plugins.
    id("dev.flutter.flutter-gradle-plugin")
}

val localSigning = Properties().apply {
    val signingFile = rootProject.file("key.properties")
    if (signingFile.isFile) signingFile.inputStream().use(::load)
}
val signingEnvironment = mapOf(
    "storeFile" to providers.environmentVariable("ANDROID_KEYSTORE_PATH").orNull,
    "storePassword" to providers.environmentVariable("ANDROID_KEYSTORE_PASSWORD").orNull,
    "keyPassword" to providers.environmentVariable("ANDROID_KEY_PASSWORD").orNull,
    "keyAlias" to providers.environmentVariable("ANDROID_KEY_ALIAS").orNull,
)
val useSigningEnvironment = signingEnvironment.values.any { it != null }
val releaseSigning = signingEnvironment.mapValues { (name, value) ->
    (if (useSigningEnvironment) value else localSigning.getProperty(name))
        ?.takeIf { it.isNotBlank() }
}
val releaseStore = releaseSigning["storeFile"]?.let { rootProject.file(it) }
val missingSigning = releaseSigning.filterValues { it == null }.keys
val releaseSigningProblem = when {
    missingSigning.isNotEmpty() -> "Missing signing fields: ${missingSigning.joinToString()}."
    releaseStore?.isFile != true -> "The configured release keystore file does not exist."
    releaseSigning["keyAlias"].equals("androiddebugkey", ignoreCase = true) ->
        "The Android debug key alias cannot be used for release."
    else -> null
}

android {
    namespace = "com.fruitlens.fruitlens"
    compileSdk = flutter.compileSdkVersion
    ndkVersion = flutter.ndkVersion

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }

    defaultConfig {
        // TODO: Specify your own unique Application ID (https://developer.android.com/studio/build/application-id.html).
        applicationId = "com.fruitlens.fruitlens"
        // You can update the following values to match your application needs.
        // For more information, see: https://flutter.dev/to/review-gradle-config.
        minSdk = 26 // NFR-04: Android 8.0+
        targetSdk = flutter.targetSdkVersion
        versionCode = flutter.versionCode
        versionName = flutter.versionName
    }

    androidResources {
        // Only TFLite models need uncompressed mmap access. Excluding "bin"
        // lets Flutter's debug kernel_blob.bin (~81 MB) be compressed.
        noCompress += listOf("tflite", "lite")
    }

    signingConfigs {
        if (releaseSigningProblem == null) {
            create("release") {
                storeFile = releaseStore
                storePassword = releaseSigning["storePassword"]
                keyAlias = releaseSigning["keyAlias"]
                keyPassword = releaseSigning["keyPassword"]
            }
        }
    }

    buildTypes {
        release {
            signingConfig = signingConfigs.findByName("release")
            isMinifyEnabled = true
            isShrinkResources = true
            proguardFiles(
                getDefaultProguardFile("proguard-android-optimize.txt"),
                "proguard-rules.pro",
            )
        }
    }
}

val verifyReleaseSigning = tasks.register("verifyReleaseSigning") {
    doLast {
        if (releaseSigningProblem != null) {
            throw GradleException(
                "Android release signing is required. $releaseSigningProblem " +
                    "Set android/key.properties or the ANDROID_* signing environment variables."
            )
        }
    }
}
tasks.configureEach {
    if (name in setOf("assembleRelease", "bundleRelease", "packageRelease", "signReleaseBundle", "validateSigningRelease")) {
        dependsOn(verifyReleaseSigning)
    }
}

flutter {
    source = "../.."
}

if (file("google-services.json").exists()) {
    apply(plugin = "com.google.gms.google-services")
}

