if (t++ == 2)
{
    t = 0;
    siz -= 16;
    
    if (siz <= 0)
        instance_destroy();
}
