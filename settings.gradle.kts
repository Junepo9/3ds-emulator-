pluginManagement {
    repositories {
        gradlePluginPortal()
        google()
        mavenCentral()
    }
}

@Suppress("UnstableApiUsage")
dependencyResolutionManagement {
    repositoriesMode.set(RepositoriesMode.FAIL_ON_PROJECT_REPOS)
    repositories {
        google()
        mavenCentral()
    }
}

rootProject.name = "Pocket3DS"
include(":app")
// Build Azahar's maintained Android app and native emulator target directly from the pinned source.
project(":app").projectDir = file("third_party/azahar/src/android/app")
