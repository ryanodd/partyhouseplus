if (!init)
{
    init = true;
    xMin = floor(x / 512) * 512;
    yMin = floor(y / 512) * 512;
    xMax = xMin + 512;
    yMax = yMin + 512;
}

if (state == 0)
{
    if (t++ == 60)
    {
        t = scrChoose(0, 30, 60, 90);
        direction = scrRandom(23) * 15;
        spd = scrIRandomRange(1, 5) * 0.1;
        state = 1;
    }
}
else if (state == 1)
{
    var xx = lengthdir_x(spd, direction);
    var yy = lengthdir_y(spd, direction);
    var _destructible = false;
    
    with (instance_place(x + xx, y, o32__Destructible))
    {
        if (!destroyed)
            _destructible = true;
    }
    
    if (!place_meeting(x + xx, y, oBlockPar) && !_destructible && !place_meeting(x + xx, y, o32_dWaterWay) && ((!place_meeting(x + xx, y, o32_Player) && !place_meeting(x + xx, y, o32__enemyPar) && (!place_meeting(x + xx, y, o32_dRoad) || place_meeting(x, y, o32_dRoad))) || zombieMode))
        x += xx;
    else
        direction = scrWrap(direction + 180, 360);
    
    _destructible = false;
    
    with (instance_place(x, y + yy, o32__Destructible))
    {
        if (!destroyed)
            _destructible = true;
    }
    
    if (!place_meeting(x, y + yy, oBlockPar) && !_destructible && !place_meeting(x, y + yy, o32_dWaterWay) && ((!place_meeting(x, y + yy, o32_Player) && !place_meeting(x, y + yy, o32__enemyPar) && (!place_meeting(x, y + yy, o32_dRoad) || place_meeting(x, y, o32_dRoad))) || zombieMode))
        y += yy;
    else
        direction = scrWrap(direction + 180, 360);
    
    t++;
    
    if ((t % 3) == 0)
        image_index++;
    
    if (t == 120)
    {
        t = scrChoose(0, 20, 40);
        state = 0;
    }
}

var _imgMin = type * 2;
var _imgMax = _imgMin + 2;
image_index = scrWrapRange(image_index, _imgMin, _imgMax);

if (place_meeting(x, y, oBlockPar))
{
    x = xprevious;
    y = yprevious;
}

if (zombieMode)
{
    var _otherDude = instance_place(x, y, o32_Dude);
    
    with (_otherDude)
    {
        if (!zombieMode)
        {
            zombieMode = true;
            sprite_index = s32_DudeZombie;
        }
    }
}

x = clamp(x, xMin, xMax);
y = clamp(y, yMin, yMax);

if (zombieMode)
{
    if (!scr32_OnScreen(128, x, y, camera_get_view_x(view_get_camera(0)), camera_get_view_y(view_get_camera(0))))
        instance_destroy();
}
