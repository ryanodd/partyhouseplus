function scrInputClearBoth()
{
    for (var p = 1; p >= 0; p--)
    {
        bHoldUp[p] = false;
        bHoldDown[p] = false;
        bHoldLeft[p] = false;
        bHoldRight[p] = false;
        bPressUp[p] = false;
        bPressDown[p] = false;
        bPressLeft[p] = false;
        bPressRight[p] = false;
        bFire1[p] = false;
        bFire2[p] = false;
        bFire1pressed[p] = false;
        bFire2pressed[p] = false;
        bFire1released[p] = false;
        bFire2released[p] = false;
        bPressStart[p] = false;
    }
}
