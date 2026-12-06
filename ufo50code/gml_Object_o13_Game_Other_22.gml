theme = currLevel.theme;
var layouts = currLevel.map;
var numCars = array_length(layouts);
xStart = LEVEL_LEFT;
xNext = LEVEL_LEFT;

for (var p = 1; p <= 2; p++)
    ds_list_clear(teamList[p]);

if (numPlayers == 1)
    rng_seed(lvl * numPlayers);

for (var j = 0; j < numCars; j++)
{
    for (var i = 0; i < CAR_WIDTH_TILE; i++)
        inside[i] = false;
    
    var mat = currLevel.material[j];
    moneyLocation = scrChoose(0, 1);
    moneyIndex = 0;
    
    for (var i = 0; i < (CAR_WIDTH_TILE * CAR_HEIGHT_TILE); i++)
    {
        var obj = string_char_at(layouts[j], i + 1);
        var xCol = i - (floor(i / CAR_WIDTH_TILE) * CAR_WIDTH_TILE);
        var xPos = (xCol * TILE_DIM) + xStart;
        var yRow = floor(i / CAR_WIDTH_TILE);
        var yPos = yRow * TILE_DIM;
        
        if (inside[xCol] && ((obj == "-" || obj == "=" || obj == "~") || yRow == (CAR_HEIGHT_TILE - 1)))
        {
            if (scrIRandomRange(1, 100) <= BG_OBJECT_CHANCE)
            {
                tile_layer_delete_at(BG_DEPTH_2, xPos + HALF_DIM, yPos - HALF_DIM);
                var tileType = scrIRandomRange(1, NUM_BG_OBJECTS);
                tile_add(bg13_TrainRobbery, tileType * TILE_DIM, 0, TILE_DIM, TILE_DIM, xPos, yPos - TILE_DIM, BG_DEPTH_2);
                yShift = -TILE_DIM;
                
                if (tileType == 3 || tileType == 4)
                {
                    while (scrIRandomRange(1, 100) <= BG_STACK_CHANCE && tile_layer_find(BG_DEPTH_2, xPos + HALF_DIM, (yPos - HALF_DIM) + yShift) != -1)
                    {
                        tile_layer_delete_at(BG_DEPTH_2, xPos + HALF_DIM, (yPos - HALF_DIM) + yShift);
                        tile_add(bg13_TrainRobbery, tileType * TILE_DIM, 0, TILE_DIM, TILE_DIM, xPos, (yPos - TILE_DIM) + yShift, BG_DEPTH_2);
                        yShift -= TILE_DIM;
                    }
                }
            }
        }
        
        if (obj == "." || obj == "@" || obj == "=" || obj == "+" || obj == "%" || obj == ":" || obj == "P")
        {
            inside[xCol] = !inside[xCol];
            
            if (obj == "+")
                inside[xCol + 1] = !inside[xCol + 1];
        }
        
        if (inside[xCol] && obj != "=" && obj != "~" && yRow != (CAR_HEIGHT_TILE - 1))
        {
            var tileDepth;
            
            if (obj == "%" || obj == "&" || obj == ":" || obj == "*")
                tileDepth = BG_DEPTH_1;
            else
                tileDepth = BG_DEPTH_2;
            
            tile_layer_delete_at(tileDepth, xPos + HALF_DIM, yPos + HALF_DIM);
            tile_add(bg13_TrainRobbery, 0, 0, 16, TILE_DIM, xPos, yPos, tileDepth);
        }
        
        if (obj == "=" || obj == "~")
        {
            tile_layer_delete_at(BG_DEPTH_2, xPos + HALF_DIM, yPos + HALF_DIM);
            tile_add(bg13_TrainRobbery, 16, 16, TILE_DIM, TILE_DIM, xPos, yPos, BG_DEPTH_2);
        }
        
        if (obj == "x" || obj == "y" || obj == "z")
        {
            var newRobber = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Robber);
            
            with (newRobber)
            {
                if (!other.switchSides)
                    controller = 1;
                else
                    controller = 2;
                
                faceDirection = RIGHT;
                mode = STOP;
                
                if (obj == "x")
                {
                    robberType = 0;
                    sprite_index = s13_Dodger;
                }
                
                if (obj == "y")
                {
                    robberType = 1;
                    sprite_index = s13_Brand;
                }
                
                if (obj == "z")
                {
                    robberType = 2;
                    sprite_index = s13_Maria;
                }
            }
            
            ds_list_add(teamList[1], newRobber);
        }
        
        if (obj == "^")
            instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_CapturedBrand);
        
        if (obj == "w")
        {
            var newOfficer = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            
            with (newOfficer)
            {
                if (!other.switchSides)
                    controller = 2;
                else
                    controller = 1;
                
                faceDirection = LEFT;
                mode = STOP;
            }
            
            ds_list_add(teamList[2], newOfficer);
        }
        
        if (obj == "M")
        {
            var newOfficer = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            
            with (newOfficer)
            {
                if (!other.switchSides)
                    controller = 2;
                else
                    controller = 1;
                
                faceDirection = LEFT;
                mode = STOP;
            }
            
            ds_list_add(teamList[2], newOfficer);
        }
        
        if (obj == "=" || obj == "~")
        {
            var newObj = instance_create(xPos, yPos, o13_Floor);
            newObj.image_index = mat;
            newObj.shrapnelSprite = mat;
        }
        
        if (obj == "|")
        {
            var newObj = instance_create(xPos, yPos, o13_FloorVert);
            newObj.image_index = mat;
            newObj.shrapnelSprite = mat;
        }
        
        if (obj == "0" || obj == "@")
        {
            var newObj = instance_create(xPos, yPos, o13_FloorStud);
            newObj.image_index = mat;
            newObj.shrapnelSprite = mat;
        }
        
        if (obj == "T" || obj == "P")
        {
            instance_create(xPos, yPos, o13_Ladder);
            var newObj = instance_create(xPos, yPos, o13_LadderTop);
            newObj.image_index = mat;
            newObj.shrapnelSprite = mat;
        }
        
        if (obj == "L")
        {
            var newObj = instance_create(xPos, yPos, o13_Ladder);
            newObj.image_index = mat;
            newObj.shrapnelSprite = mat;
        }
        
        if (obj == "-" || obj == "+")
        {
            var newObj = instance_create(xPos, yPos, o13_JumpThru);
            newObj.image_index = mat;
            newObj.shrapnelSprite = mat;
            i++;
            
            if (inside[xCol + 1])
            {
                tile_layer_delete_at(BG_DEPTH_2, xPos + TILE_DIM + HALF_DIM, yPos + HALF_DIM);
                tile_add(bg13_TrainRobbery, 0, 0, TILE_DIM, TILE_DIM, xPos + TILE_DIM, yPos, BG_DEPTH_2);
            }
        }
        
        if (obj == "8")
        {
            var newObj = instance_create(xPos, yPos, o13_WheelsLeft);
            
            if (mat == MAT_METAL_STRONG)
                newObj.sprite_index = s13_WheelsLeftAlt;
            
            newObj = instance_create(xPos + 40, yPos, o13_WheelsRight);
            
            if (mat == MAT_METAL_STRONG)
                newObj.sprite_index = s13_WheelsRightAlt;
            
            newObj = instance_create(xPos + 8, yPos + 16, o13_TrainJumpThru);
            
            if (mat == MAT_METAL_STRONG)
                newObj.image_index = 1;
        }
        
        if (obj == "E")
            xNext = xPos;
        
        if (obj == "R")
        {
            var roll = scrIRandomRange(1, 33);
            
            if (roll <= 15)
                obj = "B";
            else if (roll <= 20)
                obj = "C";
            else if (roll <= 25)
                obj = "D";
            else if (roll <= 30)
                obj = "I";
            else
                obj = scrChoose("G", "A");
        }
        
        if (obj == "B")
        {
            if (numPlayers == 2)
            {
                if (scrIRandomRange(1, 3) <= 2)
                {
                    var newObj = instance_create(xPos, yPos, o13_Crate);
                    
                    if (scrIRandomRange(1, AMMO_CHANCE_2P) <= 2)
                        newObj.objPowerUpType = PU_AMMO_SINGLE;
                }
                else
                {
                    instance_create(xPos, yPos, o13_Barrel);
                }
            }
            else
            {
                instance_create(xPos, yPos, o13_Crate);
            }
        }
        
        if (obj == "K")
            instance_create(xPos, yPos, o13_Barrel);
        
        if (obj == "N")
        {
            var newObj = instance_create(xPos, yPos, o13_MoneyBag);
            newObj.sprite_index = s13_Barrel;
            newObj.objSprite = s13_Barrel;
        }
        
        if (obj == "X")
        {
            var newObj = instance_create(xPos, yPos, o13_Crate);
            newObj.objPowerUpType = currLevel.secretPowerUp;
        }
        
        if (obj == "?")
        {
            var newObj = instance_create(xPos, yPos, o13_PowerUpCrate);
            newObj.objPowerUpType = scrIRandomRange(1, NUM_POWERUPS);
        }
        
        if (obj == "1" || obj == "2" || obj == "3" || obj == "4" || obj == "5" || obj == "6" || obj == "7")
        {
            var newObj = instance_create(xPos, yPos, o13_PowerUpCrate);
            newObj.objPowerUpType = real(obj);
        }
        
        if (obj == "D")
            instance_create(xPos, yPos, o13_Dynamite);
        
        if (obj == "C")
            instance_create(xPos, yPos, o13_Chicken);
        
        if (obj == "Y")
        {
            var newObj = instance_create(xPos, yPos, o13_Cow);
            newObj.faceDirection = RIGHT;
        }
        
        if (obj == "W")
        {
            var newObj = instance_create(xPos, yPos, o13_Cow);
            newObj.faceDirection = LEFT;
        }
        
        if (obj == "V")
        {
            if (scrIRandomRange(1, 4) == 1 && instance_number(o13_Cow) < 2)
            {
                var newObj = instance_create(xPos, yPos, o13_Cow);
                newObj.faceDirection = scrChoose(LEFT, RIGHT);
            }
        }
        
        if (obj == "I")
            instance_create(xPos, yPos, o13_CinderBlock);
        
        if (obj == "G")
        {
            var gat = instance_create(xPos, yPos, o13_GatlingGun);
            gat.objArmed = false;
        }
        
        if (obj == "A")
        {
            var gat = instance_create(xPos, yPos, o13_GatlingGun);
            gat.objArmed = false;
            gat.objFaceDirection = LEFT;
        }
        
        if (obj == ">")
        {
            var gat = instance_create(xPos, yPos, o13_GatlingGun);
            gat.objArmed = true;
            gat.objTeam = 2;
            gat.objFaceDirection = RIGHT;
        }
        
        if (obj == "<")
        {
            var gat = instance_create(xPos, yPos, o13_GatlingGun);
            gat.objArmed = true;
            gat.objTeam = 2;
            gat.objFaceDirection = LEFT;
        }
        
        if (obj == "$")
        {
            if (numPlayers == 1)
                instance_create(xPos, yPos, o13_MoneyBag);
            
            if (numPlayers == 2)
            {
                if (j == 3 || j == 5)
                {
                    instance_create(xPos, yPos, o13_MoneyBag);
                }
                else if (j == 1 && NUM_MIDDLE_CARS != 3)
                {
                }
                else
                {
                    if (moneyIndex == moneyLocation)
                        instance_create(xPos, yPos, o13_MoneyBag);
                    
                    moneyIndex++;
                }
            }
        }
        
        if (obj == "%" || obj == "&")
            instance_create(xPos, yPos, o13_Gear);
        
        if (obj == ":" || obj == "*")
            instance_create(xPos, yPos, o13_GearBG);
        
        if (obj == "!")
        {
            instance_create(xPos, yPos, o13_Gear);
            instance_create(xPos, yPos, o13_Alerter);
        }
        
        if (obj == "S")
            instance_create(xPos, yPos, o13_Switch);
        
        if (obj == "F")
            instance_create(xPos, yPos, o13_SwitchWall);
        
        if (obj == "{")
            instance_create(xPos, yPos, o13_ForceTurnaround);
        
        if (obj == "]")
            instance_create(xPos, yPos, o13_ForceRight);
        
        if (obj == "[")
            instance_create(xPos, yPos, o13_ForceLeft);
        
        if (obj == "a")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = LEFT;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "b")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = RIGHT;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "c")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = LEFT;
            newObj.mode = 0;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "d")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = RIGHT;
            newObj.mode = 0;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "e")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = LEFT;
            newObj.mode = 0;
            newObj.inCrouch = true;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "f")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = RIGHT;
            newObj.mode = 0;
            newObj.inCrouch = true;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "g")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = LEFT;
            newObj.mode = 0;
            newObj.aimDirection = newObj.AIM_ANGLE_UP;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "h")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = RIGHT;
            newObj.mode = 0;
            newObj.aimDirection = newObj.AIM_ANGLE_UP;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "i")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = LEFT;
            newObj.mode = 0;
            newObj.inCrouch = true;
            newObj.aimDirection = newObj.AIM_ANGLE_DOWN;
            newObj.aX -= 8;
            newObj.x -= 8;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "j")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = RIGHT;
            newObj.mode = 0;
            newObj.inCrouch = true;
            newObj.aimDirection = newObj.AIM_ANGLE_DOWN;
            newObj.aX += 8;
            newObj.x += 8;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "k")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = LEFT;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
            newObj.ladderClimber = false;
        }
        
        if (obj == "l")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = RIGHT;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
            newObj.ladderClimber = false;
        }
        
        if (obj == "m")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = LEFT;
            newObj.hp = 2;
            newObj.armor = true;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "n")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            newObj.faceDirection = RIGHT;
            newObj.hp = 2;
            newObj.armor = true;
            newObj.loaded = true;
            newObj.bullets = 1;
            ds_list_add(teamList[2], newObj);
        }
        
        if (obj == "o")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = LEFT;
            newObj.dynamite = true;
            var dyn = instance_create(-32, -32, o13_Dynamite);
            scr13_ObjectCopy(dyn, newObj);
            
            with (dyn)
                instance_destroy();
        }
        
        if (obj == "p")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = RIGHT;
            var dyn = instance_create(-32, -32, o13_Dynamite);
            scr13_ObjectCopy(dyn, newObj);
            
            with (dyn)
                instance_destroy();
        }
        
        if (obj == "q")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = LEFT;
            newObj.mode = 0;
            var dyn = instance_create(-32, -32, o13_Dynamite);
            scr13_ObjectCopy(dyn, newObj);
            
            with (dyn)
                instance_destroy();
        }
        
        if (obj == "r")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Officer);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = RIGHT;
            newObj.mode = 0;
            var dyn = instance_create(-32, -32, o13_Dynamite);
            scr13_ObjectCopy(dyn, newObj);
            
            with (dyn)
                instance_destroy();
        }
        
        if (obj == "s")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Sheriff);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = LEFT;
            newObj.loaded = true;
            newObj.bullets = 1;
        }
        
        if (obj == "t")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Sheriff);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = RIGHT;
            newObj.loaded = true;
            newObj.bullets = 1;
        }
        
        if (obj == "u")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Sheriff);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = LEFT;
            newObj.mode = 0;
            newObj.loaded = true;
            newObj.bullets = 1;
        }
        
        if (obj == "v")
        {
            var newObj = instance_create(xPos + HALF_DIM, yPos + HALF_DIM, o13_Sheriff);
            ds_list_add(teamList[2], newObj);
            newObj.faceDirection = RIGHT;
            newObj.mode = 0;
            newObj.loaded = true;
            newObj.bullets = 1;
        }
    }
    
    xStart = xNext;
}

room_width = xStart + LEVEL_RIGHT;

if (currLevel.horse == LEFT)
    horseX = HORSE_LEFT;
else if (currLevel.horse == RIGHT)
    horseX = room_width - HORSE_RIGHT;
else
    horseX = 0;
