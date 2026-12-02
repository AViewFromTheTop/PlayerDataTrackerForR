plugins {
    id("net.frozenblock.triangle.common")
    checkstyle
}

checkstyle {
    configFile = rootProject.file("checkstyle.xml")
    toolVersion = "10.20.2"
}

val mod_id: String by project
val frozenlib_version: String by project

common {
    accessWidener()
}

neoForge {
    accessTransformers {} // Required for transitive AW to apply!
}

dependencies {
    // FrozenLib
    compileOnly("net.frozenblock:frozenlib-common:$frozenlib_version")?.let {
        accessTransformers(it)
        interfaceInjectionData(it)
    }
}

val githubActions: Boolean = System.getenv("GITHUB_ACTIONS") == "true"

configurations {
    create("commonJava") {
        isCanBeResolved = false
        isCanBeConsumed = true
    }
    create("commonResources") {
        isCanBeResolved = false
        isCanBeConsumed = true
    }
}

upload.maven {
    name.set("$mod_id-common")
}
