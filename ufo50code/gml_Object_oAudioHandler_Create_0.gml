if (instance_number(oAudioHandler) > 1)
{
    instance_destroy();
    exit;
}

depth = -10000;
XFADE_TO_TERMINAL_SPEED = 3;
XFADE_FROM_TERMINAL_SPEED = 3;
XFADE_TO_GARDEN_SPEED = 180;
XFADE_FROM_GARDEN_SPEED = 30;
XFADE_TO_INFITIY_SPEED = 120;
XFADE_FROM_INFITIY_SPEED = 30;
introStingerState = 0;
libraryBgmDelay = 0;
libraryBgmPlaying = false;
bgmCracktro = -1;
bgmLxStinger = -1;
bgmTitleStingerA = -1;
bgmTitleStingerB = -1;
bgmLibraryNormal = -1;
bgmLibraryGarden = -1;
bgmLibraryInfinity = -1;
lerpRatioGarden = 0;
lerpRatioTerminal = 0;
lerpRatioInfinity = 0;
gainLibraryNormal = 1;
gainLibraryGarden = 0;
gainLibraryInfinity = 0;
