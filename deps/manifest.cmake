#
# Keep the list sorted alphabetically, and the platforms alphabetically.
# The syntax is:
#
# DECLARE_DEP (name VERSION version-revision PLATFORMS platform1 platform2)
#
# This manifest contains entries for SUPPORTED platforms. These are
# platforms on which Couchbase builds and delivers Server binaries
# to customers.
#
# The list of supported platforms may change between releases, but
# you may use the cmake macro CB_GET_SUPPORTED_PLATFORM to
# check if this is a supported platform.
#
# IMPORTANT: If you add a new package here or update an existing package
# version, you must also update couchbase-server-black-duck-manifest.yaml
# in this same directory!
#
DECLARE_DEP (AWSSDK V2 VERSION 1.11.800 BUILD 2 PLATFORMS linux macosx)
DECLARE_DEP (benchmark VERSION v1.9.4-cb1 PLATFORMS linux macosx windows)
DECLARE_DEP (boost VERSION 1.86.0-cb3 PLATFORMS linux macosx windows)

IF (NOT CMAKE_SYSTEM_PROCESSOR STREQUAL "s390x")
  # breakpad does not support s390x
  DECLARE_DEP (breakpad V2 VERSION 2022.07.12 BUILD 1 PLATFORMS linux windows)
ENDIF ()

DECLARE_DEP (cbpy V2 VERSION 3.14.10 BUILD 2 PLATFORMS linux macosx windows DESTINATION "${CMAKE_INSTALL_PREFIX}/lib/python/interp")
DECLARE_DEP (curl V2 VERSION 8.21.0 BUILD 3 PLATFORMS linux macosx windows)
DECLARE_DEP (erlang V2 VERSION 28.5.0.9 BUILD 1 PLATFORMS linux macosx windows)
# CUDA GPU support is only available on Linux
IF(ENABLE_CUDA_GPU AND NOT WIN32 AND NOT APPLE)
  SET(FAISS_BUILD "30_avx2-gpu")
ELSE()
  SET(FAISS_BUILD "30_avx2")
ENDIF()
DECLARE_DEP (faiss V2 VERSION 1.13.2 BUILD ${FAISS_BUILD} PLATFORMS linux macosx windows)
DECLARE_DEP (fast_float V2 VERSION 7.0.0 BUILD 1 PLATFORMS linux macosx windows)
DECLARE_DEP (flatbuffers VERSION v25.12.19-2026-02-06-03fffb2-cb8 PLATFORMS linux macosx windows)
DECLARE_DEP (fmt VERSION 12.2.0-cb1 PLATFORMS linux macosx windows)
DECLARE_DEP (gflags V2 VERSION 2.2.2 BUILD 1 PLATFORMS linux macosx windows)
DECLARE_DEP (folly VERSION v2026.08.31.00-couchbase-cb2_avx2 PLATFORMS linux macosx windows)
DECLARE_DEP (glog VERSION v0.4.0-cb3 PLATFORMS linux macosx windows)
DECLARE_DEP (googletest VERSION 1.17.0-cb1 PLATFORMS linux macosx windows)
DECLARE_DEP (grpc V2 VERSION 1.78.1 BUILD 2 PLATFORMS linux macosx windows)
DECLARE_DEP (fuzztest VERSION v2025-02-14-cb2 PLATFORMS linux macosx)

#
# IMPORTANT: If you add a new package here or update an existing package
# version, you must also update couchbase-server-black-duck-manifest.yaml
# in this same directory!
#
DECLARE_DEP (jemalloc V2 VERSION 5.3.1 BUILD 15 PLATFORMS linux macosx windows)
DECLARE_DEP (jemalloc_noprefix V2 VERSION 5.2.1 BUILD 12 PLATFORMS linux windows)
DECLARE_DEP (jemalloc_noprefix V2 VERSION 5.3.0 BUILD 11 PLATFORMS macosx)
DECLARE_DEP (json VERSION 3.11.3-cb2 PLATFORMS linux macosx windows)
DECLARE_DEP (libevent VERSION 2.1.13-cb6 PLATFORMS linux macosx windows)
DECLARE_DEP (libsodium V2 VERSION 1.0.21 BUILD 1 PLATFORMS linux macosx windows)
DECLARE_DEP (liburing V2 VERSION 0.6 BUILD 3 PLATFORMS linux)
DECLARE_DEP (libuv V2 VERSION 1.20.3 BUILD 17 PLATFORMS windows)
DECLARE_DEP (libuv V2 VERSION 1.20.3 BUILD 23 PLATFORMS linux macosx)
DECLARE_DEP (lz4 V2 VERSION 1.10.0 BUILD 2 PLATFORMS linux macosx windows)
DECLARE_DEP (maven VERSION 3.5.2-cb6 PLATFORMS all)
DECLARE_DEP (pcre VERSION 8.44-cb4 PLATFORMS linux macosx windows)
DECLARE_DEP (openssl V2 VERSION 3.5.10 BUILD 2 PLATFORMS linux macosx windows)
DECLARE_DEP (numactl VERSION 2.0.11-cb4 PLATFORMS linux)
DECLARE_DEP (prometheus V2 VERSION 3.11.3 BUILD 6 GO_DEP PLATFORMS linux macosx windows)
DECLARE_DEP (prometheus-cpp VERSION v1.2.1-couchbase-cb1 PLATFORMS linux macosx windows)
DECLARE_DEP (protoc-gen-go V2 VERSION 1.36.11 BUILD 1 PLATFORMS linux macosx windows)
DECLARE_DEP (simdutf V2 VERSION 7.0.0 BUILD 2_generic PLATFORMS linux macosx windows)
DECLARE_DEP (snappy VERSION 1.1.10-cb2_avx2 PLATFORMS linux macosx windows)
DECLARE_DEP (spdlog VERSION v1.17.0-cb1 PLATFORMS linux macosx windows)
DECLARE_DEP (v8 V2 VERSION 13.4.115 BUILD 3 PLATFORMS linux macosx windows)
DECLARE_DEP (zlib V2 VERSION 1.2.13 BUILD 2 PLATFORMS linux macosx windows)
DECLARE_DEP (zstd-cpp V2 VERSION 1.5.7 BUILD 2 PLATFORMS linux macosx windows)

#
# IMPORTANT: If you add a new package here or update an existing package
# version, you must also update couchbase-server-black-duck-manifest.yaml
# in this same directory!
#
