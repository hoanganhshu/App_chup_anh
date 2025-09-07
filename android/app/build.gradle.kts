plugins {
    id("com.android.application")
    id("kotlin-android")
    id("dev.flutter.flutter-gradle-plugin") // Flutter Gradle plugin
    id("com.google.gms.google-services")
    id("kotlin-kapt")// Firebase plugin

}

android {
    namespace = "com.example.app_chup_anh"
    compileSdk = 36
    ndkVersion = "25.1.8937393"
    // Cập nhật compileSdkVersion (Sử dụng giá trị số cụ thể)

    defaultConfig {
        applicationId = "com.example.app_chup_anh"
        minSdk = 24  // Sử dụng minSdkVersion cụ thể
        targetSdk = 36 // Sử dụng targetSdkVersion cụ thể
        versionCode = 2  // Chỉ định versionCode
        versionName = "1.1"  // Chỉ định versionName

        // Cấu hình BuildConfig
        buildConfigField("boolean", "MY_CUSTOM_FIELD", "true")
    }

    buildTypes {
        getByName("release") {
            isMinifyEnabled = false
            signingConfig = signingConfigs.getByName("debug")
            isMinifyEnabled = true

            // Bật tính năng loại bỏ tài nguyên không sử dụng
            isShrinkResources = true

            // Thêm các cấu hình ProGuard hoặc R8
    //        proguardFiles(getDefaultProguardFile('proguard-android-optimize.txt'), 'proguard-rules.pro')
        }
    }

    buildFeatures {
        buildConfig = true // Bật tính năng BuildConfig
    }

    compileOptions {
        sourceCompatibility = JavaVersion.VERSION_17
        targetCompatibility = JavaVersion.VERSION_17
    }

    kotlinOptions {
        jvmTarget = JavaVersion.VERSION_17.toString()
    }
}

flutter {
    source = "../.." // Đảm bảo đường dẫn tới thư mục Flutter project
}
dependencies {
    implementation(platform("com.google.firebase:firebase-bom:33.16.0"))
    implementation("com.google.firebase:firebase-auth") // Firebase Authentication
    implementation("com.google.firebase:firebase-firestore") // Firebase Firestore
    implementation("com.google.firebase:firebase-analytics") // Firebase Analytics
}


