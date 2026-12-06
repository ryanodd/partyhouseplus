with (instance_create_depth(x, y, 0, createObj))
{
    sprite_index = other.createSpr;
    image_speed = other.createAni;
    direction = other.createDir;
    speed = other.createSpd;
    depth = other.depth;
}

instance_destroy();
