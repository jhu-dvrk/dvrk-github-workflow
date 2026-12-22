# initial CMake cache values for travis.ci builds

# Compile for shared libraries
set (CISST_BUILD_SHARED_LIBS ON CACHE BOOL "")

# Force compilation for optional libraries
set (CISST_cisstRobot ON CACHE BOOL "")

# XML parsing (still defaults ON in cisst2 when LibXml2 is found)
set (CISST_cisstCommonXML OFF CACHE BOOL "")

# Qt
set (CISST_QT_VERSION "6" CACHE STRING "")
set (CISST_HAS_QT6 ON CACHE BOOL "")

# cisstInteractive
# Required by sawIntuitiveResearchKit's system component for its embedded
# Python interpreter (IRE).
set (CISST_cisstInteractive ON CACHE BOOL "")

# SAW options for the dVRK
set (Amp1394_HAS_RAW1394 OFF CACHE BOOL "")
set (Amp1394_BUILD_PYTHON ON CACHE BOOL "")
set (sawIntuitiveResearchKit_HAS_SUJ_Si OFF CACHE BOOL "")
set (sawIntuitiveResearchKit_HAS_HID_HEAD_SENSOR OFF CACHE BOOL "")
