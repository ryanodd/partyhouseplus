if (alarm[0] < 20 && (alarm[0] % 3) == 0)
{
    var obj = instance_create(x + 8, y + 24, oFX_ExplosionSmall);
    obj.vspeed = 1;
    obj.hspeed = scrRandomRange(-2, 2) * 0.2;
}
