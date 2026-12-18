if(NOT BUILD_CLIENT)
    return()
endif()

include(utils/add_git_dependency)
include(utils/set_output_dirs)
include(shared_sources)
include(shared_script)

include(renderer_common)
include(libraries/libtess2)

set(CLIENT_SOURCES
    ${SOURCE_DIR}/client/cl_cgame.cpp
    ${SOURCE_DIR}/client/cl_consolecmds.cpp
    ${SOURCE_DIR}/client/cl_crosshair.c
    ${SOURCE_DIR}/client/cl_input.cpp
    ${SOURCE_DIR}/client/cl_invrender.cpp
    ${SOURCE_DIR}/client/cl_keys.cpp
    ${SOURCE_DIR}/client/cl_lagometer.cpp
    ${SOURCE_DIR}/client/cl_main.cpp
    ${SOURCE_DIR}/client/cl_effects.cpp
    ${SOURCE_DIR}/client/cl_mouseturn.cpp
    ${SOURCE_DIR}/client/cl_net_chan.cpp
    ${SOURCE_DIR}/client/cl_parse.cpp
    ${SOURCE_DIR}/client/cl_scrn.cpp
    ${SOURCE_DIR}/client/cl_ui.cpp
    ${SOURCE_DIR}/client/cl_uiradar.cpp # Added in MoH Arena: back for the stock HUD (ui_legacy 1)
    ${SOURCE_DIR}/client/cl_uidmbox.cpp # Added in MoH Arena: back for the stock HUD (ui_legacy 1)
    ${SOURCE_DIR}/client/cl_uigmbox.cpp # Added in MoH Arena: back for the stock HUD (ui_legacy 1)
    ${SOURCE_DIR}/client/cl_uicomp.cpp
    ${SOURCE_DIR}/client/cl_uimenus.cpp
    ${SOURCE_DIR}/client/cl_uimain.cpp
    ${SOURCE_DIR}/client/cl_uiextras.cpp
    ${SOURCE_DIR}/client/cl_uistd.cpp
    ${SOURCE_DIR}/client/cl_uiview3d.cpp
    ${SOURCE_DIR}/client/snd_codec_mp3.c
    ${SOURCE_DIR}/client/snd_codec_ogg.c
    ${SOURCE_DIR}/client/snd_codec_opus.c
    ${SOURCE_DIR}/client/snd_codec_wav.c
    ${SOURCE_DIR}/client/snd_codec.c
    ${SOURCE_DIR}/client/snd_dma_new.cpp
    ${SOURCE_DIR}/client/snd_info.cpp
    ${SOURCE_DIR}/client/snd_mem_new.cpp
    ${SOURCE_DIR}/client/snd_miles_new.cpp
    ${SOURCE_DIR}/client/snd_host.cpp
    ${SOURCE_DIR}/client/snd_host_openal.cpp
    ${SOURCE_DIR}/client/qal.c
    ${SOURCE_DIR}/client/omaha/snd_adpcm_omaha.c
    ${SOURCE_DIR}/client/omaha/snd_category.c
    ${SOURCE_DIR}/client/omaha/snd_hrtf_omaha.cpp
    ${SOURCE_DIR}/client/omaha/snd_omaha.cpp
    ${SOURCE_DIR}/client/omaha/snd_omaha_overlay.cpp
    ${SOURCE_DIR}/client/omaha/snd_render_omaha.cpp
    ${SOURCE_DIR}/client/omaha/snd_render_select.cpp
    ${SOURCE_DIR}/client/omaha/snd_stream_async.cpp
    ${SOURCE_DIR}/client/snd_stream_memory.cpp
    ${SOURCE_DIR}/client/usignal.cpp
    ${SOURCE_DIR}/fgame/bg_voteoptions.cpp
    ${SOURCE_DIR}/sdl/sdl_input.c
    ${SOURCE_DIR}/sdl/sdl_mouse.c
    ${CLIENT_PLATFORM_SOURCES}
)

# Added in MoH Arena: the client side of the modern UI
set(MODERN_UI_CLIENT_SOURCES
    ${SOURCE_DIR}/client/cl_uirender.cpp
    ${SOURCE_DIR}/client/cl_uivars.cpp
    ${SOURCE_DIR}/client/cl_uiperf.cpp
    ${SOURCE_DIR}/client/cl_uimenu_dispatcher.cpp
    ${SOURCE_DIR}/client/cl_hud_registry.cpp
    ${SOURCE_DIR}/client/cl_hud_host.cpp
    ${SOURCE_DIR}/client/cl_objectives_host.cpp
    ${SOURCE_DIR}/client/cl_messages_host.cpp
    ${SOURCE_DIR}/client/cl_killfeed_classify.cpp
    ${SOURCE_DIR}/client/cl_killfeed.cpp
    ${SOURCE_DIR}/client/cl_modern_browser.cpp
    ${SOURCE_DIR}/client/cl_scoreboard_host.cpp
)

