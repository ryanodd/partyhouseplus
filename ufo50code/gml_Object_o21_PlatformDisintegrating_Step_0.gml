var walrus = instance_place(x, y - 8, o21_Waldorf);

if (verify(walrus))
{
    if (walrus.onGround && !walrus.disableWaldorf)
    {
        timer++;
        
        if (timer > 70)
            image_speed = 0.03;
    }
}

if ((image_index + image_speed) >= image_number)
    instance_destroy();
