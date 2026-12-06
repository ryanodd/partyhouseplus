visible = false;
depth = 100;
instance_create(x, y - 24, o41_WallWider);
instance_create(x, y + 96, o41_WallWider);
instance_create(x - 24, y, o41_Wall128);
instance_create(x + 184, y, o41_Wall128);
instance_create(x + 96, y + 80, o41_DoorMicroRoomE);

for (var i = 0; i < 12; i++)
{
    for (var j = 0; j < 6; j++)
    {
        if (i == 0 && j == 0)
            tile_add(bg41_Paul, 320, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i >= 1 && i <= 10 && j == 0)
            tile_add(bg41_Paul, 336, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i == 11 && j == 0)
            tile_add(bg41_Paul, 352, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i == 0 && j == 0)
            tile_add(bg41_Paul, 320, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i >= 1 && i <= 10 && j == 0)
            tile_add(bg41_Paul, 336, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i == 0 && j >= 1 && j <= 5)
            tile_add(bg41_Paul, 320, 416, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i >= 1 && i <= 10 && j >= 1 && j <= 5)
        {
            if (i == 2 && j == 2)
                tile_add(bg41_Paul2, 240, 48, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 2 && j == 3)
                tile_add(bg41_Paul2, 240, 64, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 9 && j == 2)
                tile_add(bg41_Paul2, 240, 48, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 9 && j == 3)
                tile_add(bg41_Paul2, 240, 64, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 5 && j == 4)
                tile_add(bg41_Paul2, 208, 48, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 5 && j == 5)
                tile_add(bg41_Paul2, 208, 64, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 6 && j == 4)
                tile_add(bg41_Paul2, 224, 48, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 6 && j == 5)
                tile_add(bg41_Paul2, 224, 64, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else
                tile_add(bg41_Paul, 336, 416, 16, 16, x + (16 * i), y + (16 * j), 1000);
        }
        
        if (i == 11 && j >= 1 && j <= 5)
            tile_add(bg41_Paul, 352, 416, 16, 16, x + (16 * i), y + (16 * j), 1000);
    }
}
