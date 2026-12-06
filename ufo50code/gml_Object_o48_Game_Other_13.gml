var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));

if (subState == 0)
{
    subState++;
    
    with (o48_Spaceman)
    {
        disableMovement = true;
        deltaX = 0;
        deltaY = 0;
    }
    
    with (o48__Enemy)
        disabled = true;
    
    with (o48__Projectile)
    {
        if (object_index == o48_Boomerang)
        {
            if (verify(o48_Spaceman))
            {
                x = o48_Spaceman.x;
                y = o48_Spaceman.y;
                visible = false;
                mute(other.soundBoomerang);
            }
        }
        else
        {
            instance_destroy();
        }
    }
    
    with (o48__Drop)
        instance_destroy();
    
    distScrolledX = 0;
    distScrolledY = 0;
    finalScrollX = _xv + (dcos(scrollDir) * ATOM_WIDTH_PIX);
    finalScrollY = _yv - (dsin(scrollDir) * ATOM_HEIGHT_PIX);
    
    with (border)
        depth = 0;
}

if (subState == 1)
{
    _xv += (SCROLL_SPEED * dcos(scrollDir));
    distScrolledX += abs(SCROLL_SPEED * dcos(scrollDir));
    _yv += (-SCROLL_SPEED * dsin(scrollDir));
    distScrolledY += abs(-SCROLL_SPEED * dsin(scrollDir));
    set_view(_xv, _yv);
    
    if (distScrolledX >= ATOM_WIDTH_PIX)
        subState++;
    
    if (distScrolledY >= ATOM_HEIGHT_PIX)
        subState++;
}

if (subState == 2)
{
    pX += dcos(scrollDir);
    pY -= dsin(scrollDir);
    pX = round(pX);
    pY = round(pY);
    futureState = STATE_PLAY;
    
    with (o48_Spaceman)
    {
        disableMovement = false;
        
        repeat (2)
        {
            var enemy = collision_rectangle(bbox_left, bbox_bottom - 15, bbox_right, bbox_bottom, o48__Enemy, false, true);
            
            with (enemy)
                instance_destroy();
        }
    }
    
    with (o48__Enemy)
    {
        disabled = false;
        pauseTimer = 48;
        deltaX = 0;
        deltaY = 0;
    }
    
    with (border)
        depth = other.BG_DEPTH - 1;
}

var _scrollDir = scrollDir;

with (o48__Drop)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48__Enemy)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48__Obstacle)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48__Friendly)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48__Pickup)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_CrystalShards)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_Explosion)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_Hazard)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_Hole)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_HoleNotObstacle)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_LogVertical)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_LogVerticalObstacle)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_Shell)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);

with (o48_UFO)
    scr48_ChunkyScrolling(_scrollDir, _xv, _yv);
