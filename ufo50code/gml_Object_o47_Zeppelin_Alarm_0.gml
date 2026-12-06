if (!verify(oPlayer))
    exit;

var bulspe = 1.5;

if (bulletShotCount < 3 && verify(boyRight))
{
    shotcirc = 5;
    
    for (var i = 0; i < shotcirc; i++)
    {
        bulspe = 1;
        var _dir = 270 + (i * (360 / shotcirc)) + turretanglesin;
        scr47EnemyBullet(boyRight.x, boyRight.y + 8, _dir, bulspe, 3, 10, boyRight);
    }
}

if (bulletShotCount >= 3 && verify(boyLeft))
{
    shotcirc = 5;
    
    for (var i = 0; i < shotcirc; i++)
    {
        bulspe = 1;
        var _dir = 270 + (i * (360 / shotcirc)) + turretanglesin;
        scr47EnemyBullet(boyLeft.x, boyLeft.y + 8, _dir, bulspe, 3, 10, boyLeft);
    }
}

var shotcirc = 5;
turretanglesin += (360 / shotcirc / 2);
alarm[0] = 60;
bulletShotCount += 1;

if (bulletShotCount == 3)
{
    alarm[0] = 90;
    turretanglesin = 0;
    
    if (verify(boyCenter))
    {
        dir2p = point_direction(boyCenter.x, boyCenter.y, oPlayer.x, oPlayer.y);
        scr47EnemyBullet(boyCenter.x, boyCenter.y, dir2p, bulspe, 1, 10, boyCenter);
        scr47EnemyBullet(boyCenter.x, boyCenter.y, dir2p + 20, bulspe, 1, 10, boyCenter);
        scr47EnemyBullet(boyCenter.x, boyCenter.y, dir2p - 20, bulspe, 1, 10, boyCenter);
    }
}
else if (bulletShotCount >= 6)
{
    bulletShotCount = 0;
    alarm[0] = 90;
    
    if (verify(boyCenter))
    {
        dir2p = point_direction(boyCenter.x, boyCenter.y, oPlayer.x, oPlayer.y);
        scr47EnemyBullet(boyCenter.x, boyCenter.y, dir2p, bulspe, 1, 10, boyCenter);
        scr47EnemyBullet(boyCenter.x, boyCenter.y, dir2p + 20, bulspe, 1, 10, boyCenter);
        scr47EnemyBullet(boyCenter.x, boyCenter.y, dir2p - 20, bulspe, 1, 10, boyCenter);
    }
}
