if (!verify(oGame))
    exit;

if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (oGame.fadeOut)
    exit;

scrGetInput(0);

if (pressRight)
{
    if (mx < 2)
    {
        scrSfx(sfx_collect02, 10);
        mx += 1;
        x += 128;
    }
}
else if (pressLeft)
{
    if (mx > 0)
    {
        scrSfx(sfx_collect02, 10);
        x -= 128;
        mx -= 1;
    }
}

if (pressDown)
{
    if (my < 1)
    {
        scrSfx(sfx_collect02, 10);
        y += 64;
        my += 1;
    }
}
else if (pressUp)
{
    if (my > 0)
    {
        scrSfx(sfx_collect02, 10);
        y -= 64;
        my -= 1;
    }
}

if (fire2pressed)
{
    muteBGM();
    scrSfx(sfx_transition00, 50);
    o25__Game.state = 3;
    oGame.fadeOut = true;
    
    if (my == 0 && mx == 0)
    {
        o25__Game.mapIndex = 1;
        o25__Game.mapName = "VERSUS 1";
    }
    else if (my == 0 && mx == 1)
    {
        o25__Game.mapIndex = 2;
        o25__Game.mapName = "VERSUS 2";
    }
    else if (my == 0 && mx == 2)
    {
        o25__Game.mapIndex = 3;
        o25__Game.mapName = "VERSUS 3";
    }
    else if (my == 1 && mx == 0)
    {
        o25__Game.mapIndex = 4;
        o25__Game.mapName = "VERSUS 4";
    }
    else if (my == 1 && mx == 1)
    {
        o25__Game.mapIndex = 5;
        o25__Game.mapName = "VERSUS 5";
    }
    else if (my == 1 && mx == 2)
    {
        o25__Game.mapIndex = 6;
        o25__Game.mapName = "VERSUS 6";
    }
}
