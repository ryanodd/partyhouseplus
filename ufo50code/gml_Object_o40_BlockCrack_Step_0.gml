if (life < 1)
{
    scrSfx(sfx_crumble01, 66);
    
    if (content != 0)
    {
        var con = instance_create(x, y, content);
        con.visible = true;
    }
    
    if (spread)
    {
        for (var i = 0; i < 4; i++)
        {
            nBlock = instance_place(x + lengthdir_x(1, 90 * i), y + lengthdir_y(1, 90 * i), o40_BlockCrack);
            
            if (nBlock)
                nBlock.iHit = 1;
        }
    }
    
    instance_destroy();
}

if (iHit == 1)
{
    if (t++ >= 5)
    {
        iHit = 2;
        life = 0;
    }
}
