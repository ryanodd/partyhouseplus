scrSfx(sfx_explosion01, 80);
instance_create(x, y, o15_FallingCorpse);

with (o15_DemonHand)
    instance_destroy();

with (o15_DemonBody)
{
    alarm[0] = explodeTime;
    alarm[1] = 120;
}

with (o15_Elec)
{
    image_index = 0;
    image_speed = 0;
}

with (o15__ElecZap)
    instance_destroy();

with (o15_EndPlatGen)
{
    instance_create(x, y, o15_PlatEnd);
    created = true;
}
