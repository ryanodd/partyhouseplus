var fx;

if (wave == 0)
{
    fx = scrFX(sFX_ExplosionBig, 0.2, 192 + randSpace(192), 130 + randSpace(54));
    fx.direction = 270;
    fx.speed = scrIRandomRange(2, 8);
}
else
{
    fx = scrFX(sFX_ExplosionBig, 0.2, 192 + randSpace(192), 108 + randSpace(108));
}

fx.flickerMode = true;
fx.flickerOn = 2;
alarm[11] = 6;
