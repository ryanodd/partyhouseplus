if (subState == 0)
{
    subState = 1;
    cameraX = (384 * selX) + 192;
    cameraY = 0;
    camTargetObj = -4;
    camTargetX = 0;
    camTargetY = 0;
    cameraMode = CAM_STOP;
    room_width = 384;
    holdUpTimer = 0;
}

if (subState == 1)
{
    if (holdUp)
        holdUpTimer++;
    else
        holdUpTimer = 0;
    
    if (holdUpTimer == 300 && NUM_MIDDLE_CARS == 4)
    {
        NUM_MIDDLE_CARS = 3;
        AMMO_CHANCE_2P = 6;
        scrSfx(soundSelect, 51);
    }
    
    if (fire2pressed)
    {
        scrSfx(soundSelect, 51);
        subState = 2;
        scrTransition(-1, 15, 0, -100, false);
    }
}

if (subState == 2)
{
    if (scrTransitionDone())
        futureState = STATE_LEVEL_GEN;
}
