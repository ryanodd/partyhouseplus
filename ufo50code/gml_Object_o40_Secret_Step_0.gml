if (!init)
{
    switch (num)
    {
        case 0:
            for (var i = 0; i < 2; i++)
            {
                blockP[i] = instance_create(x + (i * 16), y, oBlockSq);
                blockP[i].sprite_index = s40_Block;
                blockP[i].depth = 90;
                blockP[i].visible = true;
            }
            
            break;
        
        case 1:
            for (var i = 0; i < 2; i++)
            {
                blockP[i] = instance_create(x, y + (i * 16), oBlockSq);
                blockP[i].sprite_index = s40_Block;
                blockP[i].depth = 90;
                blockP[i].visible = true;
            }
            
            nodeCurr = 0;
            nodeHit = 0;
            break;
        
        case 2:
            sprite_index = s40_Switch;
            visible = true;
            break;
        
        case 3:
            break;
    }
    
    init = true;
}

if (num == 0)
{
    if (state == 0)
    {
        if (instance_number(oEnemy) == 0)
        {
            var player = instance_place(x - 1, y, oPlayer);
            
            if (verify(player))
            {
                if (player.xMov == 1)
                    t++;
                else
                    t = 0;
                
                if (t >= 60)
                {
                    scrSfx(sfx_switch00, 70);
                    t = 0;
                    state = 1;
                }
            }
        }
    }
    else if (state == 1)
    {
        if (t < 16)
        {
            t++;
            
            with (blockP[0])
                x++;
            
            with (blockP[1])
                x++;
        }
        else
        {
            scrSfx(sfx_mystery00, 71);
            instance_create(464, 912, oBlockSq);
            tile_add(bg40_Traps, 0, 0, 16, 16, 464, 912, 99);
            state = 2;
        }
    }
    else if (state == 2)
    {
        var dBlock = instance_position(472, 824, oBlockPar);
        
        with (dBlock)
            instance_destroy();
        
        tile_add(bg40_Traps, 112, 112, 16, 16, 464, 816, 95);
        instance_destroy();
    }
}
else if (num == 1)
{
    if (state == 0)
    {
        if (nodeHit == (nodeCurr + 1))
            nodeCurr++;
        else if (nodeHit != nodeCurr)
            nodeCurr = 0;
        
        if (nodeCurr == 12)
        {
            scrSfx(sfx_mystery00, 71);
            state = 1;
        }
    }
    else if (state == 1)
    {
        if (t < 16)
        {
            if (global.halfTime == 0)
            {
                t++;
                blockP[0].x++;
                blockP[1].x++;
            }
        }
        else
        {
            with (blockP[0])
                instance_destroy();
            
            with (blockP[1])
                instance_destroy();
            
            with (o40_Secret02node)
                instance_destroy();
            
            instance_destroy();
        }
    }
}
else if (num == 2)
{
    if (state == 0)
    {
        if (instance_place(x, y, o40_PlayerAtt))
        {
            scrSfx(sfx_switch00, 70);
            image_index = 1;
            state = 1;
        }
    }
    else if (state == 1)
    {
        with (instance_position(64, 1296, oBlockPar))
            instance_destroy();
        
        with (instance_position(80, 1296, oBlockPar))
            instance_destroy();
        
        tile_add(bg40_Traps, 16, 48, 16, 16, 48, 1296, 95);
        tile_add(bg40_Traps, 112, 112, 16, 16, 64, 1296, 95);
        tile_add(bg40_Traps, 112, 112, 16, 16, 80, 1296, 95);
        tile_add(bg40_Traps, 16, 48, 16, 16, 96, 1296, 95);
        state = 2;
    }
    else if (state == 2)
    {
        if (t++ >= 60)
        {
            scrSfx(sfx_mystery00, 71);
            state++;
        }
    }
}
else if (num == 3)
{
    var p = instance_position(x + 8, y + 8, oPlayer);
    
    if (verify(p))
    {
        if (t++ >= 300)
        {
            scrSfx(sfx_mystery00, 71);
            var i = instance_create(80, 688, o40_Item);
            i.conType = 8;
            i.image_index = 8;
            var l = instance_create(112, 704, o40_Ladder);
            l.image_yscale = 2;
            l.visible = true;
            instance_destroy();
        }
    }
    else
    {
        t = 0;
    }
}
