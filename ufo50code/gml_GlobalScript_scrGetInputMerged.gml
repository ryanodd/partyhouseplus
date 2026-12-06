function scrGetInputMerged()
{
    scrGetInputBoth();
    holdUp = bHoldUp[0] || bHoldUp[1];
    holdDown = bHoldDown[0] || bHoldDown[1];
    holdLeft = bHoldLeft[0] || bHoldLeft[1];
    holdRight = bHoldRight[0] || bHoldRight[1];
    pressUp = bPressUp[0] || bPressUp[1];
    pressDown = bPressDown[0] || bPressDown[1];
    pressLeft = bPressLeft[0] || bPressLeft[1];
    pressRight = bPressRight[0] || bPressRight[1];
    fire1 = bFire1[0] || bFire1[1];
    fire2 = bFire2[0] || bFire2[1];
    fire1pressed = bFire1pressed[0] || bFire1pressed[1];
    fire2pressed = bFire2pressed[0] || bFire2pressed[1];
    pressStart = bPressStart[0] || bPressStart[1];
}
