event_inherited();

if (life > 0)
    exit;

if (z == 0)
    exit;

if (!verify(oPlayer))
    exit;

var _bul = scr08_enemyShoot(0, x, y, z, x, y);

with (_bul)
    zspd = (z / 96) * 1.5;
