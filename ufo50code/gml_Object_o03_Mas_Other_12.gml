with (o03_eSpawn)
{
    if (scrOnScreenEx(1))
        screenTrig = 1;
}

with (o03_Key)
{
    if (scrOnScreenEx(1))
        screenTrig = 1;
}

with (o03_FuelStation)
{
    if (scrOnScreenEx(1))
        screenTrig = 1;
}

with (o03_Goal)
{
    image_speed = 0.05;
    image_index = 0;
}

with (o03_GhostDoor)
    image_speed = 0.05;

with (o03_Warp)
{
    if (scrOnScreenEx(0))
    {
        screenTrig = 1;
        image_index = 1;
        image_speed = 0.2;
    }
}
