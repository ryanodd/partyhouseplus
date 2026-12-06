if (!instance_exists(o09__Game))
    exit;

if (o09__Game.sector == 33 && o09__Game.state >= 0 && o09__Game.state < 300)
{
    scrBGM(bgm09_bossBoost);
    instance_create(x, y, o09_eMega);
    instance_destroy();
}
