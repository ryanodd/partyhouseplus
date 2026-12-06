event_inherited();

if (state < 0)
    exit;

if (photoed == true)
    exit;

if (life < 999)
{
    life = 999;
    
    if (state == 0)
    {
        image_index = 1;
        
        if (instance_number(o46_PhotoJuice) < 4)
        {
            var juc = instance_create(x, y - 12, o46_PhotoJuice);
            juc.ysp = -3;
        }
        
        t = 0;
        state = 1;
    }
}

if (state == 1)
{
    if (t++ >= 15)
    {
        t = 0;
        image_index = 0;
        state = 0;
    }
}
