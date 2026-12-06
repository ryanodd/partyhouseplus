if (overheatCounter >= overheatThresh)
{
    with (instance_create(x + randSpace(32), y - rand(0, 32), oFX_CloudPuff))
        hspeed = -1;
}

alarm[9] = imageSpeed;
