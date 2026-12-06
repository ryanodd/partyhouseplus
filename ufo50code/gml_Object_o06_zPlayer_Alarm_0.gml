if (instance_position(x, y, o06_SandTrap) && ballSpeed > 0 && z == 0 && !place_meeting(x, y, o06_Bridge))
{
    var fx = scrFX(s06_FxSandPuff, 0.1, x + scrIRandomRange(-4, 4), y + scrIRandomRange(-4, 4));
    fx.flickerMode = true;
    fx.flickerOn = 3;
    alarm[0] = 10;
}
else
{
    terrainSand = false;
}
