for (var _i = 0; _i < 20; _i++)
{
    var _pos = o07__Game.miniBossDefeated[_i];
    
    if (xstart == _pos[0] && ystart == _pos[1])
    {
        alreadyBeaten = true;
        instance_destroy();
        exit;
    }
}

if (scr07_CheckEnemyFreeze(true, true, false))
{
    if (o07_Player.sprite_index == s07_pRespawn || o07__Game.state == 1)
    {
        y = ystart;
        x = xstart;
        image_xscale = flipStart;
        faceLeft = flipStart == -1;
        active = false;
        hp = maxHP;
    }
    
    exit;
}

event_inherited();
var _lockdoors = false;

if (o07__Game.state == 0)
{
    with (o07_Player)
    {
        if (room == rm07_GravGuns)
        {
            if (ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeight) == ds_grid_get(o07__Game.areaGrid, other.x div o07__Game.screenWidth, other.y div o07__Game.screenHeight))
                _lockdoors = true;
        }
        else if (ds_grid_get(o07__Game.areaGrid, x div o07__Game.screenWidth, y div o07__Game.screenHeightEx) == ds_grid_get(o07__Game.areaGrid, other.x div o07__Game.screenWidth, other.y div o07__Game.screenHeightEx))
        {
            _lockdoors = true;
        }
    }
}
else
{
    exit;
}

if (_lockdoors && !active && o07__Game.cutsceneActive != 1)
{
    muteBGM();
    bgmTrig = false;
    
    with (o07__Game)
        scrSfx(soundBossWarning, 80);
    
    o07__Game.bossActive = true;
    var _dist = abs(o07_Player.y - y);
    
    with (o07_eWallCrawlBig)
    {
        if (id != other.id)
        {
            if (abs(o07_Player.y - y) > _dist)
                _dist = -1;
        }
    }
    
    if ((instance_number(o07_eWallCrawlBig) > 1 && _dist != -1) || instance_number(o07_eWallCrawlBig) == 1)
    {
        o07__Game.bossHP = hp;
        o07__Game.bossHPDraw = 0;
        o07__Game.cutsceneActive = 1;
        o07__Game.cutsceneFocusX = x;
        o07__Game.cutsceneFocusY = y;
    }
    
    active = true;
}
else if (!_lockdoors)
{
    active = false;
}

if (o07__Game.cutsceneActive || !active)
{
    active = true;
    x = xprevious;
    y = yprevious;
    exit;
}

if (!bgmTrig)
{
    scr07_BGM(1);
    bgmTrig = true;
}

o07__Game.bossActive = true;
flip_action = false;
stateTime = approach(stateTime, 0, 1);

if (stateTime == 0)
{
    sfxTrig = false;
    stateTime = 200;
    shotCount = shotCountMax;
    state++;
}

if (direction == 90)
{
    if (!collision_point(x + (24 * image_xscale), y - 16, obj_floor, false, true))
        direction = 270;
    
    if (place_meeting(x, y - 16, obj_floor))
        direction = 270;
}
else if (direction == 270)
{
    if (!collision_point(x + (24 * image_xscale), y + 16, obj_floor, false, true))
        direction = 90;
    
    if (place_meeting(x, y + 16, obj_floor))
        direction = 90;
}

if (moveCount-- < 0)
{
    maxSpeed = 1;
    
    if (speed == 0)
    {
        speed = maxSpeed;
        image_speed = 0.25;
    }
    else
    {
        speed = 0;
        image_speed = 0;
    }
    
    moveCount = moveCountMax;
}

var _slam = 0;

if (state != 3)
{
    with (o07_Player)
    {
        if (abs(x - other.x) < 24 && abs(y - other.y) > 16)
            _slam = sign(y - other.y);
    }
}

if (_slam != 0)
{
    if (!place_meeting(x, y + (_slam * 4), obj_floor))
    {
        vspeed = _slam * 4;
        image_speed = 0.5;
    }
    else
    {
        speed = 0;
    }
}
else
{
    vspeed = clamp(vspeed, -maxSpeed, maxSpeed);
}

y = clamp(y, o07__Game.areaY, o07__Game.areaY + o07__Game.areaHeight);

if (place_meeting(x, y, obj_floor))
    y = round(lerp(y, ystart, 0.2));

switch (state)
{
    case 0:
    case 2:
        if (shotCount > 0)
        {
            shotCount -= 1;
            
            if (shotCount <= 20 && (shotCount % 10) == 0)
            {
                instance_create((x - (32 * image_xscale)) + (shotCount * 0.2), y + scrIRandomRange(-shotCount * 0.2, shotCount * 0.2), oFX_StarRotate);
            }
            else if (shotCount > 20)
            {
                if (instance_exists(o07_Player) && point_distance(x, y, o07_Player.x, o07_Player.y) > 400)
                    shotCount = shotCountMax;
            }
        }
        else
        {
            if (instance_exists(o07_Player))
            {
                if (scrOnScreenEx(32))
                {
                    with (o07__Game)
                        scrSfx(soundEnemyShot, 40, false, false);
                }
                
                var obj = instance_create(x - (16 * image_xscale), y, o07__EnemyShot);
                obj.direction = point_direction(obj.x, obj.y, o07_Player.x, o07_Player.y);
                obj.speed = 1.5;
            }
            
            shotCount = shotCountMax;
        }
        
        break;
    
    case 1:
        speed = 0;
        image_speed = 0;
        
        if (shotCount > 0)
        {
            shotCount -= 1;
            
            if ((shotCount % 10) == 0)
            {
                if (!sfxTrig)
                {
                    if (scrOnScreenEx(32))
                    {
                        with (o07__Game)
                            scrSfx(soundEnemyShotSpray, 40);
                    }
                    
                    sfxTrig = true;
                }
                
                var obj = instance_create(x - (16 * image_xscale), y, o07__EnemyShot);
                obj.direction = lerp(0, 180, shotCount / shotCountMax) + (90 * image_xscale);
                obj.speed = 2;
            }
        }
        else
        {
            state++;
            shotCount = shotCountMax;
            stateTime = (shotCountMax * 3) + 5;
        }
        
        break;
    
    case 3:
        speed = 0;
        image_speed = 0;
        alarm[0] = 50;
        stateTime = max(stateTime, 100);
        
        if (stateTime == 100)
        {
            if (!sfxTrig)
            {
                if (scrOnScreenEx(32))
                {
                    with (o07__Game)
                        scrSfx(soundWallCrawlBigDash, 40, false, false);
                }
                
                sfxTrig = true;
            }
            
            repeat (8)
            {
                if (!place_meeting(x - image_xscale, y, obj_floor))
                {
                    x -= image_xscale;
                }
                else
                {
                    if (image_xscale == 1)
                        faceLeft = true;
                    else
                        faceLeft = false;
                    
                    image_xscale *= -1;
                    x += (image_xscale * 8);
                    state = 0;
                    stateTime = 200;
                    break;
                }
            }
        }
        
        break;
}
