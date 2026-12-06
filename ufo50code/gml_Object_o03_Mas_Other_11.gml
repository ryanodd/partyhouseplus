var _xv = camera_get_view_x(view_get_camera(0));

with (oEnemy)
    instance_destroy();

with (oHarm)
    instance_destroy();

with (oPlayer)
    instance_destroy();

with (oUFOBall)
    instance_destroy();

with (o03_SandPillarB)
    instance_destroy();

with (o03_eMaceCore)
    instance_destroy();

with (o03_eWaceCore)
    instance_destroy();

with (o03_Cupboard)
    instance_destroy();

with (o03_JackA)
    instance_destroy();

with (o03_mPlatL)
    instance_destroy();

with (o03_FuelOrb)
    instance_destroy();

with (o03_UfoSpawn)
{
    if (x < (_xv + 384))
        instance_destroy();
}

with (o03_Fruit)
{
    if (x < (_xv + 384))
        instance_destroy();
}

with (o03_Key)
{
    if (screenTrig != 0)
        instance_destroy();
}

with (o03_Warp)
{
    if (screenTrig != 0)
        instance_destroy();
}

with (o03_FuelStation)
{
    if (screenTrig != 0)
        instance_destroy();
}

with (o03_CoinBig)
{
    if (screenTrig != 0)
        instance_destroy();
}

with (o03_CoinSmall)
{
    if (screenTrig != 0)
        instance_destroy();
}

with (o03_Goal)
{
    image_speed = 0;
    image_index = 1;
}

with (o03_GhostDoor)
{
    image_speed = 0;
    image_index = 0;
}
