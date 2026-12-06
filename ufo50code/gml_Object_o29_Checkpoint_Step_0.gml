if (triggered)
{
    image_speed = 0.2;
}
else
{
    image_speed = 0;
    image_index = 0;
}

var obj = instance_place(x, y + 4, o29_PlayerDead);

with (obj)
    instance_destroy();

obj = instance_place(x, y + 4, o29_PlayerDeadNoPlat);

with (obj)
    instance_destroy();

obj = instance_place(x, y, o29__SolidObject);

with (obj)
    instance_destroy();

if (triggered)
{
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
}
