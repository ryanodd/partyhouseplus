if (!init)
{
    for (var i = 0; i < 4; i++)
    {
        brain[i] = instance_create(xx[i], yy[i], o16_Brain);
        brain[i].dad = id;
        brain[i].num = i;
        dead[i] = false;
    }
    
    init = true;
}

if (flash > 0)
    flash--;

if (state == 1)
{
    if (t++ == 5)
    {
        t = 0;
        image_index++;
        
        if (step++ == 1)
            instance_destroy();
    }
}
