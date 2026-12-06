if (state == 0)
{
    var fx = scrFX(s17_CloudPuff, 0.2, x + randSpace(8), y + randSpace(8));
    fx.flickerMode = true;
    fx.flickerOn = 2;
    fx.depth = 900;
    alarm[1] = 4;
}
