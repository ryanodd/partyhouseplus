tSpookedSound = 0;
spooked = true;
image_index = 1;
scr13_FreezeFrame(32, -4, false);
scr13_CameraGotoAction(x + 24, y + 16);

if (faceDirection == LEFT)
    scrFX(s13_Spotted, 1/3, x + 8, y - 8);
else
    scrFX(s13_Spotted, 1/3, x + 40, y - 8);
