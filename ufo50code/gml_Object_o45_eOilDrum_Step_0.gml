event_inherited();

if (hp <= 0 && sprite_index == s45_eOilDrum)
{
    instance_create(x, y, o45_ExplosionGen);
    instance_create(x, y, o45_pBombRadius);
    instance_destroy();
}
else if (hp <= floor(hpMax / 4))
{
    img = 3;
}
else if (hp <= floor(hpMax / 2))
{
    img = 2;
}
else if (hp <= floor((hpMax * 3) / 4))
{
    img = 1;
}