set(UIRENDER_SOURCES
    ${SOURCE_DIR}/uirender/uir_viewport.c
    ${SOURCE_DIR}/uirender/uir_fov.c
    ${SOURCE_DIR}/uirender/uir_path.c
    ${SOURCE_DIR}/uirender/uir_svg.c
    ${SOURCE_DIR}/uirender/uir_draw2d.c
    ${SOURCE_DIR}/uirender/uir_meshcache.c
    ${SOURCE_DIR}/uirender/uir_batch.c
    ${SOURCE_DIR}/uirender/uir_tess.c
    ${LIBTESS2_SOURCES}
    ${SOURCE_DIR}/uirender/uir_compositor.c
    ${SOURCE_DIR}/uirender/uir_debug.c
    ${SOURCE_DIR}/uirender/uir_menuworld.c
    ${SOURCE_DIR}/uirender/uir_menu_map_view.c
    ${SOURCE_DIR}/uirender/uir_map_env.c
    ${SOURCE_DIR}/uirender/uir_menu_weather.c
    ${SOURCE_DIR}/uirender/uir_backend.c
    ${SOURCE_DIR}/uirender/uir_pathcache.c
    ${SOURCE_DIR}/uirender/uir_font.cpp
    ${SOURCE_DIR}/uirender/uir_gradient.c
    ${SOURCE_DIR}/uirender/uir_image.c
    ${SOURCE_DIR}/uirender/uir_stencil.c
    ${SOURCE_DIR}/uirender/uir_layer.c
    ${SOURCE_DIR}/uirender/uir_modelpreview_math.c
    ${SOURCE_DIR}/uirender/uir_modelpreview.cpp
    ${SOURCE_DIR}/uirender/uir_weapon_bake_list.c
)

set(UIDESIGN_SOURCES
    ${SOURCE_DIR}/uidesign/uid_diag.cpp
    ${SOURCE_DIR}/uidesign/uid_value.cpp
    ${SOURCE_DIR}/uidesign/uid_expr.cpp
    ${SOURCE_DIR}/uidesign/uid_expr_bool.cpp
    ${SOURCE_DIR}/uidesign/uid_invoke.cpp
    ${SOURCE_DIR}/uidesign/uid_document.cpp
    ${SOURCE_DIR}/uidesign/uid_xml.cpp
    ${SOURCE_DIR}/uidesign/uid_template.cpp
    ${SOURCE_DIR}/uidesign/uid_vars.cpp
    ${SOURCE_DIR}/uidesign/uid_compile.cpp
    ${SOURCE_DIR}/uidesign/uid_shape.cpp
    ${SOURCE_DIR}/uidesign/uid_layout.cpp
    ${SOURCE_DIR}/uidesign/uid_widget.cpp
    ${SOURCE_DIR}/uidesign/uid_style.cpp
    ${SOURCE_DIR}/uidesign/uid_paint.cpp
    ${SOURCE_DIR}/uidesign/uid_input.cpp
    ${SOURCE_DIR}/uidesign/uid_action.cpp
    ${SOURCE_DIR}/uidesign/uid_invoke.cpp
    ${SOURCE_DIR}/uidesign/uid_binding.cpp
    ${SOURCE_DIR}/uidesign/uid_modal.cpp
    ${SOURCE_DIR}/uidesign/uid_collection.cpp
    ${SOURCE_DIR}/uidesign/uid_menu_map_view.cpp
    ${SOURCE_DIR}/uidesign/uid_scrollbar.cpp
    ${SOURCE_DIR}/uidesign/uid_runtime.cpp
    ${SOURCE_DIR}/uidesign/uid_profile.cpp
    ${SOURCE_DIR}/uidesign/uid_opt.cpp
    ${SOURCE_DIR}/thirdparty/tinyxml2/tinyxml2.cpp
)

# Gamespy
list(APPEND CLIENT_SOURCES
	${SOURCE_DIR}/gamespy/cl_gamespy.c
)

# Added in MoH Arena
#  The bridge files build to empty stubs unless MOHARENA_NATIVE_BRIDGE is set on Windows.
list(APPEND CLIENT_SOURCES
    ${SOURCE_DIR}/client/cl_moharena.cpp
    ${SOURCE_DIR}/client/cl_moharena_win32.cpp
)

