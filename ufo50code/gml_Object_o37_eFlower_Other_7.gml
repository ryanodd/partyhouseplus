if (verify(o37_Game))
    scrSfx(o37_Game.soundEnemyExplode, 45);

scrCreateBullet(o37_eShotPuff, x + 16, y, 0, -1, -1, 3);
scrCreateBullet(o37_eShotPuff, x, y - 16, 90, -1, -1, 3);
scrCreateBullet(o37_eShotPuff, x - 16, y, 180, -1, -1, 3);
scrCreateBullet(o37_eShotPuff, x, y + 16, 270, -1, -1, 3);
instance_destroy();
