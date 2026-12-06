if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

event_inherited();

if (instance_exists(o07_Player))
{
    if (point_distance(x, y, o07_Player.x, o07_Player.y) < 172)
    {
        if (moveCount > 0)
        {
            moveCount -= 1;
        }
        else
        {
            with (o07__Game)
                scrSfx(soundEnemyShot, 40, false, false);
            
            scrCreateBullet(o07__EnemyShot, x, y, point_direction(x, y, o07_Player.x, o07_Player.y), -1, -1, 2);
            moveCount = 120 + scrIRandom(30);
        }
    }
    else
    {
        moveCount = 60;
    }
}