# Added in MoH Arena
#  What the menus of the modern UI may change. Built on every system.
list(APPEND CLIENT_SOURCES
    ${SOURCE_DIR}/client/cl_moharena_uipolicy.cpp
)

file(GLOB_RECURSE UI_SOURCES "${SOURCE_DIR}/uilib/*.c" "${SOURCE_DIR}/uilib/*.cpp")

add_git_dependency(${SOURCE_DIR}/client/cl_console.c)

set(CLIENT_BINARY ${CLIENT_NAME})

list(APPEND CLIENT_DEFINITIONS APP_MODULE)

if(BUILD_STANDALONE)
    list(APPEND CLIENT_DEFINITIONS STANDALONE)
endif()

# Changed in MoH Arena: with USE_RENDERER_DLOPEN the renderer is loaded at run
#  time (renderer_<cl_renderer>); otherwise it is linked in, below.
if(USE_RENDERER_DLOPEN)
    list(APPEND CLIENT_DEFINITIONS USE_RENDERER_DLOPEN)
endif()

if(USE_VOIP)
    list(APPEND CLIENT_DEFINITIONS USE_VOIP)
endif()

if(USE_DISCORD)
    list(APPEND CLIENT_DEFINITIONS USE_DISCORD)
    list(APPEND CLIENT_LIBRARY_SOURCES ${SOURCE_DIR}/client/cl_discord.c)
endif()

# Added in MoH Arena: the modern UI is built only with MOHARENA_MODERN_UI.
#  Without it, cl_modern_ui_off.cpp stands in for its entry points and the
#  original UI is the only one (ui_legacy is held to 1).
if(MOHARENA_MODERN_UI)
    list(APPEND CLIENT_SOURCES
        ${MODERN_UI_CLIENT_SOURCES}
        ${UIRENDER_SOURCES}
        ${UIDESIGN_SOURCES}
    )
else()
    list(APPEND CLIENT_SOURCES ${SOURCE_DIR}/client/cl_modern_ui_off.cpp)
    list(APPEND CLIENT_DEFINITIONS MOHARENA_NO_MODERN_UI)
