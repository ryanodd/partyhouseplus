if (gripWall && deltaY != 0)
{
    sprite_index = s41_Enemy5CaveCrawl;
    image_speed = 0.1;
}
else if (shootTimer >= 0)
{
    sprite_index = s41_Enemy5Cave;
    image_speed = 0;
    image_index = 0;
}
else
{
    sprite_index = s41_Enemy5Cave;
    image_speed = 0;
    image_index = 1;
}
