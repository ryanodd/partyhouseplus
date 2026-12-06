function scr19_ItemData()
{
    var i = ds_grid_width(global.g19_dsItem) - 1;
    
    while (i >= 0)
    {
        var j = ds_grid_height(global.g19_dsItem) - 1;
        
        while (j >= 0)
        {
            ds_grid_set(global.g19_dsItem, i, j, -1);
            j--;
        }
        
        i--;
    }
    
    scr19_ItemCreate(0, scrString("item_stick"), 0, 0, 20, 25, 0, 6, 100);
    scr19_ItemCreate(1, scrString("item_lance"), 0, 0, 30, 25, 0, 6, 1000, 1, 2);
    scr19_ItemCreate(2, scrString("item_trident"), 0, 0, 40, 25, 0, 6, 5000, 1, 6);
    scr19_ItemCreate(3, scrString("item_stick"), 0, 1, 20, 25, 0, 6, 100);
    scr19_ItemCreate(4, scrString("item_lance"), 0, 1, 30, 25, 0, 6, 1000, 2, 3);
    scr19_ItemCreate(5, scrString("item_trident"), 0, 1, 40, 25, 0, 6, 5000, 2, 2, 3, 2);
    scr19_ItemCreate(6, scrString("item_stick"), 0, 2, 20, 25, 0, 6, 100);
    scr19_ItemCreate(7, scrString("item_lance"), 0, 2, 30, 25, 0, 6, 1000, 4, 3);
    scr19_ItemCreate(8, scrString("item_trident"), 0, 2, 40, 25, 0, 6, 5000, 5, 3);
    scr19_ItemCreate(9, scrString("item_holy_rod"), 0, 2, 35, 15, 0, 1, -1);
    scr19_ItemCreate(20, scrString("item_mallet"), 1, 0, 15, 15, 0, 6, 250);
    scr19_ItemCreate(21, scrString("item_sledge"), 1, 0, 30, 15, 0, 6, 1400, 3, 1, 1, 1);
    scr19_ItemCreate(22, scrString("item_mallet"), 1, 1, 15, 15, 0, 6, 250);
    scr19_ItemCreate(23, scrString("item_sledge"), 1, 1, 30, 15, 0, 6, 1400, 3, 3);
    scr19_ItemCreate(24, scrString("item_mallet"), 1, 2, 15, 15, 0, 6, 250);
    scr19_ItemCreate(25, scrString("item_sledge"), 1, 2, 30, 15, 0, 6, 1400, 3, 1, 5, 1);
    scr19_ItemCreate(26, scrString("item_parasite"), 1, 0, 25, 15, 0, 1, -1);
    scr19_ItemCreate(40, scrString("item_lid"), 2, 0, 15, 20, 0, 6, 150);
    scr19_ItemCreate(41, scrString("item_buckler"), 2, 0, 25, 20, 0, 6, 800, 0, 1, 1, 2);
    scr19_ItemCreate(42, scrString("item_tower"), 2, 0, 35, 20, 0, 6, 4000, 1, 4);
    scr19_ItemCreate(43, scrString("item_lid"), 2, 1, 15, 20, 0, 6, 150);
    scr19_ItemCreate(44, scrString("item_buckler"), 2, 1, 25, 20, 0, 6, 800, 0, 1, 2, 2);
    scr19_ItemCreate(45, scrString("item_tower"), 2, 1, 35, 20, 0, 6, 4000, 3, 2);
    scr19_ItemCreate(46, scrString("item_lid"), 2, 2, 15, 20, 0, 6, 150);
    scr19_ItemCreate(47, scrString("item_buckler"), 2, 2, 25, 20, 0, 6, 800, 0, 1, 4, 2);
    scr19_ItemCreate(48, scrString("item_tower"), 2, 2, 35, 20, 0, 6, 4000, 5, 2);
    scr19_ItemCreate(49, scrString("item_thorn"), 2, 1, 25, 10, 0, 1, -1);
    scr19_ItemCreate(60, scrString("item_small_potion"), 3, -1, 50, 4, 0, 6, 200);
    scr19_ItemCreate(61, scrString("item_medium_potion"), 3, -1, 50, 8, 0, 6, 1000, 0, 3);
    scr19_ItemCreate(62, scrString("item_large_potion"), 3, -1, 50, 12, 0, 1, -1);
    scr19_ItemCreate(63, scrString("item_holy_potion"), 3, -1, 250, 8, 0, 1, 2000, 7, 1);
    scr19_ItemCreate(64, scrString("item_evil_potion"), 3, -1, 100, 4, 0, 6, 400);
    scr19_ItemCreate(65, scrString("item_egg"), 3, -1, -1, 1, 0, 6, 400, 3, 1);
    scr19_ItemCreate(80, scrString("item_bomb"), 4, -1, 200, 1, 0, 1, 500, 4, 1);
    scr19_ItemCreate(81, scrString("item_mist_orb"), 4, -1, -1, 3, 0, 1, 1000, 6, 1);
    scr19_ItemCreate(82, scrString("item_flippers"), 4, -1, -1, -1, 0, 1, -1);
    scr19_ItemCreate(83, scrString("item_godblood"), 4, -1, -1, -1, 0, 1, 800);
}
