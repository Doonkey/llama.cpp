
if(NOT "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-subbuild/spirv-headers-populate-prefix/src/spirv-headers-populate-stamp/spirv-headers-populate-gitinfo.txt" IS_NEWER_THAN "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-subbuild/spirv-headers-populate-prefix/src/spirv-headers-populate-stamp/spirv-headers-populate-gitclone-lastrun.txt")
  message(STATUS "Avoiding repeated git clone, stamp file is up to date: 'E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-subbuild/spirv-headers-populate-prefix/src/spirv-headers-populate-stamp/spirv-headers-populate-gitclone-lastrun.txt'")
  return()
endif()

execute_process(
  COMMAND ${CMAKE_COMMAND} -E rm -rf "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-src"
  RESULT_VARIABLE error_code
  )
if(error_code)
  message(FATAL_ERROR "Failed to remove directory: 'E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-src'")
endif()

# try the clone 3 times in case there is an odd git clone issue
set(error_code 1)
set(number_of_tries 0)
while(error_code AND number_of_tries LESS 3)
  execute_process(
    COMMAND "D:/Git/cmd/git.exe"  clone --no-checkout --config "advice.detachedHead=false" "https://github.com/KhronosGroup/SPIRV-Headers.git" "spirv-headers-src"
    WORKING_DIRECTORY "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps"
    RESULT_VARIABLE error_code
    )
  math(EXPR number_of_tries "${number_of_tries} + 1")
endwhile()
if(number_of_tries GREATER 1)
  message(STATUS "Had to git clone more than once:
          ${number_of_tries} times.")
endif()
if(error_code)
  message(FATAL_ERROR "Failed to clone repository: 'https://github.com/KhronosGroup/SPIRV-Headers.git'")
endif()

execute_process(
  COMMAND "D:/Git/cmd/git.exe"  checkout vulkan-sdk-1.3.290.0 --
  WORKING_DIRECTORY "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-src"
  RESULT_VARIABLE error_code
  )
if(error_code)
  message(FATAL_ERROR "Failed to checkout tag: 'vulkan-sdk-1.3.290.0'")
endif()

set(init_submodules TRUE)
if(init_submodules)
  execute_process(
    COMMAND "D:/Git/cmd/git.exe"  submodule update --recursive --init 
    WORKING_DIRECTORY "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-src"
    RESULT_VARIABLE error_code
    )
endif()
if(error_code)
  message(FATAL_ERROR "Failed to update submodules in: 'E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-src'")
endif()

# Complete success, update the script-last-run stamp file:
#
execute_process(
  COMMAND ${CMAKE_COMMAND} -E copy
    "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-subbuild/spirv-headers-populate-prefix/src/spirv-headers-populate-stamp/spirv-headers-populate-gitinfo.txt"
    "E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-subbuild/spirv-headers-populate-prefix/src/spirv-headers-populate-stamp/spirv-headers-populate-gitclone-lastrun.txt"
  RESULT_VARIABLE error_code
  )
if(error_code)
  message(FATAL_ERROR "Failed to copy script-last-run stamp file: 'E:/AndroidProject/BetaProject/llama.cpp/examples/llama.android/Release/2o4ff5g4/arm64-v8a/_deps/spirv-headers-subbuild/spirv-headers-populate-prefix/src/spirv-headers-populate-stamp/spirv-headers-populate-gitclone-lastrun.txt'")
endif()

