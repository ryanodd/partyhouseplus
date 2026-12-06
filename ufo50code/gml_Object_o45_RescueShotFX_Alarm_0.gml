with (instance_create(x, y, createObj))
{
    sprite_index = other.createSpr;
    image_speed = other.createAni;
    image_angle = other.image_angle;
    direction = other.createDir;
    speed = other.createSpd;
    depth = other.depth;
}

instance_destroy();
