state = 1;

if (item == 4)
{
    with (o24_Mas)
        scrSfx(soundCycleScore, 40);
}
else if (item == 40)
{
    with (o24_Mas)
        scrSfx(soundWeaponWheel, 40);
}
else
{
    with (o24_Mas)
        scrSfx(soundDeathType1[scrIRandomRange(0, 2)], 40);
}

visible = false;
