function scr35_ModeMapView()
{
    scrGetInput(0);
    
    if (warping)
    {
        if (pressUp && warptoY > 0)
        {
            if (memory[warptoX][warptoY - 1] == 0)
            {
                with (o35_Game)
                    scrSfx(soundUINav, 20);
                
                warptoY = max(warptoY - 1, 1, pY - 7);
            }
        }
        else if (pressDown && warptoY < (mapSize - 1))
        {
            if (memory[warptoX][warptoY + 1] == 0)
            {
                with (o35_Game)
                    scrSfx(soundUINav, 20);
                
                warptoY = min(warptoY + 1, mapSize - 1, pY + 7);
            }
        }
        else if (pressLeft && warptoX > 0)
        {
            if (memory[warptoX - 1][warptoY] == 0)
            {
                with (o35_Game)
                    scrSfx(soundUINav, 20);
                
                warptoX = max(warptoX - 1, 1, pX - 7);
            }
        }
        else if (pressRight && warptoX < (mapSize - 1))
        {
            if (memory[warptoX + 1][warptoY] == 0)
            {
                with (o35_Game)
                    scrSfx(soundUINav, 20);
                
                warptoX = min(warptoX + 1, mapSize - 1, pX + 7);
            }
        }
    }
    
    if (fire2pressed)
    {
        with (o35__Enemy)
            other.gameState = UnknownEnum.Value_1;
        
        if (gameState != UnknownEnum.Value_1)
        {
            if (warping)
            {
                if (!scr35_TileCheckSolid(map[warptoX][warptoY]) && memory[pX][pY] == 0 && (pX != warptoX || pY != warptoY))
                {
                    with (o35_Game)
                        scrSfx(soundPlayerWarp, 50);
                    
                    with (o35_iSetpiece)
                    {
                        if (o35_Game.pX == ox && o35_Game.pY == oy)
                            visible = false;
                    }
                    
                    pX = warptoX;
                    pY = warptoY;
                    warping = false;
                    moved = true;
                    scr35_UpdateVision();
                    scrDrawTextBoxString(global.g35_tx, global.g35_ty, 240, -1, -10, "item_insect_warp_use_2");
                    gameState = UnknownEnum.Value_0;
                }
                else
                {
                    with (o35_Game)
                        scrSfx(soundUINope, 50);
                }
            }
            else
            {
                gameState = UnknownEnum.Value_0;
            }
        }
    }
}

enum UnknownEnum
{
    Value_0,
    Value_1
}
