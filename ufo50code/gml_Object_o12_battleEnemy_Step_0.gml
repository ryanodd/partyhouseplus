if (kill && killDelay > 0)
    killDelay -= 1;

if (!instance_exists(o12_FXdelay) && !instance_exists(o12_BattleFX) && !instance_exists(o12_battleDamage))
{
    if (killDelay < 1)
    {
        if (kill)
        {
            if (!sfxTrig)
            {
                with (o12__Game)
                    scrSfx(soundEnemyDie, 65, false, false);
                
                sfxTrig = true;
            }
            
            shakeCount = 0;
            
            if (top < sprite_height)
            {
                top += 1;
            }
            else
            {
                var obj = instance_create(x, y, o12_battleEnemyEmpty);
                obj.battleID = battleID;
                instance_destroy();
            }
        }
    }
}

if (shakeCount > 0)
    shakeCount -= 1;

if (stepForwardCount > 0)
    stepForwardCount -= 1;
