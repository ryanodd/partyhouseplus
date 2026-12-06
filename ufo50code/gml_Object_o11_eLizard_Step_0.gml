if (!active)
    exit;

if (state == 0)
{
    if (t++ >= 150)
    {
        t = 0;
        image_index = 1;
        
        if (scrOnScreenEx(0))
        {
            scrSfx(sfx_toss00, 40);
            var axe = instance_create(x + (12 * face), y + 8, o11_Axe);
            axe.face = face;
        }
        
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ >= 30)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
