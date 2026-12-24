load("@bazel_tools//tools/build_defs/repo:http.bzl", "http_archive")
load("@bazel_tools//tools/build_defs/repo:utils.bzl", "maybe")

cc_library_headers = """cc_library(
    name = "headers",
    hdrs = glob(["**"]),
    includes = ["."],
    visibility = ["//visibility:public"],
)

filegroup(
    name = "header_files",
    srcs = glob(["**"]),
    visibility = ["//visibility:public"],
)
"""

cc_library_sources = """filegroup(
     name = "sources",
     srcs = glob(["**"]),
     visibility = ["//visibility:public"],
 )
 """

def __setup_bzlmodrio_phoenix6_cpp_dependencies(mctx):
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpigeonimu_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simPigeonIMU/27.0.0-beta-1/simPigeonIMU-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpigeonimu_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simPigeonIMU/27.0.0-beta-1/simPigeonIMU-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "6f8cf648aca8343f532893db99433ced871a31d3581eebf1c061d5e1718fc6ca",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simPigeonIMU:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpigeonimu_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simPigeonIMU/27.0.0-beta-1/simPigeonIMU-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "0d3a35055c7398c46884bd3ef428124a6c945ad76e593f49287bd04ac1340bc1",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simPigeonIMU:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpigeonimu_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simPigeonIMU/27.0.0-beta-1/simPigeonIMU-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "14d52aa3af5c9e3f8674ca0c9672d2097c8d17aaa9dcfb5d6ae889219d978bb3",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simPigeonIMU:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpigeonimu_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simPigeonIMU/27.0.0-beta-1/simPigeonIMU-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "d2427cbd16076d839f1d96c5f0c45ca722e5d815ceeeaf459df7a0c144503e1a",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simPigeonIMU:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpigeonimu_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simPigeonIMU/27.0.0-beta-1/simPigeonIMU-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "a9f5c1eef65062fa6916319d07ad1de1a8b917ae17b63556771b2db6771c296d",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simPigeonIMU:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimPigeonIMU.dylib osx/universal/shared/libCTRE_SimPigeonIMU.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocancoder_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANcoder/27.0.0-beta-1/simProCANcoder-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocancoder_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANcoder/27.0.0-beta-1/simProCANcoder-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "2e5b700bba75985e30cfa0126f8ce97916d665a7991673b23ad35d6ca1a73a41",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANcoder:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocancoder_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANcoder/27.0.0-beta-1/simProCANcoder-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "605ed5b76956df87adeaccd103d464d88cdbabc25c7287bae891d2381375ca23",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANcoder:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocancoder_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANcoder/27.0.0-beta-1/simProCANcoder-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "7ec0358f3e4d835c144797ee654ecb4a8a5a2776efe508934393f57d127dd1d4",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANcoder:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocancoder_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANcoder/27.0.0-beta-1/simProCANcoder-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "6d74efc61c5f60cf50fd42a93398d12af50270db43c2ab13ed02d2199d1b0e29",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANcoder:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocancoder_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANcoder/27.0.0-beta-1/simProCANcoder-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "c5958d4c147107d949d9498367e9b5ebf875c06f5bf3689b63ccc60922f2760e",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANcoder:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProCANcoder.dylib osx/universal/shared/libCTRE_SimProCANcoder.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandi_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdi/27.0.0-beta-1/simProCANdi-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandi_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdi/27.0.0-beta-1/simProCANdi-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "df43a14cb023641d34d185d22fca084b3a7b100cb838d37ce51e4f95038fec11",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdi:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandi_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdi/27.0.0-beta-1/simProCANdi-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "1095a417f531f6631b4129d61736c5f9f8572d68e1bbbfb03eb9efb6f40bae52",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdi:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandi_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdi/27.0.0-beta-1/simProCANdi-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "490b3f5878f10d842df234f8dc9f9977f1d65cd99b46c4ccd01adaab4f1bf359",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdi:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandi_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdi/27.0.0-beta-1/simProCANdi-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "85703c4752c1483d4245053227426bd301599b29ad9639e2c7d5f27b0e38c509",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdi:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandi_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdi/27.0.0-beta-1/simProCANdi-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "7a1166be5198136997b47b021ca7e12931556b8e5985f5e82029177cc6c888c6",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdi:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProCANdi.dylib osx/universal/shared/libCTRE_SimProCANdi.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandle_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdle/27.0.0-beta-1/simProCANdle-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandle_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdle/27.0.0-beta-1/simProCANdle-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "b889a3d208c140e3872cef8e746f02ff36f47f295cadea005abf7c4d9262f965",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdle:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandle_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdle/27.0.0-beta-1/simProCANdle-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "db316edd88f8e91f8fe4a17fb2049109a0fe62dc219b8888cdae8969a0568365",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdle:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandle_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdle/27.0.0-beta-1/simProCANdle-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "0d5289a8d9f17fc89168cfcfbd7738074a54f0aa1bf82bdf610d9304dabdb9eb",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdle:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandle_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdle/27.0.0-beta-1/simProCANdle-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "930e3b6c46be385dc368c2a9a76c2a6273ba5e5d8f336d1d083e20361c8824a7",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdle:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocandle_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANdle/27.0.0-beta-1/simProCANdle-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "0a54739d09c7d4e7b172cb95cf3d7fe1b57c350b22ba7398144d81c9c0783575",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANdle:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProCANdle.dylib osx/universal/shared/libCTRE_SimProCANdle.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocanrange_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANrange/27.0.0-beta-1/simProCANrange-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocanrange_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANrange/27.0.0-beta-1/simProCANrange-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "75b44101a9daa1705ecb2276d7e71b88f4e3ec1105370193e30e03afaa4f1943",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANrange:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocanrange_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANrange/27.0.0-beta-1/simProCANrange-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "4179dd4b6d175c4f44668e035c5976660c64246650d9b55175e43ea545bfa2bf",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANrange:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocanrange_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANrange/27.0.0-beta-1/simProCANrange-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "7b2c4ab31569574edab673bab891df2ff93dcd779ded73f64503cbae567e5ca6",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANrange:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocanrange_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANrange/27.0.0-beta-1/simProCANrange-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "076ce0ec8bc9069b7ebaa3041badcfd37055fbe63cd29769a1fe6042d6d3c03c",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANrange:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprocanrange_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProCANrange/27.0.0-beta-1/simProCANrange-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "7abbe1a9ff13efcc5f800f24ab96254efb5c312da955d25ff00828ea3b3475a2",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProCANrange:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProCANrange.dylib osx/universal/shared/libCTRE_SimProCANrange.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon2_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon2/27.0.0-beta-1/simProPigeon2-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon2_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon2/27.0.0-beta-1/simProPigeon2-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "36da295753282e4c4d31e1eb4d79566be26cc8035cd24236ddc7e8c97b3c413f",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon2_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon2/27.0.0-beta-1/simProPigeon2-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "ad28c468763d316e4a0f015c585e7c57ced890b553443b178acd6c097da74eba",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon2_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon2/27.0.0-beta-1/simProPigeon2-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "67bea4e71f774380fdc7cb009596dd79043d397d883dd3e7915bef06dedffbe5",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon2_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon2/27.0.0-beta-1/simProPigeon2-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "58c09e5008fe77c4fa472c29a4254eb95bfff8969793c03bb5989bfbce6f032f",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon2:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon2_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon2/27.0.0-beta-1/simProPigeon2-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "2ffed195ea5cce9752f85f8b65cfb2b52221c018a0b21d11836f9268af8f54fe",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon2:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProPigeon2.dylib osx/universal/shared/libCTRE_SimProPigeon2.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon3_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon3/27.0.0-beta-1/simProPigeon3-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon3_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon3/27.0.0-beta-1/simProPigeon3-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "4ec6fa98cc89e7231cf76955defee9849534e9df19e6afbc6679225f8d205ff6",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon3:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon3_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon3/27.0.0-beta-1/simProPigeon3-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "f9dce932a502d7d308c42433815205ff76abe07a8c847c68d4ced5c0f823f8e4",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon3:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon3_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon3/27.0.0-beta-1/simProPigeon3-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "ce1323b9495a5717f15b252c0987f4b2d68a66cd6876939ca9595846dafbf3b2",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon3:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon3_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon3/27.0.0-beta-1/simProPigeon3-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "98502698ac0787a565bf4611782ec5906828c530df1319cba061d576a3727d32",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon3:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simpropigeon3_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProPigeon3/27.0.0-beta-1/simProPigeon3-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "af79040ac0e779135734e15c096117d1b9b41e6fc0645905e3dd3ad9c922879d",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProPigeon3:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProPigeon3.dylib osx/universal/shared/libCTRE_SimProPigeon3.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfx_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFX/27.0.0-beta-1/simProTalonFX-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfx_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFX/27.0.0-beta-1/simProTalonFX-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "42873104a2854768bb89770e770e8b17e5f0bc30b8a9931e2beadaa3cd6c20fc",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfx_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFX/27.0.0-beta-1/simProTalonFX-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "8fb6317c782307ce4bf5b30128236d51a15efb5b5f8c8683c1298b5884d6aaf5",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfx_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFX/27.0.0-beta-1/simProTalonFX-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "5a7dee7e98e1ce94382d5d44592b012ef957152929adc610ed049cdf74f9e7ea",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfx_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFX/27.0.0-beta-1/simProTalonFX-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "859b7f8aeacde835a841e753a10de65e5d3403bf9d5e22ffc730e8ada3d01f49",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfx_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFX/27.0.0-beta-1/simProTalonFX-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "d1d7d1e948580e81f31b38a0218ee38caf5d61be158de1c2d22613b8198dba36",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFX:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProTalonFX.dylib osx/universal/shared/libCTRE_SimProTalonFX.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfxs_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFXS/27.0.0-beta-1/simProTalonFXS-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfxs_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFXS/27.0.0-beta-1/simProTalonFXS-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "62ffcb268935437e2237660b69b6e6cab1b8809a84a1e1e3859a337a741e762e",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFXS:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfxs_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFXS/27.0.0-beta-1/simProTalonFXS-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "f9b2c93144499bb4eeedb2cc94004b14741aeba675fcae005182d838b6718691",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFXS:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfxs_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFXS/27.0.0-beta-1/simProTalonFXS-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "254c2abd58f7626cb55b7db6ace0fd653cab44426e71e71c886a344624d77a93",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFXS:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfxs_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFXS/27.0.0-beta-1/simProTalonFXS-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "6ed01ae0b0402b96c6b9dc70e64c66fc4622a7a0869433c6f1eb85e3342b1bd6",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFXS:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simprotalonfxs_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simProTalonFXS/27.0.0-beta-1/simProTalonFXS-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "ec0a4e3e7d9183c6c4ebdf8ef6e7b1d944ab862eb567626719ca13ee48867ed9",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simProTalonFXS:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimProTalonFXS.dylib osx/universal/shared/libCTRE_SimProTalonFXS.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simtalonsrx_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simTalonSRX/27.0.0-beta-1/simTalonSRX-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simtalonsrx_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simTalonSRX/27.0.0-beta-1/simTalonSRX-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "47760a55a620a7c8062c009b7886622f1d0918e463b8850c8c48bf44ba98c581",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simTalonSRX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simtalonsrx_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simTalonSRX/27.0.0-beta-1/simTalonSRX-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "a7ebe5c42a510e8656ec8796f63844d8cc4a854d71325271f3580064f3863053",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simTalonSRX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simtalonsrx_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simTalonSRX/27.0.0-beta-1/simTalonSRX-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "0389221e384f517c83c735c39107f81858073522cd676b0af6ce5204d151065c",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simTalonSRX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simtalonsrx_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simTalonSRX/27.0.0-beta-1/simTalonSRX-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "48ecdd9330bab0579b498e56f9cfae7b33ce5454db46f047d5be657c2454b191",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simTalonSRX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simtalonsrx_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simTalonSRX/27.0.0-beta-1/simTalonSRX-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "320b85c49ec14ebfa99428969cb4fca3da86860d12c7dae7ca649010915977af",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simTalonSRX:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimTalonSRX.dylib osx/universal/shared/libCTRE_SimTalonSRX.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simvictorspx_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simVictorSPX/27.0.0-beta-1/simVictorSPX-27.0.0-beta-1-headers.zip",
        sha256 = "a8ba0083d9444f1c16501f5eff1449a0510224119f88c7c6a9ef26b40583854a",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simvictorspx_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simVictorSPX/27.0.0-beta-1/simVictorSPX-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "94d36ac39e596d6e67203abe677d073f5aae1b08bc678c1680c96c04ed8aad54",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simVictorSPX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simvictorspx_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simVictorSPX/27.0.0-beta-1/simVictorSPX-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "d0c9915fbc31fa46fa5cc53cc02c1cfb3954c757e226a55956720be0aa58af63",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simVictorSPX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simvictorspx_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simVictorSPX/27.0.0-beta-1/simVictorSPX-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "51689b0a63a192d3da75d62df7dea16a11e9b36e400add1e631ce1ff188ec51c",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simVictorSPX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simvictorspx_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simVictorSPX/27.0.0-beta-1/simVictorSPX-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "551fab895dea13cfdff13c0d84353e461ed289937366609f482ccf55acd91bb2",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simVictorSPX:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_simvictorspx_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/simVictorSPX/27.0.0-beta-1/simVictorSPX-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "810b138c687018c39986381f74f1d12bf24b1581d17b2411b4852429c45c2522",
        build_file = "@bzlmodrio-phoenix6//private/cpp/simVictorSPX:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_SimVictorSPX.dylib osx/universal/shared/libCTRE_SimVictorSPX.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_tools_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/tools/27.0.0-beta-1/tools-27.0.0-beta-1-headers.zip",
        sha256 = "c597c0dac034b41b80f94461cfdf85627bf002fa6616ec82f7c016117d13a2a1",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_tools_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/tools/27.0.0-beta-1/tools-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "e717611d65b29c4ae787e88f218ec3e71a15e8dd1b03fd96c4346b8a9c887a6f",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_tools_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/tools/27.0.0-beta-1/tools-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "e7da3d49c00d9e59a3ce2493ee9f7b47d5e040ce0fac323eb837e067b1c95a77",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_tools_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/tools/27.0.0-beta-1/tools-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "8f1d097b25d6363a7ee6715b09a0d9a09ba3178085b59262f36ad47578f50de0",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_tools_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/tools/27.0.0-beta-1/tools-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "005d99ecdba260a21a1ff51697bb3c3e67da2b63ff89fc98bb4ab9ec3df8a314",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_tools_linuxsystemcore",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/tools/27.0.0-beta-1/tools-27.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "b8c192a10c003d924094860581ae2af962abbd42a6ba737f760253106b878233",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_tools-sim_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/tools-sim/27.0.0-beta-1/tools-sim-27.0.0-beta-1-headers.zip",
        sha256 = "c597c0dac034b41b80f94461cfdf85627bf002fa6616ec82f7c016117d13a2a1",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_tools-sim_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/tools-sim/27.0.0-beta-1/tools-sim-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "fdcd72692b82d63c81dd1da87391be310a1570f6f52b0c83559f25fa25e2a32d",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_tools-sim_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/tools-sim/27.0.0-beta-1/tools-sim-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "450cc8ad688ab4b5d2946c771dc57c878d1c139bd596633c1e3c1e5d64c293f9",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_tools-sim_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/tools-sim/27.0.0-beta-1/tools-sim-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "bf144d17b558c34ce5460607d3a859b4087c97b96399d6f881e3cabd0386cb08",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_tools-sim_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/tools-sim/27.0.0-beta-1/tools-sim-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "bfeb90efd4be8d46d1c7031fe679927fc9a835219fda0d6493c9e1bfc9c415a3",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_tools-sim_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/tools-sim/27.0.0-beta-1/tools-sim-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "560a99ccbd7c82d2fed9e5cf4fd15fba30765997f3eb362e47661bff0047be4b",
        build_file = "@bzlmodrio-phoenix6//private/cpp/tools-sim:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_PhoenixTools_Sim.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimPigeonIMU.dylib @rpath/libCTRE_SimPigeonIMU.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimProCANcoder.dylib @rpath/libCTRE_SimProCANcoder.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimProCANdi.dylib @rpath/libCTRE_SimProCANdi.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimProCANdle.dylib @rpath/libCTRE_SimProCANdle.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimProPigeon2.dylib @rpath/libCTRE_SimProPigeon2.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimProPigeon3.dylib @rpath/libCTRE_SimProPigeon3.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimProTalonFX.dylib @rpath/libCTRE_SimProTalonFX.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimTalonSRX.dylib @rpath/libCTRE_SimTalonSRX.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
            "install_name_tool -change libCTRE_SimVictorSPX.dylib @rpath/libCTRE_SimVictorSPX.dylib osx/universal/shared/libCTRE_PhoenixTools_Sim.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_wpiapi-cpp_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/wpiapi-cpp/27.0.0-beta-1/wpiapi-cpp-27.0.0-beta-1-headers.zip",
        sha256 = "301eccbaf54b858677521e10b667db3b9bae54d43b81704fc90e431dd051b540",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_wpiapi-cpp_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/wpiapi-cpp/27.0.0-beta-1/wpiapi-cpp-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "d4a68b53ea0b93d9a90984098708474e2de9d42eec2a46675c529d496c9da043",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_wpiapi-cpp_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/wpiapi-cpp/27.0.0-beta-1/wpiapi-cpp-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "3ac5a35e6b5921af2645aacf0ef877193491108a521e0b707e8e63036fd180d6",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_wpiapi-cpp_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/wpiapi-cpp/27.0.0-beta-1/wpiapi-cpp-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "50eefb3f8b73537684f7d4933c65bd8415f1d66d8a1ad3044a6aba041c25018b",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_wpiapi-cpp_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/wpiapi-cpp/27.0.0-beta-1/wpiapi-cpp-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "118b074955cd98a003dad34f09f10a93c62aadf4fe928bc934449a10e006786a",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_wpiapi-cpp_linuxsystemcore",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/wpiapi-cpp/27.0.0-beta-1/wpiapi-cpp-27.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "deb7e9ad1aaffd0cc42c19d0a9f72e338786c5c38c0ed21185d0a7a22f7a5295",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_wpiapi-cpp-sim_headers",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/wpiapi-cpp-sim/27.0.0-beta-1/wpiapi-cpp-sim-27.0.0-beta-1-headers.zip",
        sha256 = "301eccbaf54b858677521e10b667db3b9bae54d43b81704fc90e431dd051b540",
        build_file_content = cc_library_headers,
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_wpiapi-cpp-sim_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/wpiapi-cpp-sim/27.0.0-beta-1/wpiapi-cpp-sim-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "13bc500d4356b7b8b58779758991299c8d3db4077ad0f389517eda52fc71e85a",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_wpiapi-cpp-sim_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/wpiapi-cpp-sim/27.0.0-beta-1/wpiapi-cpp-sim-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "80a289715dee7452c996b3e5c188cb42bad2f5e4008c01cea7f2dc8eae478c79",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_wpiapi-cpp-sim_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/wpiapi-cpp-sim/27.0.0-beta-1/wpiapi-cpp-sim-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "82bb0fbd7f02ad4a94ad340f5020a7eb282fc67e3d3f1825d5ec78fd0200fe5d",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_wpiapi-cpp-sim_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/wpiapi-cpp-sim/27.0.0-beta-1/wpiapi-cpp-sim-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "40daed9bbbb35886f23b1b8979b5bdaf145195e8ec7bb48ce67649d97ec437f6",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_wpiapi-cpp-sim_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/wpiapi-cpp-sim/27.0.0-beta-1/wpiapi-cpp-sim-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "fb8e5e373b0f1c340f757f33740e0b477fe07672ef60dd1307255bb11328e979",
        build_file = "@bzlmodrio-phoenix6//private/cpp/wpiapi-cpp-sim:shared.BUILD.bazel",
        patch_cmds = [
            "install_name_tool -id @rpath/libCTRE_Phoenix6_WPISim.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_PhoenixTools_Sim.dylib @rpath/libCTRE_PhoenixTools_Sim.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimPigeonIMU.dylib @rpath/libCTRE_SimPigeonIMU.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimProCANcoder.dylib @rpath/libCTRE_SimProCANcoder.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimProCANdi.dylib @rpath/libCTRE_SimProCANdi.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimProCANdle.dylib @rpath/libCTRE_SimProCANdle.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimProPigeon2.dylib @rpath/libCTRE_SimProPigeon2.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimProPigeon3.dylib @rpath/libCTRE_SimProPigeon3.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimProTalonFX.dylib @rpath/libCTRE_SimProTalonFX.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimTalonSRX.dylib @rpath/libCTRE_SimTalonSRX.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libCTRE_SimVictorSPX.dylib @rpath/libCTRE_SimVictorSPX.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libdatalog.dylib @rpath/libdatalog.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libdrivers.dylib @rpath/libdrivers.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libfields.dylib @rpath/libfields.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libntcore.dylib @rpath/libntcore.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libtelemetry.dylib @rpath/libtelemetry.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libtunables.dylib @rpath/libtunables.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libwpiHal.dylib @rpath/libwpiHal.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libwpilibc.dylib @rpath/libwpilibc.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libwpimath.dylib @rpath/libwpimath.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libwpinet.dylib @rpath/libwpinet.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
            "install_name_tool -change libwpiutil.dylib @rpath/libwpiutil.dylib osx/universal/shared/libCTRE_Phoenix6_WPISim.dylib",
        ],
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_api-cpp_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/api-cpp/27.0.0-beta-1/api-cpp-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "dc4e0c3aef711447fe2212f0056e39386360437002dfd12a2ca66a9565a052b2",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_api-cpp_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/api-cpp/27.0.0-beta-1/api-cpp-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "a32bc189363f3614aa87d065806de3bb35f06f678fc15f27001588724d4045ef",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_api-cpp_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/api-cpp/27.0.0-beta-1/api-cpp-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "a6c67879c8110a2d22d1fc679373574ed9fa6304031581dde44c620319a92403",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_api-cpp_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/api-cpp/27.0.0-beta-1/api-cpp-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "7943441428c55d8cef6f6e7ec6abf41d796532ac39b4477187cce3aebc0bfefa",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_api-cpp_linuxsystemcore",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/api-cpp/27.0.0-beta-1/api-cpp-27.0.0-beta-1-linuxsystemcore.zip",
        sha256 = "0004ea8a38b8925cbdd1628037155168681ef1c4e64faeb9d705c4168458b850",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_api-cpp-sim_windowsx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/api-cpp-sim/27.0.0-beta-1/api-cpp-sim-27.0.0-beta-1-windowsx86-64.zip",
        sha256 = "43f178465517ce26975337668659e77a2fafc55944351c0ca162be1e89956a72",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_api-cpp-sim_windowsarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/api-cpp-sim/27.0.0-beta-1/api-cpp-sim-27.0.0-beta-1-windowsarm64.zip",
        sha256 = "0c04056271916ea6072474d534cdf510b517ee6b0dfeb81600223834f54a63be",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_api-cpp-sim_linuxx86-64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/api-cpp-sim/27.0.0-beta-1/api-cpp-sim-27.0.0-beta-1-linuxx86-64.zip",
        sha256 = "d7581c07e15b95e28b0ff80d7daf209c4d5067f4d3325f1ea4df5997ae13ea36",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_api-cpp-sim_linuxarm64",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/api-cpp-sim/27.0.0-beta-1/api-cpp-sim-27.0.0-beta-1-linuxarm64.zip",
        sha256 = "49b9d9c6242dcb8d3fe96c5098e167a69b43a8f1596801f0f5ecb5963a9446b3",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp-sim:shared.BUILD.bazel",
    )
    maybe(
        http_archive,
        "bazelrio_com_ctre_phoenix6_sim_api-cpp-sim_osxuniversal",
        url = "https://maven.ctr-electronics.com/release/com/ctre/phoenix6/sim/api-cpp-sim/27.0.0-beta-1/api-cpp-sim-27.0.0-beta-1-osxuniversal.zip",
        sha256 = "97e720585739e4a645eaa39b2030f77e0bfef3f61135403b0b7a7a9d59d2cea4",
        build_file = "@bzlmodrio-phoenix6//private/cpp/api-cpp-sim:shared.BUILD.bazel",
    )

    return mctx.extension_metadata(
        reproducible = True,
    )

deps = module_extension(
    __setup_bzlmodrio_phoenix6_cpp_dependencies,
)
