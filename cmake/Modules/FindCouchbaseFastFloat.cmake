#
#     Copyright 2026 Couchbase, Inc.
#
#   Licensed under the Apache License, Version 2.0 (the "License");
#   you may not use this file except in compliance with the License.
#   You may obtain a copy of the License at
#
#       http://www.apache.org/licenses/LICENSE-2.0
#
#   Unless required by applicable law or agreed to in writing, software
#   distributed under the License is distributed on an "AS IS" BASIS,
#   WITHOUT WARRANTIES OR CONDITIONS OF ANY KIND, either express or implied.
#   See the License for the specific language governing permissions and
#   limitations under the License.

# Locate the fast_float library. fast_float is header-only, and the
# cbdeps package doesn't include fast_float's CMake config, so this
# module defines the "Modern CMake" imported target FastFloat::fast_float
# (the name fast_float's own CMake config uses), which provides the
# include directory. Link with it to use fast_float:
#
#   target_link_libraries(mytarget PRIVATE FastFloat::fast_float)

if (fast_float IN_LIST CB_SKIP_DEPS)
    return()
endif()

# Prevent double-definition if two projects use this script
if (TARGET FastFloat::fast_float)
    return()
endif()

if (NOT DEFINED fast_float_ROOT AND EXISTS ${CMAKE_BINARY_DIR}/tlm/deps/fast_float.exploded)
    set(fast_float_ROOT ${CMAKE_BINARY_DIR}/tlm/deps/fast_float.exploded)
endif()

# Only use the cbdeps package, not some other version installed on the
# system
find_path(FAST_FLOAT_INCLUDE_DIR fast_float/fast_float.h
          PATHS ${fast_float_ROOT}/include
          NO_DEFAULT_PATH
          REQUIRED)
message(STATUS "Found fast_float headers in ${FAST_FLOAT_INCLUDE_DIR}")

add_library(FastFloat::fast_float INTERFACE IMPORTED)
target_include_directories(FastFloat::fast_float
                           INTERFACE ${FAST_FLOAT_INCLUDE_DIR})
