if (scr07_CheckEnemyFreeze(true, true, true))
    exit;

event_inherited();

if (moveCount > 0)
    moveCount -= 1;

if (instance_exists(o07_Player))
{
    if (turnCount > 0)
    {
        turnCount -= 1;
    }
    else if (moveCount == 0 && abs(o07_Player.x - x) < 240 && scrOnScreenEx(16))
    {
        if ((faceLeft && o07_Player.x < x) || (!faceLeft && o07_Player.x > x))
        {
            with (o07__Game)
                scrSfx(soundEnemyBeam, 40, false, false);
            
            with (scrCreateBullet(o07__EnemyShot, x + (16 * sign(o07_Player.x - x)), y, 180 * faceLeft, -1, -1, 4))
            {
                sprite_index = s07_eShotFast;
                
                if (other.faceLeft)
                    image_xscale = -1;
            }
            
            moveCount = moveCountMax;
        }
        else
        {
            turnCount = 10;
            faceLeft = o07_Player.x < x;
        }
    }
    else if (!scrOnScreenEx(16))
    {
        faceLeft = o07_Player.x < x;
    }
}