endif()
# the Competitive HUD's menus, faces, pictures, outlines and shader script
# (cg_hudstyle 1) compiled in: the files the filesystem reads when no file on
# disk or in a pak has the name (cl_uicomp.cpp, FS_SetBuiltinFiles); any .svg
# under ui/
file(GLOB BUILTIN_FILES CONFIGURE_DEPENDS
    ${CMAKE_SOURCE_DIR}/assets/main/ui/*.urc
    ${CMAKE_SOURCE_DIR}/assets/main/ui/competitive/*.png
    ${CMAKE_SOURCE_DIR}/assets/main/fonts/*
    ${CMAKE_SOURCE_DIR}/assets/main/scripts/*.shader)
file(GLOB_RECURSE BUILTIN_SVG CONFIGURE_DEPENDS ${CMAKE_SOURCE_DIR}/assets/main/ui/*.svg)
list(APPEND BUILTIN_FILES ${BUILTIN_SVG})
add_custom_command(
    OUTPUT ${CMAKE_BINARY_DIR}/builtin_files.c
    COMMAND ${CMAKE_COMMAND} -DROOT=${CMAKE_SOURCE_DIR}/assets/main -DOUT=${CMAKE_BINARY_DIR}/builtin_files.c
        "-DFILES=${BUILTIN_FILES}" -P ${CMAKE_SOURCE_DIR}/cmake/utils/embed_files.cmake
    DEPENDS ${BUILTIN_FILES} ${CMAKE_SOURCE_DIR}/cmake/utils/embed_files.cmake
    COMMENT "Compiling in the Competitive HUD's files"
    VERBATIM)
list(APPEND CLIENT_SOURCES ${CMAKE_BINARY_DIR}/builtin_files.c)

list(APPEND CLIENT_BINARY_SOURCES
    ${SERVER_SOURCES}
    ${CLIENT_SOURCES}
    ${UI_SOURCES}
    ${COMMON_SOURCES}
    ${SCRIPT_SYSTEM_SOURCES}
    ${SYSTEM_SOURCES}
    ${CLIENT_LIBRARY_SOURCES})

add_executable(${CLIENT_BINARY} ${CLIENT_EXECUTABLE_OPTIONS} ${CLIENT_BINARY_SOURCES})

target_include_directories(     ${CLIENT_BINARY} PRIVATE ${CLIENT_INCLUDE_DIRS})
target_include_directories(     ${CLIENT_BINARY} PRIVATE ${SOURCE_DIR}/client)
target_include_directories(     ${CLIENT_BINARY} PRIVATE ${SOURCE_DIR}/uidesign)
target_include_directories(     ${CLIENT_BINARY} PRIVATE ${SOURCE_DIR}/thirdparty/tinyxml2)
target_include_directories(     ${CLIENT_BINARY} PRIVATE ${LIBTESS2_INCLUDES})
target_compile_definitions(     ${CLIENT_BINARY} PRIVATE ${CLIENT_DEFINITIONS})
target_compile_options(         ${CLIENT_BINARY} PRIVATE ${CLIENT_COMPILE_OPTIONS})
target_link_libraries(          ${CLIENT_BINARY} PRIVATE ${COMMON_LIBRARIES} ${CLIENT_LIBRARIES})
target_link_options(            ${CLIENT_BINARY} PRIVATE ${CLIENT_LINK_OPTIONS})

set_output_dirs(${CLIENT_BINARY})

# Added in MoH Arena: the Vulkan renderer linked into the client
if(NOT USE_RENDERER_DLOPEN)
    target_sources(             ${CLIENT_BINARY} PRIVATE ${RENDERER_VULKAN_BINARY_SOURCES})
    target_include_directories( ${CLIENT_BINARY} PRIVATE ${RENDERER_INCLUDE_DIRS})
    target_compile_definitions( ${CLIENT_BINARY} PRIVATE ${RENDERER_DEFINITIONS} USE_VULKAN)
    target_compile_options(     ${CLIENT_BINARY} PRIVATE ${RENDERER_COMPILE_OPTIONS})
    target_link_libraries(      ${CLIENT_BINARY} PRIVATE ${RENDERER_LIBRARIES} Vulkan::Headers)
endif()

# Ship the headphone HRTF set next to the client binary (fs_basepath / main).
# OMAHA-SOUND-LICENSES.txt is the binary-form notice required by libmysofa,
# the Speex resampler, kdtree, and PFFFT. The SADIE Apache text goes with the data.
add_custom_command(TARGET ${CLIENT_BINARY} POST_BUILD
    COMMAND ${CMAKE_COMMAND} -E copy_directory
        ${CMAKE_SOURCE_DIR}/assets/main/sound
        $<TARGET_FILE_DIR:${CLIENT_BINARY}>/main/sound
    COMMAND ${CMAKE_COMMAND} -E copy
        ${CMAKE_SOURCE_DIR}/code/thirdparty/OMAHA-SOUND-LICENSES.txt
        $<TARGET_FILE_DIR:${CLIENT_BINARY}>/OMAHA-SOUND-LICENSES.txt
    COMMENT "Copy sound assets and license notices"
)

install(DIRECTORY ${CMAKE_SOURCE_DIR}/assets/main/sound
    DESTINATION ${INSTALL_BINDIR_FULL}/main)
install(FILES ${CMAKE_SOURCE_DIR}/code/thirdparty/OMAHA-SOUND-LICENSES.txt
    DESTINATION ${INSTALL_BINDIR_FULL})

# Added in MoH Arena
if(MOHARENA)
    target_compile_definitions(${CLIENT_BINARY} PRIVATE MOHARENA_NATIVE_BRIDGE)
    # the draw API is in the Vulkan renderer, which the client then links in
    if(BUILD_RENDERER_VULKAN AND NOT USE_RENDERER_DLOPEN)
        target_compile_definitions(${CLIENT_BINARY} PRIVATE MOHARENA_RENDER_API)
    endif()
    if(WIN32)
        target_link_libraries(${CLIENT_BINARY} PRIVATE bcrypt)
    endif()
endif()

foreach(LIBRARY IN LISTS CLIENT_DEPLOY_LIBRARIES)
    add_custom_command(TARGET ${CLIENT_BINARY} POST_BUILD
        COMMAND ${CMAKE_COMMAND} -E copy
            ${LIBRARY}
            $<TARGET_FILE_DIR:${CLIENT_BINARY}>)

    install(FILES ${LIBRARY} DESTINATION
        # install() requires a relative path hence:
        $<PATH:RELATIVE_PATH,$<TARGET_FILE_DIR:${CLIENT_BINARY}>,${CMAKE_BINARY_DIR}/$<CONFIG>>)
endforeach()

set_target_properties(${CLIENT_BINARY} PROPERTIES DEBUG_POSTFIX ${CMAKE_DEBUG_POSTFIX})

INSTALL(TARGETS ${CLIENT_BINARY} DESTINATION ${INSTALL_BINDIR_FULL})

if (MSVC)
	target_link_options(${CLIENT_BINARY} PRIVATE "/MANIFEST:NO")
	INSTALL(FILES $<TARGET_PDB_FILE:${CLIENT_BINARY}> DESTINATION ${INSTALL_BINDIR_FULL} OPTIONAL)
endif()
