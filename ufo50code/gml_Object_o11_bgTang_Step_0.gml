if (!init)
{
    for (var i = 0; i < image_yscale; i++)
        img[i] = 0;
    
    init = true;
}

if (t++ >= 30)
{
    t = 0;
    
    for (var i = 0; i < image_yscale; i++)
        img[i] = scrChoose(0, 1);
}
