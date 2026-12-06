if (state == GAMESTATE_CHARSELECT || state == GAMESTATE_GAMESTART || state == GAMESTATE_SHOP_PREP || state == GAMESTATE_SHOP || state == GAMESTATE_DIED || state == GAMESTATE_CONTINUE_JUMP)
    exit;

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
threshX = 160;
viewXLast = _xv;
viewYLast = _yv;

if (autoScroll)
{
    with (oPlayer)
    {
        if (x < _xv)
            x = _xv;
    }
    
    if (sector == 24 && _xv > ((areaX + areaWidth) - screenWidth))
    {
        autoScroll = false;
        _xv = (areaX + areaWidth) - screenWidth;
        set_xview(_xv);
        alarm[2] = -1;
    }
}
else if (sector == 18 && instance_exists(o09_PlayerAbduct))
{
    _xv = areaX;
    _yv = areaY;
    set_view(_xv, _yv);
}
else if (instance_exists(o09_PlayerEnter))
{
    _xv = areaX;
    _yv = areaY;
    set_view(_xv, _yv);
}
else if (instance_exists(oPlayer))
{
    rightPlayer = instance_nearest(_xv + 384 + 16, _yv + 112, o09__Player);
    leftPlayer = instance_nearest(_xv - 16, _yv + 112, o09__Player);
    
    if (rightPlayer.x > ((_xv + 384) - threshX) && (leftPlayer.x > _xv || leftPlayer.hp < 1))
    {
        _xv = _xv + max(1, floor(rightPlayer.hspd));
        set_xview(_xv);
    }
    
    if (leftPlayer.hp > 0)
    {
        if (leftPlayer.x <= _xv && rightPlayer.x > (_xv + 384))
            rightPlayer.x = _xv + 384;
    }
    
    if (_xv < areaX)
    {
        _xv = areaX;
        set_xview(_xv);
    }
    else if (_xv > ((areaX + areaWidth) - screenWidth))
    {
        _xv = (areaX + areaWidth) - screenWidth;
        set_xview(_xv);
    }
    
    _yv = areaY + subwayShake;
    set_yview(_yv);
    
    if (shakeCount > 0)
    {
        _yv = areaY + shakeY;
        set_yview(_yv);
    }
}

var viewXChange = _xv - viewXLast;

with (leftPlayer)
{
    if (hp < 1)
        x += viewXChange;
}

if (godMode)
{
    p1_hp = p1_hpMax;
    p2_hp = p2_hpMax;
    
    with (o09__Player)
        hp = hpMax;
}
