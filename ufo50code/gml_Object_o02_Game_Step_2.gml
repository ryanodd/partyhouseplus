for (var p = 1; p <= players; p++)
{
    if (selSwapping[p])
    {
        selSwapFromX[p] = approach(selSwapFromX[p], selX[p], SWAP_SPEED);
        selSwapFromY[p] = approach(selSwapFromY[p], selY[p], SWAP_SPEED);
        
        if (selSwapFromX[p] == selX[p] && selSwapFromY[p] == selY[p])
            selSwapping[p] = false;
        
        selDrawX[p] = true_round(selSwapFromX[p]);
        selDrawY[p] = true_round(selSwapFromY[p]);
    }
    else
    {
        selDrawX[p] = true_round(selX[p]);
        selDrawY[p] = true_round(selY[p]);
    }
}

if (castleRedHurt > 0)
{
    castleRedHurt--;
    
    if (castleRedHurt == 63)
    {
        scrFFrame(10);
        
        with (o02_Flag)
        {
            if (team == RED && num >= (other.castleRedHP + 1))
            {
                destroy = true;
                destroyTimer = other.castleRedHurt;
            }
        }
    }
    
    if (castleRedHurt > 32)
        set_view(scrRandomRange(-2, 2), scrRandomRange(-2, 2));
    else if (castleRedHurt == 32)
        set_view(0, 0);
    
    var tileShift;
    
    if (turnCounter < ENDLESS_TIER1)
        tileShift = 0;
    else if (turnCounter < ENDLESS_TIER2)
        tileShift = 192;
    else if (turnCounter < ENDLESS_TIER3)
        tileShift = 384;
    else if (turnCounter < ENDLESS_TIER4)
        tileShift = 576;
    else
        tileShift = 768;
    
    if ((floor(castleRedHurt / 8) % 2) == 1)
    {
        for (var i = 0; i < 7; i++)
        {
            if (i == 0)
            {
                var tile = tile_layer_find(1000000, 16, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 32 + tileShift, 96, 32, 32);
                
                tile = tile_layer_find(1000000, 48, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 32 + tileShift, 96, 32, 32);
            }
            else
            {
                var tile = tile_layer_find(1000000, 16, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 0 + tileShift, 96, 32, 32);
                
                tile = tile_layer_find(1000000, 48, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 0 + tileShift, 96, 32, 32);
            }
        }
    }
    else
    {
        for (var i = 0; i < 7; i++)
        {
            if (i == 0)
            {
                var tile = tile_layer_find(1000000, 16, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 0 + tileShift, 0, 32, 32);
                
                tile = tile_layer_find(1000000, 48, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 32 + tileShift, 0, 32, 32);
            }
            else if (i == 6)
            {
                var tile = tile_layer_find(1000000, 16, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 0 + tileShift, 64, 32, 32);
                
                tile = tile_layer_find(1000000, 48, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 32 + tileShift, 64, 32, 32);
            }
            else
            {
                var tile = tile_layer_find(1000000, 16, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 0 + tileShift, 32, 32, 32);
                
                tile = tile_layer_find(1000000, 48, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 32 + tileShift, 32, 32, 32);
            }
        }
    }
}

if (castleBlueHurt > 0)
{
    castleBlueHurt--;
    
    if (castleBlueHurt == 63)
    {
        scrFFrame(10);
        
        with (o02_Flag)
        {
            if (team == BLUE && num >= (other.castleBlueHP + 1))
            {
                destroy = true;
                destroyTimer = other.castleBlueHurt;
            }
        }
    }
    
    if (!castleRedHurt)
    {
        if (castleBlueHurt > 32)
            set_view(scrRandomRange(-2, 2), scrRandomRange(-2, 2));
        else if (castleBlueHurt == 32)
            set_view(0, 0);
    }
    
    var tileShift;
    
    if (turnCounter < ENDLESS_TIER1)
        tileShift = 0;
    else if (turnCounter < ENDLESS_TIER2)
        tileShift = 192;
    else if (turnCounter < ENDLESS_TIER3)
        tileShift = 384;
    else if (turnCounter < ENDLESS_TIER4)
        tileShift = 576;
    else
        tileShift = 768;
    
    if ((floor(castleBlueHurt / 8) % 2) == 1)
    {
        for (var i = 0; i < 7; i++)
        {
            if (i == 0)
            {
                var tile = tile_layer_find(1000000, 336, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 32 + tileShift, 96, 32, 32);
                
                tile = tile_layer_find(1000000, 368, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 32 + tileShift, 96, 32, 32);
            }
            else
            {
                var tile = tile_layer_find(1000000, 336, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 0 + tileShift, 96, 32, 32);
                
                tile = tile_layer_find(1000000, 368, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 0 + tileShift, 96, 32, 32);
            }
        }
    }
    else
    {
        for (var i = 0; i < 7; i++)
        {
            if (i == 0)
            {
                var tile = tile_layer_find(1000000, 336, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 64 + tileShift, 0, 32, 32);
                
                tile = tile_layer_find(1000000, 368, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 96 + tileShift, 0, 32, 32);
            }
            else if (i == 6)
            {
                var tile = tile_layer_find(1000000, 336, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 64 + tileShift, 64, 32, 32);
                
                tile = tile_layer_find(1000000, 368, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 96 + tileShift, 64, 32, 32);
            }
            else
            {
                var tile = tile_layer_find(1000000, 336, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 64 + tileShift, 32, 32, 32);
                
                tile = tile_layer_find(1000000, 368, (i * 32) + 16);
                
                if (tile_exists(tile))
                    tile_set_region(tile, 96 + tileShift, 32, 32, 32);
            }
        }
    }
}
