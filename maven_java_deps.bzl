load("@bazel_tools//tools/build_defs/repo:jvm.bzl", "jvm_maven_import_external")

def __setup_bzlmodrio_phoenix6_java_dependencies(mctx):
    jvm_maven_import_external(
        name = "com_ctre_phoenix6_wpiapi_java",
        artifact = "com.ctre.phoenix6:wpiapi-java:27.0.0-beta-1",
        artifact_sha256 = "d8349023f80bf0ddb05cc14b0916e5365e95579c57291f2e11bcd724c958c652",
        server_urls = ["https://maven.ctr-electronics.com/release"],
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

setup_bzlmodrio_phoenix6_java_dependencies = module_extension(
    __setup_bzlmodrio_phoenix6_java_dependencies,
)
