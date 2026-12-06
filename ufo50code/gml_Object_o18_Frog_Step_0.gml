if (tBlink > 0)
    tBlink--;

if (instance_exists(oTextBox))
    exit;

if (o18__Game.state == -1)
    exit;

if (o18__Game.state == 100 || o18__Game.state == 101)
{
    if (moveTimer > 0)
    {
        moveTimer -= 1;
        x += deltaX;
        y += deltaY;
    }
    
    exit;
}

if (moveTimer > 0)
{
    moveTimer -= 1;
    x += deltaX;
    y += deltaY;
}
else
{
    move_snap(16, 16);
}

var _xv = camera_get_view_x(view_get_camera(0));
var _yv = camera_get_view_y(view_get_camera(0));
var leftBorder = _xv + 112;
var rightBorder = (_xv + 384) - 32;
var upBorder = _yv + 16;
var downBorder = (_yv + 216) - 24;

if (tx < 0)
{
    if ((x - 16) < leftBorder || instance_place(x - 16, y, obj_floor))
        tx = 0;
}
else if (tx > 0)
{
    if ((x + 16) > rightBorder || instance_place(x + 16, y, obj_floor))
        tx = 0;
}

if (ty < 0)
{
    if ((y - 16) < upBorder || instance_place(x, y - 16, obj_floor))
        ty = 0;
}
else if (ty > 0)
{
    if ((y + 16) > downBorder || instance_place(x, y + 16, obj_floor))
        ty = 0;
}

if (deltaX < 0)
    sprite_index = s18_FrogStandL;
else if (deltaX > 0)
    sprite_index = s18_FrogStandR;
else if (deltaY < 0)
    sprite_index = s18_FrogStandU;
else if (deltaY > 0)
    sprite_index = s18_FrogStandD;

if (tx != 0 || ty != 0)
{
    obj = instance_position(x + (tx * 16), y + (ty * 16), o18__Block);
    o18__Game.currFrogTX = tx;
    o18__Game.currFrogTY = ty;
    o18__Game.currFrogTD = td;
    
    if (verify(obj))
    {
        if (obj.color != 10)
        {
            add = false;
            
            with (obj)
            {
                if (scr18_BlockMove(o18__Game.currFrogTD))
                {
                    moveTimer = 16;
                    deltaX = o18__Game.currFrogTX;
                    deltaY = o18__Game.currFrogTY;
                    
                    if (color == -2 && !add)
                        sub = true;
                    else
                        sub = false;
                }
            }
            
            if (obj.moveTimer > 0)
            {
                moveTimer = 16;
                deltaX = tx;
                deltaY = ty;
            }
        }
    }
    else
    {
        obj = instance_position(x + (tx * 16), y + (ty * 16), o18__OneWay);
        b = true;
        
        if (verify(obj))
        {
            if ((obj.direction - 180) == td)
                b = false;
            else if ((td - 180) == obj.direction)
                b = false;
        }
        
        obj = instance_position(x + (tx * 16), y + (ty * 16), o18_Door);
        
        if (verify(obj))
        {
            if (!obj.open)
                b = false;
        }
        
        obj = instance_position(x + (tx * 16), y + (ty * 16), o18_Frog);
        
        if (verify(obj))
            b = false;
        
        obj = instance_position(x + (tx * 16), y + (ty * 16), o18_Player);
        
        if (verify(obj))
            b = false;
        
        if (b)
        {
            moveTimer = 16;
            deltaX = tx;
            deltaY = ty;
        }
    }
    
    tx = 0;
    ty = 0;
    td = 0;
}
