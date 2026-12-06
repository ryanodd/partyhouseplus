if (abs(x - targetX) <= speed && abs(y - targetY) <= speed)
{
    instance_create(targetX, targetY, o14_Explosion);
    instance_destroy();
}
