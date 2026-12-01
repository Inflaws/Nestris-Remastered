
cmake_minimum_required(VERSION 3.5)
project(nestris_x86)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_CXX_EXTENSIONS OFF)

if(MSVC)
    set(CMAKE_CXX_FLAGS "${CMAKE_CXX_FLAGS} /std:c++17")
endif()

set(CMAKE_EXPORT_COMPILE_COMMANDS TRUE)

include_directories(olcPixelGameEngine)
include_directories(olcPGEX_Gamepad)
include_directories(include)

find_package(yaml-cpp CONFIG REQUIRED)

if(WIN32)
    cmake_policy(SET CMP0015 NEW)
    include_directories(SDL-win32/include)
    link_directories(SDL-win32/lib)
    set(TETRIS_LIBS SDL SDL_mixer yaml-cpp::yaml-cpp)
else()
    find_package(PNG REQUIRED)
    find_package(SDL_mixer REQUIRED)
    find_package(SDL REQUIRED)
    find_package(OpenGL REQUIRED)

    include_directories(${SDL_INCLUDE_DIR} ${SDL_MIXER_INCLUDE_DIRS})

    set(TETRIS_LIBS
        ${SDL_MIXER_LIBRARIES}
        ${SDL_LIBRARY}
        yaml-cpp
    )

    if(APPLE)
        message("Building for MacOS...")
        list(INSERT CMAKE_FRAMEWORK_PATH 0 /System/Library/Frameworks)
        find_package(GLUT REQUIRED)

        set(OLC_LIBS
            GLUT::GLUT
            PNG::PNG
            ${OPENGL_LIBRARIES}
        )
    else()
        message("Building for Linux...")
        set(OLC_LIBS
            X11
            pthread
            PNG::PNG
            stdc++fs
            ${OPENGL_LIBRARIES}
        )
    endif()
endif()

set(DATA_ENCODING_SOURCES
    src/data_encoders/data_encoder_factory.cpp
    src/data_encoders/data_to_string_encoder.cpp
    src/data_encoders/olc_sprite_encoder.cpp
    src/data_encoders/sdl_mix_chunk_encoder.cpp
)

add_library(olc src/olc/olcPixelGameEngine.cpp)
target_link_libraries(olc ${OLC_LIBS})

add_library(assets_lib
    src/assets_cpp/images.cpp
    src/assets_cpp/sounds.cpp
)

add_executable(nestris_x86
    ${DATA_ENCODING_SOURCES}
    src/assets.cpp
    src/drawing_utils.cpp
    src/drawers/olc_drawer.cpp
    src/frame_processors/game_processor.cpp
    src/frame_processors/level_screen_processor.cpp
    src/frame_processors/option_screen_processor.cpp
    src/frame_processors/keyboard_config_processor.cpp
    src/game_logic.cpp
    src/game_renderer.cpp
    src/input_devices/olc_keyboard.cpp
    src/input_devices/sdl_gamepad.cpp
    src/main.cpp
    src/sound.cpp
    src/statistics.cpp
    src/nestris_x86.cpp
    src/tetromino_rng.cpp
)
if(WIN32)
    target_link_options(nestris_x86 PRIVATE
        /SUBSYSTEM:WINDOWS
        /ENTRY:mainCRTStartup
    )
endif()
target_link_libraries(nestris_x86
    olc
    assets_lib
    ${TETRIS_LIBS}
)

add_executable(asset_cpp_gen
    src/tools/asset_cpp_gen.cpp
    ${DATA_ENCODING_SOURCES}
)
target_link_libraries(asset_cpp_gen olc ${TETRIS_LIBS})

if(NOT WIN32)
    add_executable(sdl_gamepad src/tools/sdl_gamepad.cpp)
    target_link_libraries(sdl_gamepad ${TETRIS_LIBS})
endif()

if(NOT APPLE)
    add_executable(testbed src/tools/button_tester.cpp)
    target_link_libraries(testbed olc ${OLC_LIBS})
endif()
