event_inherited();

if (o35_Game.gameState != 1 && o35_Game.gameState != 9 && puzzleType == 0)
{
    if (ox == (o35_Game.pX + lengthdir_x(1, o35_Game.pDir)) && oy == (o35_Game.pY + lengthdir_y(1, o35_Game.pDir)))
    {
        var _w = ds_grid_width(puzzleGrid);
        var _h = ds_grid_height(puzzleGrid);
        selectX = clamp(selectX, 0, _w - 1);
        selectY = clamp(selectY, 0, _h - 1);
        var _solved = true;
        
        for (var xx = 0; xx < _w; xx++)
        {
            for (var yy = 0; yy < _h; yy++)
            {
                if (ds_grid_get(puzzleGrid, xx, yy) == 4)
                {
                    draw_sprite_ext(sFX_HitSmall, 0, floor((192 - (16 * (_w / 2))) + (xx * 16)) + 8, floor((108 - (16 * (_h / 2))) + (yy * 16)) + 8, 1, 1, 0, global.palette[26], 1);
                    
                    if (((selectX == xx && selectY == yy) || (selectXp == xx && selectYp == yy)) && o35_Game.puzzleCurrent == id && !puzzleSolved)
                        draw_sprite(sFX_HitSmall, 0, floor((192 - (16 * (_w / 2))) + (xx * 16)) + 8, floor((108 - (16 * (_h / 2))) + (yy * 16)) + 8);
                }
                else
                {
                    if (((selectX == xx && selectY == yy) || (selectXp == xx && selectYp == yy)) && o35_Game.puzzleCurrent == id && !puzzleSolved)
                    {
                        if (selectX == xx && selectY == yy)
                            gpu_set_fog(true, global.palette[4], 0, 1);
                        else
                            gpu_set_fog(true, global.palette[13], 0, 1);
                        
                        draw_sprite(s35_iPuzzleGems, ds_grid_get(puzzleGrid, xx, yy), floor((192 - (16 * (_w / 2))) + (xx * 16)) - 1, floor((108 - (16 * (_h / 2))) + (yy * 16)));
                        draw_sprite(s35_iPuzzleGems, ds_grid_get(puzzleGrid, xx, yy), floor((192 - (16 * (_w / 2))) + (xx * 16)) + 1, floor((108 - (16 * (_h / 2))) + (yy * 16)));
                        draw_sprite(s35_iPuzzleGems, ds_grid_get(puzzleGrid, xx, yy), floor((192 - (16 * (_w / 2))) + (xx * 16)), floor((108 - (16 * (_h / 2))) + (yy * 16)) - 1);
                        draw_sprite(s35_iPuzzleGems, ds_grid_get(puzzleGrid, xx, yy), floor((192 - (16 * (_w / 2))) + (xx * 16)), floor((108 - (16 * (_h / 2))) + (yy * 16)) + 1);
                        gpu_set_fog(false, c_white, 0, 1);
                    }
                    
                    if ((xx > 0 && ds_grid_get(puzzleGrid, xx - 1, yy) == ds_grid_get(puzzleGrid, xx, yy)) || (xx < (_w - 1) && ds_grid_get(puzzleGrid, xx + 1, yy) == ds_grid_get(puzzleGrid, xx, yy)) || (yy > 0 && ds_grid_get(puzzleGrid, xx, yy - 1) == ds_grid_get(puzzleGrid, xx, yy)) || (yy < (_h - 1) && ds_grid_get(puzzleGrid, xx, yy + 1) == ds_grid_get(puzzleGrid, xx, yy)))
                    {
                        draw_sprite_ext(s35_iPuzzleGems, ds_grid_get(puzzleGrid, xx, yy), floor((192 - (16 * (_w / 2))) + (xx * 16)), floor((108 - (16 * (_h / 2))) + (yy * 16)), 1, 1, 0, global.palette[7], 1);
                        _solved = false;
                    }
                    else
                    {
                        if (((current_time div 60) % 100) == (xx + yy))
                            gpu_set_fog(true, global.palette[0], 0, 1);
                        
                        draw_sprite(s35_iPuzzleGems, ds_grid_get(puzzleGrid, xx, yy), floor((192 - (16 * (_w / 2))) + (xx * 16)), floor((108 - (16 * (_h / 2))) + (yy * 16)));
                        gpu_set_fog(false, c_white, 0, 1);
                    }
                }
            }
        }
        
        if (_solved && !puzzleSolved)
            puzzleSolved = 1;
    }
    else if (ox == (o35_Game.pX + lengthdir_x(2, o35_Game.pDir)) && oy == (o35_Game.pY + lengthdir_y(2, o35_Game.pDir)) && o35_Game.map[o35_Game.pX + lengthdir_x(1, o35_Game.pDir)][o35_Game.pY + lengthdir_y(1, o35_Game.pDir)] == "0")
    {
        var _w = ds_grid_width(puzzleGrid);
        var _h = ds_grid_height(puzzleGrid);
        
        for (var xx = 0; xx < _w; xx++)
        {
            for (var yy = 0; yy < _h; yy++)
                draw_sprite_ext(sFX_WhiteBall, 0, floor((192 - (8 * (_w / 2))) + (xx * 8)) + 4, floor((108 - (8 * (_h / 2))) + (yy * 8)) + 4, 1, 1, 0, c_black, 0.5 * global.canDoShaders);
        }
    }
}
else if (puzzleType == 2)
{
    if (ox == (o35_Game.pX + lengthdir_x(1, o35_Game.pDir)) && oy == (o35_Game.pY + lengthdir_y(1, o35_Game.pDir)))
    {
        draw_sprite_ext(s35_finalGems, puzzleId + 1, 192, 108, 1, 1, 0, global.palette[0], 1);
    }
    else if (!puzzleSolved)
    {
        if (ox == (o35_Game.pX + lengthdir_x(2, o35_Game.pDir)) && oy == (o35_Game.pY + lengthdir_y(2, o35_Game.pDir)) && o35_Game.map[o35_Game.pX + lengthdir_x(1, o35_Game.pDir)][o35_Game.pY + lengthdir_y(1, o35_Game.pDir)] == "0")
            draw_sprite_ext(s35_finalGems, puzzleId + 4, 192, 108, 1, 1, 0, global.palette[8], 1);
    }
}
