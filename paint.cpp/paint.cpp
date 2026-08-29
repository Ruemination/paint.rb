#include <cstdint>
#include "export.h"

extern "C" EXPORT uint32_t* create_canvas(int width, int height)
{
    uint32_t* canvas = new uint32_t[width * height];

    for (int i = 0; i < width * height; i++)
    {
        canvas[i] = 0xFFFFFFFF;
    }

    return canvas;
}

extern "C" EXPORT void destroy_canvas(uint32_t* canvas)
{
    delete[] canvas;
}

extern "C" EXPORT void set_pixels(
    uint32_t* canvas,
    int* indices,
    int count
)
{
    for (int i = 0; i < count; i++)
    {
        canvas[indices[i]] = 0xFFFF0000;
    }
}