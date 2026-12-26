# NetCDF Configuration Summary
#
# General
#

####### Expanded from @PACKAGE_INIT@ by configure_package_config_file() #######
####### Any changes to this file will be overwritten by the next CMake run ####
####### The input file was netCDFConfig.cmake.in                            ########

get_filename_component(PACKAGE_PREFIX_DIR "${CMAKE_CURRENT_LIST_DIR}/../../../" ABSOLUTE)

macro(set_and_check _var _file)
  set(${_var} "${_file}")
  if(NOT EXISTS "${_file}")
    message(FATAL_ERROR "File or directory ${_file} referenced by variable ${_var} does not exist !")
  endif()
endmacro()

macro(check_required_components _NAME)
  foreach(comp ${${_NAME}_FIND_COMPONENTS})
    if(NOT ${_NAME}_${comp}_FOUND)
      if(${_NAME}_FIND_REQUIRED_${comp})
        set(${_NAME}_FOUND FALSE)
      endif()
    endif()
  endforeach()
endmacro()

####################################################################################

set(NetCDFVersion "4.10.1")
set_and_check(netCDF_INSTALL_PREFIX "/Users/adi/Documents/ClimateChangeOS/envs")
set_and_check(netCDF_INCLUDE_DIR "/Users/adi/Documents/ClimateChangeOS/envs/include")
set_and_check(netCDF_LIB_DIR "/Users/adi/Documents/ClimateChangeOS/envs/lib")
set(netCDF_LIBRARIES netCDF::netcdf)

# include target information
include("${CMAKE_CURRENT_LIST_DIR}/netCDFTargets.cmake")



# Compiling Options
#
set(netCDF_C_COMPILER "arm64-apple-darwin20.0.0-clang")
set(netCDF_C_COMPILER_FLAGS "-ftree-vectorize -fPIC -fstack-protector-strong -O2 -pipe -isystem /Users/adi/Documents/ClimateChangeOS/envs/include -fdebug-prefix-map=/Users/ec2-user/croot/libnetcdf_1794902046563/work=/usr/local/src/conda/libnetcdf-4.10.1 -fdebug-prefix-map=/Users/adi/Documents/ClimateChangeOS/envs=/usr/local/src/conda-prefix -D_LARGEFILE64_SOURCE -D_FILE_OFFSET_BITS=64 -ftree-vectorize -fPIC -fstack-protector-strong -O2 -pipe -isystem /Users/adi/Documents/ClimateChangeOS/envs/include -fdebug-prefix-map=/Users/ec2-user/croot/libnetcdf_1794902046563/work=/usr/local/src/conda/libnetcdf-4.10.1 -fdebug-prefix-map=/Users/adi/Documents/ClimateChangeOS/envs=/usr/local/src/conda-prefix")
set(netCDF_C_CPP_FLAGS " ")
set(netCDF_LDFLAGS "-Wl,-headerpad_max_install_names  -Wl,-rpath,/Users/adi/Documents/ClimateChangeOS/envs/lib -L/Users/adi/Documents/ClimateChangeOS/envs/lib ")
set(netCDF_AM_CFLAGS "")
set(netCDF_AM_CPPFLAGS "")
set(netCDF_AM_LDFLAGS "")
set(netCDF_SHARED yes)
set(netCDF_STATIC no)

# Features:
#
set(netCDF_HAS_NC2 yes)
set(netCDF_HAS_NC4 yes)
set(netCDF_HAS_HDF4 yes)
set(netCDF_HAS_HDF5 yes)
set(netCDF_HAS_PNETCDF no)
set(netCDF_HAS_PARALLEL no)
set(netCDF_HAS_DAP yes)
set(netCDF_HAS_DAP2 yes)
set(netCDF_HAS_DAP4 yes)
set(netCDF_HAS_DISKLESS yes)
set(netCDF_HAS_MMAP yes)
if (netCDF_HAS_HDF4 OR netCDF_HAS_HDF5)
  include(CMakeFindDependencyMacro)
  find_dependency(HDF5)
endif ()

if (no)
  include(CMakeFindDependencyMacro)
  find_dependency(MPI  EXACT)
endif()
