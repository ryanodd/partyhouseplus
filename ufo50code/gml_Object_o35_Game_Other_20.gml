muteBGM();
var _biome = max(0, floor((currentFloor - 1) / 2));
currentEnviron = _biome;
stateBGM = 1;

with (o35__Interactable)
    instance_destroy();

with (o35__EnemyMap)
    instance_destroy();

floorSetpiece = 
{
    doCreate: true
};
rng_seed(100 + currentFloor);
global.totalTurnCount += turnCount;
mapEnemies = 0;
turnCount = 0;
torchCount = 0;

if (strMap[currentFloor] == undefined)
    show_error("THERE IS NO FLOOR BEYOND THIS ONE! HOW DID YOU GET HERE??", true);

scr35_UpdateLoot(currentFloor);
var _swCurr = 0;
var _pwCurr = 0;

for (var j = 0; j < mapSize; j++)
{
    for (var i = 0; i < mapSize; i++)
    {
        map[i][j] = string_char_at(strMap[currentFloor], i + (j * mapSize) + 1);
        var _tileID = map[i][j];
        
        switch (_tileID)
        {
            case "@":
                pX = i;
                pY = j;
                break;
            
            case "3":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iChest))
                {
                    ox = i;
                    oy = j;
                }
                
                map[i][j] = "0";
                break;
            
            case "4":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iDoor))
                {
                    ox = i;
                    oy = j;
                }
                
                break;
            
            case "7":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iDoor))
                {
                    ox = i;
                    oy = j;
                    locked = true;
                    interactName[0] = scrString("env_door_unlock_prompt");
                }
                
                break;
            
            case "T":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iTorch))
                {
                    ox = i;
                    oy = j;
                    o35_Game.torchCount++;
                }
                
                break;
            
            case "t":
                torchCount++;
                
                if (currentEnviron != 0)
                {
                    with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iTorch))
                    {
                        ox = i;
                        oy = j;
                    }
                }
                
                break;
            
            case "$":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iCrone))
                {
                    ox = i;
                    oy = j;
                }
                
                map[i][j] = "0";
                break;
            
            case "+":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iThrone))
                {
                    ox = i;
                    oy = j;
                }
                
                break;
            
            case "=":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iThrone))
                {
                    ox = i;
                    oy = j;
                    si = 96;
                }
                
                break;
            
            case "(":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iFountain))
                {
                    ox = i;
                    oy = j;
                }
                
                break;
            
            case ")":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iFountainFake))
                {
                    ox = i;
                    oy = j;
                }
                
                break;
            
            case "#":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iMimic))
                {
                    ox = i;
                    oy = j;
                }
                
                map[i][j] = "0";
                break;
            
            case "*":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iSetpiece))
                {
                    ox = i;
                    oy = j;
                    setpieceID = o35_Game.currentEnviron;
                    doCreate = true;
                    event_user(2);
                }
                
                break;
            
            case "{":
                if (redKnightAngered != 2)
                {
                    with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iRedKnight))
                    {
                        ox = i;
                        oy = j;
                    }
                }
                
                map[i][j] = "0";
                break;
            
            case "/":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iLavaBoat))
                {
                    ox = i;
                    oy = j;
                }
                
                map[i][j] = "9";
                break;
            
            case "w":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iSpellWall))
                {
                    ox = i;
                    oy = j;
                    mySpellId = other.spellWallID[max(0, other.currentFloor - 1)][_swCurr];
                    _swCurr++;
                    event_user(10);
                }
                
                map[i][j] = ":";
                break;
            
            case "?":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iPuzzleWall))
                {
                    ox = i;
                    oy = j;
                    puzzleType = o35_Game.currentEnviron;
                    puzzleId = _pwCurr;
                    _pwCurr++;
                    event_user(10);
                }
                
                map[i][j] = ":";
                break;
            
            case "}":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35__EnemyMap))
                {
                    mx = i;
                    my = j;
                    doDestroy = false;
                    immobile = false;
                    mobType = 2;
                    mobMove = 4;
                    mobDifficulty = 2;
                    itemDrop = -1;
                    alarm[0] = 1;
                    si = 0;
                    event_user(0);
                }
                
                map[i][j] = "0";
                break;
            
            case "&":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35__EnemyMap))
                {
                    mx = i;
                    my = j;
                    si = 42;
                    doDestroy = false;
                    immobile = true;
                    mobType = 5;
                    mobMove = 0;
                    
                    switch (o35_Game.currentEnviron)
                    {
                        case 0:
                            mobCreatures[0][1] = o35_ePhantomKnight;
                            mobCreatures[0][0] = 1;
                            mobCreatures[1][0] = 0;
                            itemDrop = UnknownEnum.Value_30;
                            break;
                        
                        case 1:
                            mobCreatures[0][1] = o35_eFormid;
                            mobCreatures[0][2] = o35_eFormid;
                            mobCreatures[0][0] = 2;
                            mobCreatures[1][1] = o35_eBroodQueen;
                            mobCreatures[1][0] = 1;
                            itemDrop = UnknownEnum.Value_51;
                            break;
                        
                        case 2:
                            mobCreatures[0][1] = o35_eAbyssLord;
                            mobCreatures[0][0] = 1;
                            mobCreatures[1][0] = 0;
                            break;
                    }
                }
                
                map[i][j] = "0";
                break;
            
            case "O":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iSwitch))
                {
                    ox = i;
                    oy = j;
                    
                    if (o35_Game.currentEnviron == 0)
                        switchID = "BOULDER";
                    else if (o35_Game.currentEnviron == 1)
                        switchID = "SLIME";
                    else if (o35_Game.currentEnviron == 2)
                        switchID = scrChoose("SLIME", "BOULDER");
                }
                
                map[i][j] = "0";
                break;
            
            case "o":
                with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iSwitch))
                {
                    ox = i;
                    oy = j;
                    switchID = "ENVIRON FLIP";
                }
                
                map[i][j] = "0";
                break;
            
            default:
                if (ord(_tileID) >= 97 && ord(_tileID) < 105)
                {
                    with (instance_create(camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0)), o35_iSwitch))
                    {
                        ox = i;
                        oy = j;
                        switchID = string_upper(_tileID);
                    }
                    
                    map[i][j] = "0";
                }
                
                break;
        }
    }
}

for (var j = 0; j < mapSize; j++)
{
    for (var i = 0; i < mapSize; i++)
        memory[i][j] = string_char_at(strMemory, i + (j * mapSize) + 1);
}

repeat (4)
{
    if (map[pX + lengthdir_x(1, pDir)][pY + lengthdir_y(1, pDir)] != "0")
        pDir = (pDir + 90) % 360;
    else
        break;
}

if (currentFloor == 0 || currentFloor == 1 || currentFloor == 2)
    currentFloorName = "stage_1";

if (currentFloor == 3 || currentFloor == 4)
    currentFloorName = "stage_2";

if (currentFloor == 5 || currentFloor == 6)
    currentFloorName = "stage_3";

scr35_UpdateVision();

enum UnknownEnum
{
    Value_30 = 30,
    Value_51 = 51
}
