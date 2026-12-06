event_inherited();

if (hp < 1)
{
    if (sprite_index == s45_eTruck)
    {
        scr45_GainScore(1, worth, x, y - 16);
        instance_create(x + 16, y + 16, o45_ExplosionGen);
        instance_create(x + 32, y + 16, o45_ExplosionGen);
        instance_create(x + 48, y + 16, o45_ExplosionGen);
        instance_create(x + 40, y + 24, o45_eWDimSum);
        sprite_index = s45_eTruckFlame;
    }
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
