cmake_minimum_required (VERSION 3.18)
project (dvrk_superbuild)

set (DVRK_GIT_BRANCH "cisst2" CACHE STRING "Branch or tag for cisst and SAW repositories")

include (FetchContent)

# Keep binaries and libraries together across subprojects (especially for Windows DLLs)
set (CMAKE_RUNTIME_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/bin")
set (CMAKE_LIBRARY_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")
set (CMAKE_ARCHIVE_OUTPUT_DIRECTORY "${CMAKE_BINARY_DIR}/lib")
# Legacy output variable read by saw* CMakeLists when generating saw*Config.cmake
set (LIBRARY_OUTPUT_PATH "${CMAKE_BINARY_DIR}/lib")

FetchContent_Declare (cisst
  GIT_REPOSITORY https://github.com/jhu-cisst/cisst.git
  GIT_TAG "${DVRK_GIT_BRANCH}"
  GIT_SHALLOW TRUE)
FetchContent_MakeAvailable (cisst)
set (cisst_DIR "${cisst_BINARY_DIR}" CACHE PATH "" FORCE)

FetchContent_Declare (sawTextToSpeech
  GIT_REPOSITORY https://github.com/jhu-saw/sawTextToSpeech.git
  GIT_TAG "${DVRK_GIT_BRANCH}"
  GIT_SHALLOW TRUE)
FetchContent_MakeAvailable (sawTextToSpeech)
set (sawTextToSpeech_DIR "${sawtexttospeech_BINARY_DIR}/components" CACHE PATH "" FORCE)

FetchContent_Declare (sawRobotIO1394
  GIT_REPOSITORY https://github.com/jhu-saw/sawRobotIO1394.git
  GIT_TAG "${DVRK_GIT_BRANCH}"
  GIT_SHALLOW TRUE
  SOURCE_SUBDIR core)
FetchContent_MakeAvailable (sawRobotIO1394)
set (sawRobotIO1394_DIR "${sawrobotio1394_BINARY_DIR}/components" CACHE PATH "" FORCE)

FetchContent_Declare (sawControllers
  GIT_REPOSITORY https://github.com/jhu-saw/sawControllers.git
  GIT_TAG "${DVRK_GIT_BRANCH}"
  GIT_SHALLOW TRUE
  SOURCE_SUBDIR core)
FetchContent_MakeAvailable (sawControllers)
set (sawControllers_DIR "${sawcontrollers_BINARY_DIR}/components" CACHE PATH "" FORCE)

FetchContent_Declare (sawIntuitiveResearchKit
  GIT_REPOSITORY https://github.com/jhu-dvrk/sawIntuitiveResearchKit.git
  GIT_TAG "${DVRK_GIT_BRANCH}"
  GIT_SHALLOW TRUE
  SOURCE_SUBDIR core)
FetchContent_MakeAvailable (sawIntuitiveResearchKit)
