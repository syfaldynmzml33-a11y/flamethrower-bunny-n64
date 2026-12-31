#include <libdragon.h>
#include <stdio.h>

int main(void)
{
    display_init(RESOLUTION_320x240, DEPTH_16_BPP, 2, GAMMA_NONE, FILTERS_RESAMPLE);
    console_init();
    console_set_render_mode(RENDER_AUTOMATIC);

    printf("Flamethrower Bunny N64\n");
    printf("Build test OK!\n");

    while (1) {
        console_render();
    }

    return 0;
}
