if (state == -99)
{
}
else if (speed == 0 && moveCount > 59)
{
    scrCreateBullet(o07__EnemyShot, x, y, -1, o07_Player.x, o07_Player.y, 2);
    
    if (hp < 200)
        alarm[1] = 40;
    else
        alarm[1] = 60;
}
else
{
    alarm[1] = 1;
}
