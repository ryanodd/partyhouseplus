visible = false;
instance_create(x, y, o41_Platform192);
instance_create(x + 96, y + 80, o41_DoorMicroRoomE);

for (var i = 0; i < 12; i++)
{
    for (var j = 0; j < 6; j++)
    {
        if (i == 0 && j == 0)
            tile_add(bg41_Paul, 112, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i >= 1 && i <= 10 && j == 0)
            tile_add(bg41_Paul, 128, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i == 11 && j == 0)
            tile_add(bg41_Paul, 144, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i == 0 && j == 0)
            tile_add(bg41_Paul, 112, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i >= 1 && i <= 10 && j == 0)
            tile_add(bg41_Paul, 128, 400, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i == 0 && j >= 1 && j <= 5)
            tile_add(bg41_Paul, 112, 416, 16, 16, x + (16 * i), y + (16 * j), 1000);
        
        if (i >= 1 && i <= 10 && j >= 1 && j <= 5)
        {
            if (i == 2 && j == 2)
                tile_add(bg41_Paul, 160, 480, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 2 && j == 3)
                tile_add(bg41_Paul, 160, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 9 && j == 2)
                tile_add(bg41_Paul, 176, 480, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 9 && j == 3)
                tile_add(bg41_Paul, 176, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 5 && j == 4)
                tile_add(bg41_Paul, 160, 480, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 5 && j == 5)
                tile_add(bg41_Paul, 160, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 6 && j == 4)
                tile_add(bg41_Paul, 176, 480, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 6 && j == 5)
                tile_add(bg41_Paul, 176, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 6 && j == 1)
                tile_add(bg41_Paul, 112, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 3 && j == 2)
                tile_add(bg41_Paul, 112, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 8 && j == 4)
                tile_add(bg41_Paul, 112, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else if (i == 2 && j == 5)
                tile_add(bg41_Paul, 112, 496, 16, 16, x + (16 * i), y + (16 * j), 1000);
            else
                tile_add(bg41_Paul, 128, 416, 16, 16, x + (16 * i), y + (16 * j), 1000);
        }
        
        if (i == 11 && j >= 1 && j <= 5)
            tile_add(bg41_Paul, 144, 416, 16, 16, x + (16 * i), y + (16 * j), 1000);
    }
}
