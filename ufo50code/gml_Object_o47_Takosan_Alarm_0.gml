if (x > 0 && x < room_width)
{
    with (o47_Control)
        scrSfx(soundTakosanShoot, 60);
    
    var shotdir = 270 - (sign(xsp) * 30);
    var shotangdif = 25;
    scr47EnemyBullet(x, y, shotdir + shotangdif, 1.1, 2, 5, -1);
    scr47EnemyBullet(x, y, shotdir, 1.1, 2, 5, -1);
    scr47EnemyBullet(x, y, shotdir - shotangdif, 1.1, 2, 5, -1);
    image_index = 1.99;
    xsp = -3 * spawnSide;
    ysp = -1;
}

alarm[0] = 120;
