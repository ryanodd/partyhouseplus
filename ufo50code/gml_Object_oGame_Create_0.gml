if (instance_number(oGame) > 1)
{
    instance_destroy();
    exit;
}

fadeStyle = 0;
fadeOut = false;
fadeIn = false;
scrInputClear();
oldPressUp = pressUp;
oldPressDown = pressDown;
oldPressLeft = pressLeft;
oldPressRight = pressRight;
oldFire1pressed = fire1pressed;
oldFire2pressed = fire2pressed;
oldHoldUp = holdUp;
oldHoldDown = holdDown;
oldHoldLeft = holdLeft;
oldHoldRight = holdRight;
oldFire1 = fire1;
oldFire2 = fire2;
demoTimer = 0;
depth = -10000;
timer = 0;
padCount = scrGetJoyCount();
