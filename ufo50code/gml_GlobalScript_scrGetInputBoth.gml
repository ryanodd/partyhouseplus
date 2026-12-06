function scrGetInputBoth()
{
    for (var p = 1; p >= 0; p--)
    {
        scrGetInput(p);
        bHoldUp[p] = holdUp;
        bHoldDown[p] = holdDown;
        bHoldLeft[p] = holdLeft;
        bHoldRight[p] = holdRight;
        bPressUp[p] = pressUp;
        bPressDown[p] = pressDown;
        bPressLeft[p] = pressLeft;
        bPressRight[p] = pressRight;
        bFire1[p] = fire1;
        bFire2[p] = fire2;
        bFire1pressed[p] = fire1pressed;
        bFire2pressed[p] = fire2pressed;
        bFire1released[p] = fire1released;
        bFire2released[p] = fire2released;
        bPressStart[p] = pressStart;
    }
}
