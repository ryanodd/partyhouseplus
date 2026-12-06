if (!active)
    exit;

if (state == 0)
{
    if (ysp < 3)
        ysp += 0.1;
    
    yy += ysp;
    y = floor(yy);
    var f = instance_place(x, y, oBlockPar);
    
    if (f)
    {
        y = f.y - 23;
        yy = y;
        
        if (!bounce)
        {
            scrSfx(sfx_thud03, 75);
            bounce = true;
            
            if (instance_exists(o11_Mas))
                o11_Mas.shake = true;
            
            dangerous = false;
            ysp *= -0.3;
        }
        else
        {
            block = instance_create(x - 8, y + 8, oBlockSq);
            block.visible = false;
            state++;
        }
    }
}

if (!scrOnScreenEx(0))
    instance_destroy();
