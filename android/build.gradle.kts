
plugins {
    // ...

    // Add the dependency for the Google services Gradle plugin
    // Use the same version that is already provided by the Flutter toolchain to avoid classpath conflicts.
    id("com.google.gms.google-services") version "4.3.15" apply false

}

allprojects {
    repositories {
        google()
        mavenCentral()
    }
}

// NOTE: Removed custom `buildDirectory` redirection (caused Kotlin DSL type errors).
// If you need to redirect build outputs, we can add a safer implementation later.

tasks.register<Delete>("clean") {
    delete(rootProject.layout.buildDirectory)
}
