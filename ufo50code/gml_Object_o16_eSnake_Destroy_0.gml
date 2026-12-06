if (state == 99)
    exit;

if (life > 0)
    exit;

with (o16_Mas)
{
    bgmCurr = 9;
    muteBGM();
    scrSfx(soundBossDie, 80);
}

with (o16_eSnakeEgg)
    scr16_eDamage(99);

with (o16_Bullet03)
    instance_destroy();

var fx = instance_create(x, y, o16_eSnakeEggDeath);
fx.wall1 = wall1;
fx.wall2 = wall2;
