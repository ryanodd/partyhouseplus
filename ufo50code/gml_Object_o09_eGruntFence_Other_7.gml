obj = instance_create(x + 16, y + 36, o09__eGrunt);

with (obj)
{
    state = 299;
    speed = 2;
    ignoreCollisionUntilLanded = true;
}

instance_destroy();
