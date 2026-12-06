for (j = 0; j < floor(sprite_height / 16); j++)
{
    for (i = 0; i < floor(sprite_width / 16); i++)
        instance_create(x + (i * 16), y + (j * 16), o06_FragileGround);
}

instance_destroy();
