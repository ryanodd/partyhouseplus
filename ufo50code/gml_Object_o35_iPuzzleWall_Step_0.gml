if (instance_exists(oTextBox))
    exit;

var _inv = ds_map_find_value(o35_Game.myInventory, "ITEM_LIST");

if (puzzleSolved == 1 && o35_Game.puzzleCurrent == id)
{
    if (ds_list_size(_inv) < o35_Game.maxInventory || scr35_PlayerHasItem(UnknownEnum.Value_40))
    {
        if (gemPluck == -1)
        {
            var _str = scrStringFormatExt("env_puzzle_wall_solve", 26, 3);
            scrDrawTextBoxEx(global.g35_tx, global.g35_ty, 240, scrDrawTextBoxGetHeight(_str, 32, 16, 3), -10, _str[0], _str[1], _str[2]);
            gemPluck = 0;
            exit;
        }
        
        if (gemPluck == (ds_grid_width(puzzleGrid) * ds_grid_height(puzzleGrid)))
        {
            o35_Game.puzzleCurrent = -4;
            o35_Game.gameState = UnknownEnum.Value_0;
            o35_Game.gemCount = floor(o35_Game.gemCount);
            o35_Game.moved = true;
            puzzleSolved = 2;
        }
        else
        {
            if (ds_grid_get(puzzleGrid, gemPluck % ds_grid_width(puzzleGrid), gemPluck div ds_grid_width(puzzleGrid)) != 4)
            {
                with (o35_Game)
                    scrSfx(soundItemPickup, 50);
                
                scr35_PlayerHasItem(UnknownEnum.Value_40, 1, 0);
                o35_Game.gemCount += 0.5;
                ds_grid_set(puzzleGrid, gemPluck % ds_grid_width(puzzleGrid), gemPluck div ds_grid_width(puzzleGrid), 4);
            }
            
            gemPluck++;
        }
    }
    else
    {
        scrDrawTextBoxString(camera_get_view_x(view_get_camera(0)) + 64, camera_get_view_y(view_get_camera(0)), 240, -1, -10, "inventory_full");
        o35_Game.puzzleCurrent = -4;
        o35_Game.gameState = 0;
    }
}

enum UnknownEnum
{
    Value_0,
    Value_40 = 40
}
