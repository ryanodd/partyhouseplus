function scr48_BuildAtom(arg0, arg1, arg2)
{
    var h = arg0;
    var k = arg1;
    var respawn = arg2;
    var currAtom = atoms[h][k];
    
    if (h < 0 || h > ATOM_COLS || k < 0 || k > ATOM_ROWS)
        return false;
    
    if (!verify(currAtom))
        return false;
    
    if (respawn)
    {
        with (o48__Enemy)
        {
            if (temporary)
            {
                if (xPos == h && yPos == k)
                    instance_destroy();
            }
        }
        
        with (o48_Resource)
        {
            if (xPos == h && yPos == k)
                instance_destroy();
        }
        
        with (o48_Hazard)
        {
            if (temporary && xPos == h && yPos == k)
                instance_destroy();
        }
    }
    
    for (var i = 0; i < (ATOM_WIDTH_TILE * ATOM_HEIGHT_TILE); i++)
    {
        var obj = string_char_at(currAtom.map, i + 1);
        var column = i - (floor(i / ATOM_WIDTH_TILE) * ATOM_WIDTH_TILE);
        var xx = (h * ATOM_WIDTH_PIX) + (column * TILE_DIM);
        var row = floor(i / ATOM_WIDTH_TILE);
        var yy = (k * ATOM_HEIGHT_PIX) + (row * TILE_DIM);
        
        if (!respawn)
        {
            if (obj == "U")
            {
                var ufo = instance_create(xx, yy, o48_UFO);
                ufo.xPos = h;
                ufo.yPos = k;
            }
            
            if (obj == "p")
            {
                instance_create(xx + (0.5 * TILE_DIM), yy, o48_Spaceman);
                
                with (o48_Spaceman)
                {
                    visible = false;
                    disableMovement = true;
                }
            }
            
            if (obj == ">")
            {
                var mount = instance_position(xx + (1.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Mountain);
                
                with (mount)
                    instance_destroy();
            }
            
            if (obj == "^")
            {
                var mount = instance_position(xx + (0.5 * TILE_DIM), yy - (0.5 * TILE_DIM), o48_Mountain);
                
                with (mount)
                    instance_destroy();
            }
            
            if (obj == "<")
            {
                var mount = instance_position(xx - (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Mountain);
                
                with (mount)
                    instance_destroy();
            }
            
            if (obj == "v")
            {
                var mount = instance_position(xx + (0.5 * TILE_DIM), yy + (1.5 * TILE_DIM), o48_Mountain);
                
                with (mount)
                    instance_destroy();
            }
            
            if (obj == "#")
            {
                var mountain = instance_position(xx + (1.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Mountain);
                
                with (mountain)
                    instance_destroy();
                
                mountain = instance_create(xx + TILE_DIM, yy, o48_MountainFalse);
                mountain.image_index = theme[h][k].walls;
                mountain.key = currAtom.gateItem;
                mountain.orientation = 1;
                mountain.xPos = h;
                mountain.yPos = k;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "@")
            {
                var mountain = instance_position(xx + (0.5 * TILE_DIM), yy - (0.5 * TILE_DIM), o48_Mountain);
                
                with (mountain)
                    instance_destroy();
                
                mountain = instance_create(xx, yy - TILE_DIM, o48_MountainFalse);
                mountain.image_index = theme[h][k].walls;
                mountain.key = currAtom.gateItem;
                mountain.orientation = 2;
                mountain.xPos = h;
                mountain.yPos = k;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "&")
            {
                var mountain = instance_position(xx - (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Mountain);
                
                with (mountain)
                    instance_destroy();
                
                mountain = instance_create(xx - TILE_DIM, yy, o48_MountainFalse);
                mountain.image_index = theme[h][k].walls;
                mountain.key = currAtom.gateItem;
                mountain.orientation = 3;
                mountain.xPos = h;
                mountain.yPos = k;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "!")
            {
                var mountain = instance_position(xx + (0.5 * TILE_DIM), yy + (1.5 * TILE_DIM), o48_Mountain);
                
                with (mountain)
                    instance_destroy();
                
                mountain = instance_create(xx, yy + TILE_DIM, o48_MountainFalse);
                mountain.image_index = theme[h][k].walls;
                mountain.key = currAtom.gateItem;
                mountain.orientation = 4;
                mountain.xPos = h;
                mountain.yPos = k;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "M")
            {
                var mount = instance_create(xx, yy, o48_Mountain);
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "X")
            {
                var wall = instance_create(xx, yy, o48_Wall);
                wall.image_index = 0;
                
                if (h == DUNGEON_START_COL)
                    wall.image_index = 1;
                
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "x")
            {
                var wall = instance_create(xx, yy, o48_WallSmall);
                wall.image_index = 0;
                
                if (h == DUNGEON_START_COL)
                    wall.image_index = 1;
                
                wall = instance_create(xx + (0.5 * TILE_DIM), yy, o48_WallSmall);
                wall.image_index = 0;
                
                if (h == DUNGEON_START_COL)
                    wall.image_index = 1;
                
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "+")
            {
                var wall = instance_create(xx, yy + (0.5 * TILE_DIM), o48_WallSmall);
                wall.image_index = 0;
                
                if (h == DUNGEON_START_COL)
                    wall.image_index = 1;
                
                wall = instance_create(xx + (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_WallSmall);
                wall.image_index = 0;
                
                if (h == DUNGEON_START_COL)
                    wall.image_index = 1;
                
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "%")
            {
                var log = instance_create(xx, yy, o48_LogVerticalObstacle);
                log.image_index = 4;
                
                if (h == DUNGEON_START_COL)
                    log.image_index = 6;
                
                var wall = instance_create(xx, yy, o48_WallLogNeighbor);
                wall.image_index = 0;
                
                if (h == DUNGEON_START_COL)
                    wall.image_index = 1;
                
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "0")
            {
                var tree = instance_create(xx, yy, o48_Tree);
                tree.image_index = theme[h][k].walls;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "=")
            {
                var tree = instance_create(xx, yy, o48_TreeSmall);
                tree.image_index = theme[h][k].walls;
                tree = instance_create(xx + (0.5 * TILE_DIM), yy, o48_TreeSmall);
                tree.image_index = theme[h][k].walls;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == ":")
            {
                var log = instance_create(xx, yy, o48_LogVerticalObstacle);
                log.image_index = 0;
                
                if (h == DUNGEON_START_COL)
                    log.image_index = 2;
                
                var tree = instance_create(xx + (0.5 * TILE_DIM), yy, o48_TreeSmall);
                tree.image_index = theme[h][k].walls;
                tree = instance_create(xx + (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_TreeSmall);
                tree.image_index = theme[h][k].walls;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "G")
            {
                var gate = instance_create(xx, yy, o48_Gate);
                gate.xPos = h;
                gate.yPos = k;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "C")
            {
                var crystals = instance_create(xx, yy, o48_Crystals);
                crystals.xPos = h;
                crystals.yPos = k;
                scr48_SimplifyTiles(xx, yy);
            }
            
            if (obj == "*")
            {
                if (currAtom.gateType == GATE_TO_MAP)
                {
                    var xShift = scrIRandom(1);
                    
                    if (column == 0)
                        xShift = 1;
                    
                    if (column == 8)
                        xShift = 0;
                    
                    var mapPart = instance_create(xx + (0.5 * TILE_DIM * xShift), yy + (0.5 * TILE_DIM), o48_TreasureMap);
                    mapPart.xPos = h;
                    mapPart.yPos = k;
                    mapPart.image_index = 0;
                }
                
                if (currAtom.gateType == GATE_TO_DUNGEON)
                {
                    var ent = instance_create(xx, yy, o48_Entrance);
                    ent.image_index = theme[h][k].walls;
                    ent.xPos = h;
                    ent.yPos = k;
                    scr48_SimplifyTiles(xx, yy);
                }
                
                if (currAtom.gateType == GATE_TO_ITEM)
                {
                    var xShift = scrIRandom(1);
                    
                    if (column == 0)
                        xShift = 1;
                    
                    if (column == 8)
                        xShift = 0;
                    
                    var newItem = instance_create(xx + (0.5 * TILE_DIM * xShift), yy + (0.5 * TILE_DIM), o48_Item);
                    newItem.image_index = itemGated;
                    newItem.xPos = h;
                    newItem.yPos = k;
                }
            }
            
            if (obj == "u" && currAtom.hasHealthUpgrade)
            {
                var xShift = scrIRandom(1);
                
                if (column == 0)
                    xShift = 1;
                
                if (column == 8)
                    xShift = 0;
                
                if (currAtom.leanLeft)
                    xShift = 0;
                
                var hu = instance_create(xx + (0.5 * TILE_DIM * xShift), yy + (0.5 * TILE_DIM), o48_HealthUpgrade);
                hu.xPos = h;
                hu.yPos = k;
            }
            
            if (obj == "i" && currAtom.itemType != -1)
            {
                var xShift = scrIRandom(1);
                
                if (column == 0)
                    xShift = 1;
                
                if (column == 8)
                    xShift = 0;
                
                if (currAtom.leanLeft)
                    xShift = 0;
                
                if (currAtom.itemType != NUM_ITEMS)
                {
                    var newItem = instance_create(xx + (0.5 * TILE_DIM * xShift), yy + (0.5 * TILE_DIM), o48_Item);
                    newItem.image_index = currAtom.itemType;
                    newItem.xPos = h;
                    newItem.yPos = k;
                }
                else
                {
                    var mapPart = instance_create(xx + (0.5 * TILE_DIM * xShift), yy + (0.5 * TILE_DIM), o48_TreasureMap);
                    mapPart.xPos = h;
                    mapPart.yPos = k;
                    mapPart.image_index = 0;
                    mapPart.image_index = 1;
                }
            }
            
            if (obj == "a")
            {
                var newEnemy = instance_create(xx + (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_ArmoredEnemy);
                newEnemy.xPos = h;
                newEnemy.yPos = k;
            }
            
            if (obj == "h")
            {
                var hazard = instance_create(xx, yy, o48_Hazard);
                hazard.xPos = h;
                hazard.yPos = k;
                hazard = instance_create(xx + (0.5 * TILE_DIM), yy, o48_Hazard);
                hazard.xPos = h;
                hazard.yPos = k;
                hazard = instance_create(xx, yy + (0.5 * TILE_DIM), o48_Hazard);
                hazard.xPos = h;
                hazard.yPos = k;
                hazard = instance_create(xx + (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Hazard);
                hazard.xPos = h;
                hazard.yPos = k;
            }
            
            if (obj == "H")
            {
                var hole = instance_create(xx, yy, o48_Hole);
                hole.xPos = h;
                hole.yPos = k;
                hole = instance_create(xx, yy + 16, o48_Hole);
                hole.xPos = h;
                hole.yPos = k;
                scr48_SimplifyTiles(xx, yy);
            }
        }
        
        if (obj == "r")
        {
            var resourceHere;
            
            if (scrIRandomRange(1, 100) <= RESOURCE_CHANCE)
                resourceHere = true;
            else
                resourceHere = false;
            
            if (currAtom.maxResources)
                resourceHere = true;
            
            if (resourceHere)
            {
                var xShift = scrIRandom(1);
                
                if (column == 0)
                    xShift = 1;
                
                if (column == 8)
                    xShift = 0;
                
                if (currAtom.leanLeft)
                    xShift = 0;
                
                var newResource = instance_create(xx + (0.5 * TILE_DIM * xShift), yy + (0.5 * TILE_DIM), o48_Resource);
                
                if (currAtom.resourceType != -1)
                {
                    newResource.image_index = rarityRes[currAtom.resourceType];
                }
                else
                {
                    var roll = scrIRandomRange(1, 40);
                    
                    if (roll <= 1)
                        newResource.image_index = rarityRes[EXTRA_RARE];
                    else if (roll <= 4)
                        newResource.image_index = rarityRes[RARE];
                    else if (roll <= 13)
                        newResource.image_index = rarityRes[UNCOMMON];
                    else
                        newResource.image_index = rarityRes[COMMON];
                }
                
                newResource.xPos = h;
                newResource.yPos = k;
            }
        }
        
        if (obj == "*")
        {
            if (currAtom.gateType == GATE_TO_RESOURCES)
            {
                var newResource = instance_create(xx, yy + (0.5 * TILE_DIM), o48_Resource);
                newResource.image_index = rarityRes[EXTRA_RARE];
                newResource.xPos = h;
                newResource.yPos = k;
                newResource = instance_create(xx + (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48_Resource);
                newResource.image_index = rarityRes[EXTRA_RARE];
                newResource.xPos = h;
                newResource.yPos = k;
            }
        }
        
        if (obj == "e")
        {
            var enemyHere;
            
            if (scrIRandomRange(1, 100) <= ENEMY_CHANCE)
                enemyHere = true;
            else
                enemyHere = false;
            
            if (currAtom.maxEnemies)
                enemyHere = true;
            
            if (enemyHere)
            {
                var newEnemy = instance_create(xx + (0.5 * TILE_DIM), yy + (0.5 * TILE_DIM), o48__Enemy);
                var type;
                
                if (currAtom.enemyType != -1)
                    type = currAtom.enemyType;
                else
                    type = scrIRandomRange(0, NUM_ENEMIES - 1);
                
                newEnemy.sprite_index = enemyTypes[type].sprite_index;
                newEnemy.resource = enemyTypes[type].resource;
                newEnemy.behavior = enemyTypes[type].behavior;
                newEnemy.deathEvent = enemyTypes[type].deathEvent;
                newEnemy.hp = enemyTypes[type].hp;
                newEnemy.moveSpeed = enemyTypes[type].moveSpeed;
                newEnemy.damage = enemyTypes[type].damage;
                newEnemy.shootDistance = enemyTypes[type].shootDistance;
                newEnemy.shoot4Way = enemyTypes[type].shoot4Way;
                newEnemy.xPos = h;
                newEnemy.yPos = k;
            }
        }
        
        if (obj == "F" || obj == "f")
        {
            if (!position_meeting(xx + (0.5 * TILE_DIM), yy + (0.75 * TILE_DIM), o48__Friendly))
            {
                var newFriend = instance_create(xx + (0.5 * TILE_DIM), yy + (0.75 * TILE_DIM), o48__Friendly);
                var type = currAtom.friendlySpecies;
                newFriend.sprite_index = friendlyTypes[type].sprite_index;
                newFriend.language = friendlyTypes[type].language;
                newFriend.nature = friendlyTypes[type].nature;
                newFriend.valence = friendlyTypes[type].valence;
                newFriend.behavior = friendlyTypes[type].behavior;
                newFriend.deathEvent = friendlyTypes[type].deathEvent;
                newFriend.hp = friendlyTypes[type].hp;
                newFriend.moveSpeed = friendlyTypes[type].moveSpeed;
                newFriend.damage = friendlyTypes[type].damage;
                newFriend.resource = friendlyTypes[type].resource;
                newFriend.shootDistance = friendlyTypes[type].shootDistance;
                newFriend.shoot4Way = friendlyTypes[type].shoot4Way;
                newFriend.xPos = h;
                newFriend.yPos = k;
                
                if (obj == "F")
                {
                    newFriend.role = currAtom.friendlyRole;
                    newFriend.giveResource = currAtom.friendlyGiveResource;
                    newFriend.giveAmount = currAtom.friendlyGiveAmount;
                    newFriend.getResource = currAtom.friendlyGetResource;
                    newFriend.getAmount = currAtom.friendlyGetAmount;
                    newFriend.message = currAtom.friendlyMessage;
                    
                    if (newFriend.getResource == NUM_ITEMS && boughtMapPart)
                    {
                        newFriend.role = FRIENDLY_RAMBLER;
                        
                        if (newFriend.valence == 1)
                            newFriend.message = "merchant_soldout_pos";
                        else
                            newFriend.message = "merchant_soldout_neg";
                    }
                }
                else if (obj == "f")
                {
                    newFriend.role = FRIENDLY_RAMBLER;
                    newFriend.giveResource = -1;
                    newFriend.giveAmount = -1;
                    newFriend.getResource = -1;
                    newFriend.getAmount = -1;
                    newFriend.message = scr48_GenerateRamblerMessage(newFriend.nature);
                    
                    if (friendlyTypes[currAtom.friendlySpecies].language == LANG_ALIEN)
                    {
                        var _chance = scrIRandomRange(1, 50);
                        
                        if (_chance == 1)
                            newFriend.message = "meta";
                    }
                }
            }
        }
        
        with (o48_Shell)
        {
            if (xPos == h && yPos == k)
            {
                var newEnemy = instance_create(x, y, o48_ArmoredEnemy);
                newEnemy.xPos = h;
                newEnemy.yPos = k;
                instance_destroy();
            }
        }
    }
    
    return true;
}
