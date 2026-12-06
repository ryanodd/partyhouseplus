if (destroy)
{
    image_blend = c_black;
    destroyTimer--;
    
    if (destroyTimer == 0)
        instance_destroy();
}
