if (life < 2)
    image_index = 1;

if (photoed == true)
{
    life--;
    
    if (life < 1)
        instance_destroy();
    else
        photoed = false;
}
