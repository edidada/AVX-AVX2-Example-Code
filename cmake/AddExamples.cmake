# Registers every src/*.c of a module directory as its own standalone executable,
# mirroring the per-file targets of the module Makefiles.
function(add_module_examples module)
    set(_module_dir "${CMAKE_CURRENT_SOURCE_DIR}")

    file(GLOB _sources CONFIGURE_DEPENDS "${_module_dir}/src/*.c")
    list(SORT _sources)
    if(NOT _sources)
        message(FATAL_ERROR "No C sources found in ${_module_dir}/src")
    endif()

    foreach(_source IN LISTS _sources)
        get_filename_component(_name "${_source}" NAME_WE)
        if(TARGET ${_name})
            message(FATAL_ERROR "Duplicate example target name '${_name}' in ${module}")
        endif()

        add_executable(${_name} "${_source}")

        if(EXISTS "${_module_dir}/include")
            target_include_directories(${_name} PRIVATE "${_module_dir}/include")
        endif()

        set_target_properties(${_name} PROPERTIES
            FOLDER "${module}")
    endforeach()
endfunction()
