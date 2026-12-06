scr21_ClearObjects();
endCondition = false;
windDirection = 0;
windTimer = 0;
windIndex = 0;
windChanges = false;
var theme = 1;
percent = 0;
targetPercent = 0;
shells = 10;
targetShells = shells;

if (global.cheatID == 1)
    targetShells = 30;

platDestroyTimer = 0;
windTheme = 0;
psychedelicClouds = false;
bgTileSet = 0;
bgTileSetOld = -1;
journeyTimer = 0;
waldorf = -4;
waldorf2 = -4;
scrResetSpeedRun();

if (numPlayers == 1)
{
    LEVEL_BOTTOM = room_height + 32;
    windChanges[0][0] = 45;
    windChanges[0][1] = -1;
    windChanges[1][0] = 56;
    windChanges[1][1] = scrChoose(-1, 1);
    windChanges[2][0] = 67;
    windChanges[2][1] = 0;
    windChanges[3][0] = 78;
    windChanges[3][1] = scrChoose(-1, 1);
    windChanges[4][0] = 87;
    windChanges[4][1] = scrChoose(-1, 1);
    windChanges[5][0] = 97;
    windChanges[5][1] = scrChoose(-1, 1);
    windChanges[5][0] = 100;
    windChanges[5][1] = 0;
    
    for (var i = -64; i < (room_width + 64); i += 64)
        instance_create(i, -16, o21_Ceiling);
    
    for (var i = 0; i <= room_height; i += 128)
    {
        instance_create(-16, i, o21_Boundary);
        instance_create(room_width, i, o21_Boundary);
    }
    
    LEVEL_START_PAD = 384;
    LEVEL_END_PAD = 96;
    LEVEL_TOP_PAD = 192;
    SUB_ROOM_WIDTH = 192;
    SUB_ROOM_HEIGHT = 96;
    var numXrooms = floor((room_width - LEVEL_START_PAD - LEVEL_END_PAD) / SUB_ROOM_WIDTH);
    
    for (var i = 0; i < numXrooms; i++)
    {
        for (var j = 0; j <= 3; j++)
        {
            var rX = (i * SUB_ROOM_WIDTH) + LEVEL_START_PAD;
            var rY = (j * SUB_ROOM_HEIGHT) + LEVEL_TOP_PAD;
            var subRoom;
            
            if (i == 0 && j == 3)
            {
                subRoom = scr21_MakeSubRoom(STARTING);
                debug = subRoom;
            }
            else if (i == (numXrooms - 1) && j == 0)
            {
                subRoom = scr21_MakeSubRoom(ENDING);
            }
            else if (i <= 1)
            {
                subRoom = scr21_MakeSubRoom(SUPER_EASY);
            }
            else
            {
                HEIGHT_EFFECT = 30;
                DISTANCE_EFFECT = 100 - HEIGHT_EFFECT;
                var hardChance;
                
                if (j == 0)
                    hardChance = HEIGHT_EFFECT;
                else if (j == 1)
                    hardChance = HEIGHT_EFFECT * (2/3);
                else if (j == 2)
                    hardChance = HEIGHT_EFFECT * (1/3);
                else if (j == 3)
                    hardChance = 0;
                
                var percentDistance = i / (numXrooms - 1);
                hardChance += (DISTANCE_EFFECT * percentDistance);
                var roll = scrIRandomRange(1, 100);
                
                if (i <= 3)
                    roll = 100;
                
                var type;
                
                if (roll <= hardChance)
                    type = HARD;
                else
                    type = EASY;
                
                RARE_CHANCE = 10;
                roll = scrIRandomRange(1, 100);
                
                if (roll <= RARE_CHANCE)
                    type = RARE;
                
                subRoom = scr21_MakeSubRoom(type);
            }
            
            for (var k = 0; k < 72; k++)
            {
                var obj = string_char_at(subRoom, k + 1);
                var xShift = (k - (floor(k / 12) * 12)) * 16;
                var yShift = floor(k / 12) * 16;
                
                if (obj == "O" || obj == "@")
                {
                    var block = instance_create(rX + xShift, rY + yShift, o21_Block);
                    
                    if (verify(block))
                    {
                        if (obj == "@")
                            block.essential = true;
                        
                        block.image_index = 0;
                        
                        if (i >= (numXrooms * 0.1111111111111111))
                            block.image_index = scrIRandomRange(0, 1);
                        
                        if (i >= (numXrooms * 0.2222222222222222))
                            block.image_index = 1;
                        
                        if (i >= (numXrooms * (1/3)))
                            block.image_index = scrIRandomRange(1, 2);
                        
                        if (i >= (numXrooms * 0.4444444444444444))
                            block.image_index = 2;
                        
                        if (i >= (numXrooms * 0.5555555555555556))
                            block.image_index = scrIRandomRange(2, 3);
                        
                        if (i >= (numXrooms * (2/3)))
                            block.image_index = 3;
                        
                        if (i >= (numXrooms * 0.7777777777777778))
                            block.image_index = scrIRandomRange(3, 4);
                        
                        if (i >= (numXrooms * 0.8888888888888888))
                            block.image_index = 4;
                        
                        if (block.image_index == 4)
                            block.image_index = scrChoose(4, 5, 6);
                    }
                }
                
                if (obj == "=" || obj == ">" || obj == "+")
                {
                    var plat;
                    
                    if (obj == "=" || obj == "+")
                        plat = instance_create(rX + xShift, rY + yShift, o21_Platform);
                    else if (obj == ">")
                        plat = instance_create(rX + xShift, rY + yShift, o21_PlatformMoving);
                    
                    if (verify(plat))
                    {
                        if (obj == "+")
                            plat.essential = true;
                        
                        plat.image_index = 0;
                        
                        if (i >= (numXrooms * 0.1111111111111111))
                            plat.image_index = scrIRandomRange(0, 1);
                        
                        if (i >= (numXrooms * 0.2222222222222222))
                            plat.image_index = 1;
                        
                        if (i >= (numXrooms * (1/3)))
                            plat.image_index = scrIRandomRange(1, 2);
                        
                        if (i >= (numXrooms * 0.4444444444444444))
                            plat.image_index = 2;
                        
                        if (i >= (numXrooms * 0.5555555555555556))
                            plat.image_index = scrIRandomRange(2, 3);
                        
                        if (i >= (numXrooms * (2/3)))
                            plat.image_index = 3;
                        
                        if (i >= (numXrooms * 0.7777777777777778))
                            plat.image_index = scrIRandomRange(3, 4);
                        
                        if (i >= (numXrooms * 0.8888888888888888))
                            plat.image_index = 4;
                    }
                    
                    k++;
                }
                
                if (obj == "-")
                {
                    var plat = instance_create(rX + xShift, rY + yShift, o21_PlatformDisintegrating);
                    k++;
                }
                
                if (obj == "P")
                    instance_create(rX + xShift + 8, (rY + yShift) - 16, o21_Pig);
                
                if (obj == "W")
                {
                    waldorf = instance_create(rX + xShift + 8, rY + yShift, o21_Waldorf);
                    
                    with (waldorf)
                    {
                        flapEnergy = STARTING_FLAP_ENERGY_1P;
                        MAX_FLAP_ENERGY = MAX_FLAP_ENERGY_1P;
                        disableWaldorf = true;
                        holdSprite = sprite_index;
                        holdFrame = 0;
                        holdFace = RIGHT;
                        holdX = x;
                        holdY = y;
                        
                        with (aimerID)
                            visible = false;
                    }
                }
                
                if (obj == "X")
                    instance_create(rX + xShift, (rY + yShift) - 16, o21_Exit);
            }
            
            with (o21_Platform)
            {
                repeat (8)
                {
                    var objAbove = collision_rectangle(bbox_left - 8, bbox_top - 31, bbox_right + 8, bbox_top - 1, o21_Platform, 0, 1);
                    
                    with (objAbove)
                    {
                        if (!essential)
                            instance_destroy();
                    }
                    
                    objAbove = collision_rectangle(bbox_left - 8, bbox_top - 31, bbox_right + 8, bbox_top - 1, o21_PlatformDisintegrating, 0, 1);
                    
                    with (objAbove)
                    {
                        if (!essential)
                            instance_destroy();
                    }
                    
                    objAbove = collision_rectangle(bbox_left - 8, bbox_top - 31, bbox_right + 8, bbox_top - 1, o21_Block, 0, 1);
                    
                    with (objAbove)
                    {
                        if (!essential)
                            instance_destroy();
                    }
                }
            }
            
            with (o21_PlatformDisintegrating)
            {
                repeat (4)
                {
                    var objAbove = collision_rectangle(bbox_left, bbox_top - 31, bbox_right, bbox_top - 1, o21_Platform, 0, 1);
                    
                    with (objAbove)
                    {
                        if (!essential)
                            instance_destroy();
                    }
                    
                    objAbove = collision_rectangle(bbox_left, bbox_top - 31, bbox_right, bbox_top - 1, o21_PlatformDisintegrating, 0, 1);
                    
                    with (objAbove)
                    {
                        if (!essential)
                            instance_destroy();
                    }
                    
                    objAbove = collision_rectangle(bbox_left, bbox_top - 31, bbox_right, bbox_top - 1, o21_Block, 0, 1);
                    
                    with (objAbove)
                    {
                        if (!essential)
                            instance_destroy();
                    }
                }
            }
        }
    }
    
    var sectionSize = 1280;
    var numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        var newObj = -4;
        var loopEscape = 0;
        var leftBoundary = i * sectionSize;
        var rightBoundary = (i * sectionSize) + sectionSize;
        
        do
        {
            var plat = instance_find(o21_Platform, scrIRandomRange(0, instance_number(o21_Platform) - 1));
            
            with (plat)
            {
                if (x >= leftBoundary && x <= rightBoundary && !collision_rectangle(bbox_left, bbox_top - 64, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 64, bbox_right, bbox_top - 1, oJPlat____Floor, 0, 1))
                    newObj = instance_create(x, y - 32, o21_Lighthouse);
            }
            
            repeat (3)
            {
                if (!verify(newObj))
                {
                    var block = instance_find(o21_Block, scrIRandomRange(0, instance_number(o21_Block) - 1));
                    
                    with (block)
                    {
                        if (x >= leftBoundary && x <= rightBoundary && !collision_rectangle(bbox_left, bbox_top - 64, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 64, bbox_right + 15, bbox_top - 1, oJPlat____Floor, 0, 1) && collision_rectangle(bbox_right + 1, bbox_top, bbox_right + 8, bbox_bottom, o21_Block, 0, 1))
                            newObj = instance_create(x, y - 32, o21_Lighthouse);
                    }
                }
            }
            
            loopEscape++;
        }
        until (verify(newObj) || loopEscape >= 9999);
    }
    
    sectionSize = 1920;
    numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        if (i == 1 || i == 3)
        {
            var newObj = -4;
            var loopEscape = 0;
            var leftBoundary = i * sectionSize;
            var rightBoundary = (i * sectionSize) + sectionSize;
            
            do
            {
                var plat = instance_find(o21_Platform, scrIRandomRange(0, instance_number(o21_Platform) - 1));
                
                with (plat)
                {
                    if (x >= leftBoundary && x <= rightBoundary && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, oJPlat____Floor, 0, 1))
                        newObj = instance_create(x, y - 32, o21_TreasureChest);
                }
                
                repeat (3)
                {
                    if (!verify(newObj))
                    {
                        var block = instance_find(o21_Block, scrIRandomRange(0, instance_number(o21_Block) - 1));
                        
                        with (block)
                        {
                            if (x >= leftBoundary && x <= rightBoundary && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right + 15, bbox_top - 1, oJPlat____Floor, 0, 1) && collision_rectangle(bbox_right + 1, bbox_top, bbox_right + 8, bbox_bottom, o21_Block, 0, 1))
                                newObj = instance_create(x, y - 32, o21_TreasureChest);
                        }
                    }
                }
                
                loopEscape++;
            }
            until (verify(newObj) || loopEscape >= 9999);
        }
    }
    
    sectionSize = 1920;
    numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        var newObj = -4;
        var loopEscape = 0;
        var leftBoundary = i * sectionSize;
        var rightBoundary = (i * sectionSize) + sectionSize;
        
        do
        {
            var plat = instance_find(o21_Platform, scrIRandomRange(0, instance_number(o21_Platform) - 1));
            
            with (plat)
            {
                if (x >= leftBoundary && x <= rightBoundary && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right + 31, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right + 31, bbox_top - 1, oJPlat____Floor, 0, 1))
                {
                    repeat (2)
                    {
                        var neighbor = collision_rectangle(bbox_right + 1, bbox_top, bbox_right + 31, bbox_bottom, oJPlat____Floor, 0, 1);
                        
                        with (neighbor)
                            instance_destroy();
                    }
                    
                    newObj = instance_create(x, y - 32, o21_Provisions);
                    var newPlat = instance_create(x + 32, y, o21_Platform);
                    
                    with (newPlat)
                        image_index = other.image_index;
                    
                    instance_create(x + 32, y - 32, o21_Penguin);
                }
            }
            
            loopEscape++;
        }
        until (verify(newObj) || loopEscape >= 9999);
    }
    
    repeat (5)
    {
        var newObj = -4;
        var loopEscape = 0;
        
        do
        {
            var plat = instance_find(o21_Platform, scrIRandomRange(0, instance_number(o21_Platform) - 1));
            
            with (plat)
            {
                if (!collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21_Penguin, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, oJPlat____Floor, 0, 1) && x >= (other.LEVEL_START_PAD * 2))
                    newObj = instance_create(x, y - 32, o21_Weathervane);
            }
            
            repeat (3)
            {
                if (!verify(newObj))
                {
                    var block = instance_find(o21_Block, scrIRandomRange(0, instance_number(o21_Block) - 1));
                    
                    with (block)
                    {
                        if (!collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21_Penguin, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right + 15, bbox_top - 1, oJPlat____Floor, 0, 1) && collision_rectangle(bbox_right + 1, bbox_top, bbox_right + 8, bbox_bottom, o21_Block, 0, 1) && x >= (other.LEVEL_START_PAD * 2))
                            newObj = instance_create(x, y - 32, o21_Weathervane);
                    }
                }
            }
            
            loopEscape++;
        }
        until (verify(newObj) || loopEscape >= 9999);
    }
    
    repeat (4)
    {
        var newObj = -4;
        var loopEscape = 0;
        
        do
        {
            var plat = instance_find(o21_Platform, scrIRandomRange(0, instance_number(o21_Platform) - 1));
            
            with (plat)
            {
                if (!collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21_Penguin, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, oJPlat____Floor, 0, 1))
                    newObj = instance_create(x, y - 32, o21_Sign);
            }
            
            repeat (3)
            {
                if (!verify(newObj))
                {
                    var block = instance_find(o21_Block, scrIRandomRange(0, instance_number(o21_Block) - 1));
                    
                    with (block)
                    {
                        if (!collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right, bbox_top - 1, o21_Penguin, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 32, bbox_right + 15, bbox_top - 1, oJPlat____Floor, 0, 1) && collision_rectangle(bbox_right + 1, bbox_top, bbox_right + 8, bbox_bottom, o21_Block, 0, 1))
                            newObj = instance_create(x, y - 32, o21_Sign);
                    }
                }
            }
            
            loopEscape++;
        }
        until (verify(newObj) || loopEscape >= 9999);
    }
    
    sectionSize = 384;
    numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        var newObj = -4;
        var loopEscape = 0;
        var leftBoundary = i * sectionSize;
        var rightBoundary = (i * sectionSize) + sectionSize;
        
        do
        {
            var plat = instance_find(o21_Platform, scrIRandomRange(0, instance_number(o21_Platform) - 1));
            
            with (plat)
            {
                if (x >= leftBoundary && x <= rightBoundary && !collision_rectangle(bbox_left, bbox_top - 64, bbox_right, bbox_top - 1, o21__POI, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 64, bbox_right, bbox_top - 1, o21_Penguin, 0, 1) && !collision_rectangle(bbox_left, bbox_top - 64, bbox_right, bbox_top - 1, oJPlat____Floor, 0, 1))
                {
                    newObj = instance_create(x, y - 64, o21_Tree);
                    
                    with (newObj)
                        image_index = other.image_index;
                }
            }
            
            loopEscape++;
        }
        until (verify(newObj) || loopEscape >= 999);
    }
    
    sectionSize = 384;
    numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        var sX = (i * sectionSize) + LEVEL_START_PAD;
        var sY = 192;
        var roll = scrIRandomRange(1, 10);
        var low;
        
        if (roll <= 6)
            low = true;
        else
            low = false;
        
        createObj = true;
        
        if (i >= (numSections / 3))
        {
            if ((i % 3) == 0)
                createObj = false;
        }
        
        if (i >= (numSections * (2/3)))
        {
            if ((i % 2) == 0)
                createObj = false;
        }
        
        if (createObj)
        {
            var xShift = scrIRandomRange(0, 352);
            var yShift;
            
            if (low)
                yShift = scrIRandomRange(6, 10) * 32;
            else
                yShift = scrIRandomRange(0, 5) * 32;
            
            var newObj = instance_create(sX + xShift, sY + yShift, o21_Fish);
            
            with (newObj)
            {
                while (collision_rectangle(x, y, x + 31, y + 31, oJPlat____Floor, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21__POI, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21_Puffin, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21_Penguin, 0, 0) || collision_rectangle(x - 96, y - 964, x + 127, y + 127, o21_Waldorf, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21__FloatingObj, 0, 1))
                    y--;
                
                startY = y;
            }
        }
    }
    
    sectionSize = 384;
    numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        var sX = (i * sectionSize) + LEVEL_START_PAD;
        var sY = 192;
        var roll = scrIRandomRange(1, 10);
        var low;
        
        if (roll <= 6)
            low = true;
        else
            low = false;
        
        var xShift = scrIRandomRange(0, 352);
        var yShift;
        
        if (low)
            yShift = scrIRandomRange(6, 10) * 32;
        else
            yShift = scrIRandomRange(0, 5) * 32;
        
        var newObj = instance_create(sX + xShift, sY + yShift, o21_Shell);
        
        with (newObj)
        {
            while (collision_rectangle(x - 16, y - 16, x + 31, y + 31, oJPlat____Floor, 0, 0) || collision_rectangle(x - 16, y - 16, x + 31, y + 31, o21__POI, 0, 0) || collision_rectangle(x - 16, y - 16, x + 31, y + 31, o21_Puffin, 0, 0) || collision_rectangle(x - 16, y - 16, x + 31, y + 31, o21_Penguin, 0, 0) || collision_rectangle(x - 96, y - 964, x + 127, y + 127, o21_Waldorf, 0, 0) || collision_rectangle(x - 16, y - 16, x + 31, y + 31, o21__FloatingObj, 0, 1))
                y--;
            
            startY = y;
        }
    }
    
    sectionSize = 1920;
    numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        var sX = (i * sectionSize) + LEVEL_START_PAD;
        var sY = 192;
        var roll = scrIRandomRange(1, 10);
        var low;
        
        if (roll <= 6)
            low = true;
        else
            low = false;
        
        var xShift = scrIRandomRange(0, sectionSize);
        xShift = scrQuantize(xShift, 32);
        var yShift;
        
        if (low)
            yShift = scrIRandomRange(6, 10) * 32;
        else
            yShift = scrIRandomRange(0, 5) * 32;
        
        var newObj = instance_create(sX + xShift, sY + yShift, o21_ShellBig);
        
        with (newObj)
        {
            while (collision_rectangle(x, y, x + 31, y + 31, oJPlat____Floor, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21__POI, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21_Puffin, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21_Penguin, 0, 0) || collision_rectangle(x - 96, y - 964, x + 127, y + 127, o21_Waldorf, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21__FloatingObj, 0, 1))
                y--;
            
            startY = y;
        }
    }
    
    sectionSize = 1920;
    numSections = (room_width - LEVEL_START_PAD - LEVEL_END_PAD) / sectionSize;
    
    for (var i = 0; i < numSections; i++)
    {
        if (i == 0 || i == 2)
        {
            var sX = (i * sectionSize) + LEVEL_START_PAD;
            var sY = 192;
            var reps = 0;
            var distToChest, xShift, yShift;
            
            do
            {
                var roll = scrIRandomRange(1, 10);
                var low;
                
                if (roll <= 6)
                    low = true;
                else
                    low = false;
                
                if (i == 2)
                    xShift = scrIRandomRange(0, sectionSize);
                else if (i == 0)
                    xShift = scrIRandomRange(768, sectionSize);
                
                xShift = scrQuantize(xShift, 32);
                
                if (low)
                    yShift = scrIRandomRange(6, 10) * 32;
                else
                    yShift = scrIRandomRange(0, 5) * 32;
                
                distToChest = 999999;
                
                with (o21_TreasureChest)
                {
                    var dist = point_distance(x, y, sX + xShift, sY + yShift);
                    
                    if (dist < distToChest)
                        distToChest = dist;
                }
                
                reps++;
            }
            until (distToChest >= 450 || reps >= 200);
            
            var newObj = instance_create(sX + xShift, sY + yShift, o21_Key);
            
            with (newObj)
            {
                while (collision_rectangle(x, y, x + 31, y + 31, oJPlat____Floor, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21__POI, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21_Puffin, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21_Penguin, 0, 0) || collision_rectangle(x - 96, y - 964, x + 127, y + 127, o21_Waldorf, 0, 0) || collision_rectangle(x, y, x + 31, y + 31, o21__FloatingObj, 0, 1))
                    y--;
                
                startY = y;
            }
        }
    }
    
    if (verify(waldorf) && verify(o21_Camera))
    {
        o21_Camera.x = 200;
        o21_Camera.y = waldorf.y;
    }
}
else if (numPlayers == 2)
{
    var vShift = scrChoose(0, 376);
    LEVEL_BOTTOM = vShift + 250;
    
    if (currRound == 1 && numRounds > 1)
    {
        theme = 0;
        bgTileSet = 0;
    }
    else
    {
        theme = scrIRandomRange(0, 4);
        bgTileSet = scrIRandomRange(0, 3);
    }
    
    windTheme = theme;
    
    for (var i = -64; i < 448; i += 64)
        var block = instance_create(i, -16 + vShift, o21_Ceiling);
    
    repeat (2)
    {
        for (var i = 0; i <= 1; i++)
        {
            for (var j = 0; j <= 1; j++)
            {
                var duplicatePlat, xPlat, yPlat;
                
                do
                {
                    duplicatePlat = false;
                    xPlat = (scrIRandomRange(0, 5) * 32) + (i * 192);
                    yPlat = (scrIRandomRange(0, 1) * 32) + (j * 96) + 72 + vShift;
                    
                    with (o21_Platform)
                    {
                        if (x == xPlat && y == yPlat)
                            duplicatePlat = true;
                    }
                }
                until (!duplicatePlat);
                
                plat = instance_create(xPlat, yPlat, o21_Platform);
                
                with (plat)
                    image_index = theme;
            }
        }
    }
    
    var yStart = (scrIRandomRange(0, 3) * 32) + 72 + vShift;
    var plat = instance_create(64, yStart, o21_Platform);
    
    with (plat)
        image_index = theme;
    
    waldorf = instance_create(80, yStart - 16, o21_Waldorf);
    
    with (waldorf)
    {
        controller = 0;
        flapEnergy = STARTING_FLAP_ENERGY_2P;
        MAX_FLAP_ENERGY = MAX_FLAP_ENERGY_2P;
    }
    
    yStart = (scrIRandomRange(0, 3) * 32) + 72 + vShift;
    plat = instance_create(320, yStart, o21_Platform);
    
    with (plat)
        image_index = theme;
    
    waldorf2 = instance_create(336, yStart - 16, o21_Waldorf);
    
    with (waldorf2)
    {
        controller = 1;
        flapEnergy = STARTING_FLAP_ENERGY_2P;
        MAX_FLAP_ENERGY = MAX_FLAP_ENERGY_2P;
        aimerAngle = 180;
        faceDirection = -1;
    }
    
    if (scrIRandomRange(1, 3) == 1 && (currRound > 1 || currRound == numRounds))
    {
        do
        {
            plat = instance_find(o21_Platform, scrIRandomRange(0, instance_number(o21_Platform) - 1));
            
            if (!verify(plat))
                break;
        }
        until (!collision_rectangle(plat.bbox_left, plat.bbox_top - 32, plat.bbox_right, plat.bbox_top - 1, o21_Waldorf, 0, 1) && !collision_rectangle(plat.bbox_left, plat.bbox_top - 32, plat.bbox_right, plat.bbox_top - 1, o21_Platform, 0, 1));
        
        if (verify(plat))
            instance_create(plat.x, plat.y - 32, o21_Weathervane);
    }
    
    if (verify(o21_Camera))
    {
        o21_Camera.x = 0;
        o21_Camera.y = vShift + 116;
    }
}

if (numPlayers == 1)
{
    for (var i = 192; i < room_width; i += 384)
    {
        var squidY = scrChoose(8, 16, 24, 32, 40, 48, 56, 64, 72, 80, 88, 96, 104, 112, 120, 128);
        instance_create(i, squidY, o21_Squid);
    }
}

if (verify(o21_Camera))
{
    repeat (32)
    {
        var xCloud = scrIRandomRange(round(o21_Camera.x - 576), round(o21_Camera.x + 576));
        xCloud = scrQuantize(xCloud, 8);
        var yCloud = 64 + (16 * scrIRandomRange(0, 24));
        var cloud = instance_create(xCloud, yCloud, o21_BGCloud);
    }
}

if (numPlayers == 1)
    futureState = STATE_JOURNEY_INTRO;

if (numPlayers == 2)
    futureState = STATE_BATTLE_INTRO;
