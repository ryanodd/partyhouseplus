if (state == 0)
{
    ix = sprite_get_width(sprite_index) * 0.5;
    iy = sprite_get_height(sprite_index) * 0.5;
    state = 1;
}
else if (state == 1)
{
    y += 0.2;
    td++;
    
    if (td > 3)
        td = 0;
    
    if (te++ == 10)
    {
        te = 0;
        var xR = x + scrIRandomRange(-ix, ix);
        var yR = y + scrIRandomRange(-iy, iy);
        scr46_FxPuff(xR, yR, scrChoose(0, 0, 1));
        
        if (global.numPlayers == 1)
        {
            scr46_score(500, 0);
        }
        else
        {
            scr46_score(250, 0);
            scr46_score(250, 1);
        }
        
        with (instance_create(xR, yR, o46_Score))
            image_index = 4;
    }
    
    if (t++ == 120)
        instance_destroy();
}
