cmake_minimum_required(VERSION 3.10)
project(paint LANGUAGES CXX)

add_library(paint SHARED
    paint.cpp/paint.cpp
 "paint.cpp/export.h")

set_target_properties(paint PROPERTIES
    PREFIX ""
    OUTPUT_NAME "paint"
)