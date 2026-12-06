if (global.g10_bosslightExists && global.g10_playerIsDead)
{
    o10_Game.currFuel = 1;
    global.g10_playerIsDead = false;
}

if (((y > room_height || y < 0) && o10_Game.roomPrev == room) && !global.g10_playerIsDead)
    o10_Game.px = x;

var _noclip_mode = false;

if (!_noclip_mode)
{
    if (place_meeting(x, y, obj_floor))
    {
        x = xprevious;
        y = yprevious;
        xVel *= 0.5;
        yVel *= 0.5;
    }
}

if (x != xprevious || y != yprevious || (o10_Game.currFuel <= 0 && o10_Game.fuelTanks <= 1) || state == -99)
{
    if (array_length(o10_Game.carry) > 0)
    {
        var i = 0;
        var _count = array_length(o10_Game.carry);
        
        while (i < _count)
        {
            var _item = o10_Game.carry[i];
            
            if (state == -99)
            {
                _item.x = lerp(_item.x, x + lengthdir_x(20, ((i / _count) * 360) + deadCount), 0.2);
                _item.y = lerp(_item.y, y + lengthdir_y(20, ((i / _count) * 360) + deadCount), 0.2);
            }
            else
            {
                var _item_prev;
                
                if (i == 0)
                    _item_prev = other.id;
                else
                    _item_prev = o10_Game.carry[i - 1];
                
                if (alarm[10] == -1)
                {
                    var _dir = point_direction(_item_prev.x, _item_prev.y, _item.x, _item.y);
                    var _dist = min(point_distance(_item_prev.x, _item_prev.y, _item.x, _item.y) + 1, 16);
                    _item.x = lerp(_item.x, _item_prev.x + lengthdir_x(_dist, _dir), 0.8);
                    _item.y = lerp(_item.y, _item_prev.y + lengthdir_y(_dist, _dir), 0.8);
                }
                else
                {
                    _item.x = lerp(_item.x, x + lengthdir_x(alarm[10] / 10, (360 * (i / _count)) + (alarm[10] * 3.6)), 0.2);
                    _item.y = lerp(_item.y, y + lengthdir_y(alarm[10] / 10, (360 * (i / _count)) + (alarm[10] * 3.6)), 0.2);
                }
            }
            
            i++;
        }
    }
}

if (y > room_height || y < 0)
{
    if (!instance_exists(oTransition))
    {
        with (o10_Game)
        {
            muteBGM();
            scrSfx(sfx_transition01, 80);
            bgmState = BGM_STATE_TRANSITION;
            bgmTrig = true;
            px = other.x;
            roomPrev = room;
            spawnBosses = true;
        }
        
        scrTransition(9 + (y < 0), 20, global.palette[24], -10000, false);
    }
}

if (instance_exists(oTransition))
{
    yVel = 0;
    xVel = 0;
    
    if (y > room_height)
        y = approach(y, room_height + 8, 2);
    
    if (y < 0)
        y = approach(y, -8, 2);
    
    if (!(room == rm10_SubHunt && y < (room_height * 0.5)))
        x = o10_Game.px;
    
    if (scrTransitionDone())
    {
        with (o10_Game)
        {
            bgmTrig = false;
            tBgm = 120;
            bgmState = BGM_STATE_OFF;
        }
        
        if (y > room_height)
        {
            if (room == rm10_SubHunt)
            {
                global.g10_playerIsDead = true;
                room_goto(rm10_SubHunt2);
            }
            else if (room == rm10_SubHunt2)
            {
                global.g10_playerIsDead = true;
                room_goto(rm10_SubHunt3);
            }
        }
        else if (y < 0)
        {
            if (room == rm10_SubHunt3)
            {
                global.g10_playerIsDead = true;
                room_goto(rm10_SubHunt2);
            }
            else if (room == rm10_SubHunt2)
            {
                global.g10_playerIsDead = true;
                room_goto(rm10_SubHunt);
            }
        }
        
        o10_Game.spawnBosses = true;
    }
}
