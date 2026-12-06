scrCreateBulletRing(oFX_CloudPuff, x + lengthdir_x(8, image_angle - 90), y + lengthdir_y(8, image_angle), 360, 3, 1);

with (o10_KelpGrowth)
{
    if (spawnedBy == other.spawnedBy)
    {
        if (currNum > other.currNum)
            instance_destroy();
        else
            alarm[0] = 60;
    }
}
