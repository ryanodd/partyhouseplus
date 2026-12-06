if (subState == 0)
{
    subState = 1;
    hp = 1;
    timer = 0;
    exitTimer = 0;
    exitDoor = -4;
    oxygen = OXYGEN_MAX;
    myLives++;
    checkPointID = -4;
    metaTrigger = false;
    playerIndicator = 0;
    playerIndicatorTimer = 0;
    hasSpawned = false;
    topY = 256 * (lvl - 1);
    botY = (256 * lvl) - 32;
    set_view(0, topY);
    
    for (var i = 0; i < array_length(objList); i++)
        instance_activate_object(objList[i]);
    
    checkPointScroll = false;
    
    with (o29_Checkpoint)
    {
        if (y >= other.topY && y <= other.botY)
        {
            other.checkPointScroll = true;
            
            if (x <= 384)
            {
                triggered = true;
                other.checkPointID = id;
            }
        }
    }
    
    if (!checkPointScroll)
        instance_create(camera_get_view_x(view_get_camera(0)) + 8, topY, o29_MotherShip);
    
    with (o29_Block)
    {
        if (other.lvl <= 11)
            sprite_index = s29_Block4;
        
        if (other.lvl <= 9)
            sprite_index = s29_Block3;
        
        if (other.lvl <= 7)
            sprite_index = s29_Block2;
        
        if (other.lvl <= 4)
            sprite_index = s29_Block1;
    }
    
    with (o29_SmallBlock)
    {
        if (other.lvl <= 11)
            sprite_index = s29_SmallBlock4;
        
        if (other.lvl <= 9)
            sprite_index = s29_SmallBlock3;
        
        if (other.lvl <= 7)
            sprite_index = s29_SmallBlock2;
        
        if (other.lvl <= 4)
            sprite_index = s29_SmallBlock1;
    }
    
    with (o29_Nest)
    {
        if (other.lvl <= 11)
            image_index = 9;
        
        if (other.lvl <= 9)
            image_index = 6;
        
        if (other.lvl <= 7)
            image_index = 3;
        
        if (other.lvl <= 4)
            image_index = 0;
        
        imageIndexBase = image_index;
    }
    
    with (o29_Fireballer)
    {
        if (other.lvl <= 4)
            image_index = 0;
        else if (other.lvl <= 7)
            image_index = 0;
        else if (other.lvl <= 9)
            image_index = 2;
        else
            image_index = 4;
        
        imageIndexBase = image_index;
    }
    
    tile_layer_delete(1000);
    var tileWidth = 250;
    var cloudStart, bgStart;
    
    if (lvl == 10)
    {
        bgStart = 192;
        cloudStart = 128;
    }
    else if (lvl == 8 || lvl == 9)
    {
        bgStart = 128;
        cloudStart = 112;
    }
    else if (lvl == 5 || lvl == 6 || lvl == 7)
    {
        bgStart = 64;
        cloudStart = 96;
    }
    else
    {
        bgStart = 0;
        cloudStart = 80;
    }
    
    var cloudIndex = 0;
    
    for (var i = 0; i < tileWidth; i++)
        tile_add(bg29_Sacrifice, 16 + ((cloudIndex++ % 14) * 16), cloudStart, 16, 16, i * 16, topY, 1000);
    
    cloudIndex = 16;
    
    for (var i = 0; i < tileWidth; i++)
        tile_add(bg29_Sacrifice, 16 + ((cloudIndex++ % 14) * 16), cloudStart, 16, 16, i * 16, topY + 16, 1000);
    
    cloudIndex = 7;
    
    for (var i = 0; i < tileWidth; i++)
        tile_add(bg29_Sacrifice, 16 + ((cloudIndex++ % 14) * 16), cloudStart, 16, 16, i * 16, topY + 32, 1000);
    
    for (var i = 0; i < tileWidth; i++)
        tile_add(bg29_Sacrifice, 16, cloudStart, 16, 16, i * 16, topY + 48, 1000);
    
    for (var i = 0; i < tileWidth; i++)
        tile_add(bg29_Sacrifice, 16, cloudStart, 16, 16, i * 16, topY + 64, 1000);
    
    rng_seed(4461 + lvl);
    
    for (var i = 0; i < tileWidth; i++)
        tile_add(bg29_Sacrifice, 16 + bgStart + (scrIRandomRange(0, 3) * 16), 16, 16, 16, i * 16, topY + 80, 1000);
    
    for (var i = 0; i < tileWidth; i++)
        tile_add(bg29_Sacrifice, 16 + bgStart + (scrIRandomRange(0, 3) * 16), 32, 16, 16, i * 16, topY + 96, 1000);
    
    for (var i = 0; i < tileWidth; i++)
    {
        for (var j = 0; j < 7; j++)
            tile_add(bg29_Sacrifice, 16 + bgStart + (scrIRandomRange(0, 3) * 16), 48, 16, 16, i * 16, topY + 112 + (16 * j), 1000);
    }
    
    if (lvl == 11)
    {
        tileWidth = 40;
        bgStart = 192;
        cloudStart = 128;
        cloudIndex = 0;
        
        for (var i = 0; i < tileWidth; i++)
            tile_add(bg29_Sacrifice, 16 + ((cloudIndex++ % 14) * 16), cloudStart, 16, 16, i * 16, topY, 900);
        
        cloudIndex = 16;
        
        for (var i = 0; i < tileWidth; i++)
            tile_add(bg29_Sacrifice, 16 + ((cloudIndex++ % 14) * 16), cloudStart, 16, 16, i * 16, topY + 16, 900);
        
        cloudIndex = 7;
        
        for (var i = 0; i < tileWidth; i++)
            tile_add(bg29_Sacrifice, 16 + ((cloudIndex++ % 14) * 16), cloudStart, 16, 16, i * 16, topY + 32, 900);
        
        for (var i = 0; i < tileWidth; i++)
            tile_add(bg29_Sacrifice, 16, cloudStart, 16, 16, i * 16, topY + 48, 900);
        
        for (var i = 0; i < tileWidth; i++)
            tile_add(bg29_Sacrifice, 16, cloudStart, 16, 16, i * 16, topY + 64, 900);
        
        rng_seed(4461 + lvl);
        
        for (var i = 0; i < tileWidth; i++)
            tile_add(bg29_Sacrifice, 16 + bgStart + (scrIRandomRange(0, 3) * 16), 16, 16, 16, i * 16, topY + 80, 900);
        
        for (var i = 0; i < tileWidth; i++)
            tile_add(bg29_Sacrifice, 16 + bgStart + (scrIRandomRange(0, 3) * 16), 32, 16, 16, i * 16, topY + 96, 900);
    }
}
else if (subState == 1)
{
    if (lvl <= 4)
        scrBGM(bgm29_stingStageA, false);
    else if (lvl <= 7)
        scrBGM(bgm29_stingStageB, false);
    else if (lvl <= 9)
        scrBGM(bgm29_stingStageC, false);
    else if (lvl <= 11)
        scrBGM(bgm29_stingStageD, false);
    
    if (lvl <= 9)
        tBgmStart = 300;
    
    for (var i = 0; i < array_length(objList); i++)
    {
        with (objList[i])
        {
            if (bbox_left >= 0 && bboxRight() <= room_width && (bboxBottom() < ((other.lvl - 1) * 256) || bbox_top > (((other.lvl - 1) * 256) + 215)) && object_index != o29_WaterBodyEmpty)
                instance_destroy();
        }
    }
    
    for (var i = 0; i < room_width; i += 16)
    {
        if (collision_rectangle(i, topY, i + 15, topY + 15, oJPlat___Wall, false, true))
            instance_create(i, topY - 128, o29_CeilingStopper);
    }
    
    futureState = STATE_LEVEL_PLAY;
}
