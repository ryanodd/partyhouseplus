var _x = x + randSpace(4);
var _y = y + randSpace(4);
var _bul = scrFX(sFX_ExplosionSmall, 0.2, _x, _y);

with (_bul)
{
    speed = 1;
    direction = scrIRandom(11) * 30;
    flickerMode = true;
    flickerOn = 2;
}

alarm[1] = scrIRandomRange(5, 15);
