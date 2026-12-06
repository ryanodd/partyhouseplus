degreePos += 1.5;

if (degreePos > 359)
    degreePos = 0;

y = startY + (5 * dsin(degreePos));
scrGetInputMergedFire1();

if (fire1)
    explodeTimer++;
else
    explodeTimer = 0;

if (explodeTimer >= 72)
    isFlickering = true;
else
    isFlickering = false;

if (explodeTimer >= 180)
{
    with (o29_Game)
    {
        scrSfx(soundSacrificeBomb, 100);
        myLives = -1;
        pointCounter = -3;
        futureState = STATE_GAME_OVER;
    }
    
    with (o29_Player)
    {
        scr29_BombSacrifice();
        instance_destroy();
    }
    
    with (o29_PlayerParachute)
    {
        scr29_BombSacrifice();
        instance_destroy();
    }
    
    with (o29_Torpedo)
    {
        scr29_BombSacrifice();
        instance_destroy();
    }
    
    scr29_BombSacrifice();
    instance_destroy();
}
