load("@rules_python//python:defs.bzl", "py_test")

# SPDX-License-Identifier: BSD-3-Clause
# Copyright (c) 2022-2025, The OpenROAD Authors
load("//test:regression.bzl", "doc_check_test", "regression_test")

package(features = ["layering_check"])

exports_files(
    ["FillGridTest.cpp"],
    visibility = ["//openroad/fin:__pkg__"],
)

COMPULSORY_TESTS = [
    "gcd_fill",
]

PASSFAIL_TESTS = [
    "continuous_density_check",
    "discrete_density_check",
    "density_fill_obstruction",
]

GCD_LP_TESTS = [
    "gcd_lp_min_fill",
    "gcd_lp_min_var",
]

GCD_DENSITY_TESTS = [
    "gcd_continuous_density_check",
    "gcd_discrete_density_check",
]

ALL_TESTS = COMPULSORY_TESTS + PASSFAIL_TESTS + GCD_LP_TESTS + GCD_DENSITY_TESTS

filegroup(
    name = "asap7_density_fill_examples",
    srcs = [
        "aes_cipher_top_asap7_density_fill.tcl",
        "helpers.tcl",
        "jpeg_encoder_asap7_density_fill.tcl",
        "tpu_asap7_density_fill.tcl",
        ":asap7_designs",
        ":asap7_resources",
    ],
)

filegroup(
    name = "asap7_lp_fill_examples",
    srcs = [
        "aes_cipher_top_asap7_lp_fill_min_fill.tcl",
        "aes_cipher_top_asap7_lp_fill_min_var.tcl",
        "helpers.tcl",
        "jpeg_encoder_asap7_lp_fill_min_fill.tcl",
        "jpeg_encoder_asap7_lp_fill_min_var.tcl",
        "tpu_asap7_lp_fill_min_fill.tcl",
        "tpu_asap7_lp_fill_min_var.tcl",
        ":asap7_designs",
        ":asap7_resources",
    ],
)

filegroup(
    name = "asap7_designs",
    srcs = [
        "aes_cipher_top_asap7_prefill.def",
        "jpeg_encoder_asap7_prefill.def",
        "tpu_asap7_prefill.def",
    ],
)

filegroup(
    name = "asap7_resources",
    srcs = [
        "asap7/asap7.vars",
        "asap7/asap7_tech_1x_201209.lef",
        "asap7/asap7sc7p5t_28_L_1x_220121a.lef",
        "asap7/asap7sc7p5t_28_R_1x_220121a.lef",
        "asap7/asap7sc7p5t_28_SL_1x_220121a.lef",
        "asap7_fill.json",
        "asap7_read_lefs.tcl",
    ],
)

filegroup(
    name = "regression_resources",
    # Dependencies could be specified more narrowly per test case,
    # but at least it is not a glob of everything and there are
    # per test glob patterns below.
    srcs = [
        "fill.json",
        "gcd_prefill.def",
        "helpers.tcl",
        "sky130hd/sky130_fd_sc_hd__ff_n40C_1v95.lib",
        "sky130hd/sky130_fd_sc_hd__ss_n40C_1v40.lib",
        "sky130hd/sky130_fd_sc_hd__tt_025C_1v80.lib",
        "sky130hd/sky130_fd_sc_hd_merged.lef",
        "sky130hd/sky130hd.pdn.tcl",
        "sky130hd/sky130hd.rc",
        "sky130hd/sky130hd.rcx_rules",
        "sky130hd/sky130hd.tlef",
        "sky130hd/sky130hd.tracks",
        "sky130hd/sky130hd.vars",
        "sky130hd/sky130hd_multi_patterned.tlef",
        "sky130hd/sky130hd_std_cell.lef",
        "sky130hd/sky130hd_std_cell_vt.lef",
        "sky130hd/sky130hd_tt.lib",
        "sky130hd/sky130hd_vt.tlef",
        "sky130hd/work_around_yosys/formal_pdk.v",
    ],
)

[
    filegroup(
        name = test_name + "_resources",
        srcs = [":regression_resources"] + (
            ["gcd_lp_min_fill.defok"] if test_name in GCD_DENSITY_TESTS else []
        ) + glob(
            [
                test_name + ".*",
            ],
        ),
    )
    for test_name in ALL_TESTS
]

[
    regression_test(
        name = test_name,
        check_log = test_name in COMPULSORY_TESTS,
        check_passfail = test_name not in COMPULSORY_TESTS,
        data = [":" + test_name + "_resources"],
        tags = ["manual"] if test_name in PASSFAIL_TESTS else [],
        visibility = ["//visibility:public"],
    )
    for test_name in ALL_TESTS
]

py_test(
    name = "fin_man_tcl_check",
    srcs = ["fin_man_tcl_check.py"],
    data = ["//openroad/fin:doc_files"],
    tags = [
        "doc_check",
        "py",
    ],
    deps = ["//docs/src/scripts:extract_utils"],
)

doc_check_test(
    name = "fin_readme_msgs_check",
    data = [
        "//openroad/fin:doc_files",
        "//openroad/fin:messages_txt",
    ],
    visibility = ["//visibility:public"],
)
