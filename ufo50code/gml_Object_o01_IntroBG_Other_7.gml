if (sprite_index == s01_IntroBG)
{
    image_index = 2;
    image_speed = 0;
    o01_Game.substate = 1;
}
else if (sprite_index == s01_IntroBGdie)
{
    instance_destroy();
}
