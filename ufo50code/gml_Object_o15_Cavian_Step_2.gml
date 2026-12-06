if (hp < 1 && hasKey)
{
    state = -99;
    instance_create(x, y, o15__Key);
    sprite_index = s15_CavianSpook;
    image_speed = 0.5;
    alarm[2] = 1;
    hasKey = false;
}
