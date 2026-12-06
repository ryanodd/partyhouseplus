if (!attacking)
{
    var _move = false;
    
    if (holdLeft || holdRight || holdUp || holdDown)
        _move = true;
    
    if (_move)
    {
        var _dir = 0;
        
        if (holdUp && holdRight)
            _dir = 1;
        else if (holdUp && holdLeft)
            _dir = 3;
        else if (holdDown && holdLeft)
            _dir = 5;
        else if (holdDown && holdRight)
            _dir = 7;
        else if (holdUp)
            _dir = 2;
        else if (holdLeft)
            _dir = 4;
        else if (holdDown)
            _dir = 6;
        else if (holdRight)
            _dir = 0;
        
        direction = _dir * 45;
        sprite_index = mySprite[_dir];
        
        if (_dir > 2 && _dir < 6)
            xFace = -1;
        else
            xFace = 1;
        
        if (!isMoving)
        {
            image_index = 1;
            image_speed = 0.2;
            isMoving = true;
            tMove = 0;
        }
        
        if (tMoveAlign++ >= 8)
        {
            tMoveAlign = 0;
            
            if (direction == 0 || direction == 180)
            {
                yy = round(yy);
                var yRef = (round((yy - 8) / 16) * 16) + 8;
                
                if (yy < yRef)
                    yy++;
                else if (yy > yRef)
                    yy--;
                
                y = yy;
            }
            else if (direction == 90 || direction == 270)
            {
                xx = round(xx);
                var xRef = (round((xx - 8) / 16) * 16) + 8;
                
                if (xx < xRef)
                    xx++;
                else if (xx > xRef)
                    xx--;
                
                x = xx;
            }
        }
        
        if ((direction % 90) == 0)
        {
            scrMovX(lengthdir_x(1, direction));
            scrMovY(lengthdir_y(1, direction));
        }
        else
        {
            tMoveDiagonal = ++tMoveDiagonal % 3;
            
            if (tMoveDiagonal != 0)
            {
                if (direction == 45)
                {
                    scrMovX(1);
                    scrMovY(-1);
                }
                else if (direction == 135)
                {
                    scrMovX(-1);
                    scrMovY(-1);
                }
                else if (direction == 225)
                {
                    scrMovX(-1);
                    scrMovY(1);
                }
                else if (direction == 315)
                {
                    scrMovX(1);
                    scrMovY(1);
                }
            }
        }
    }
    else
    {
        image_index = 0;
        image_speed = 0;
        isMoving = false;
        tMoveAlign = 0;
        tMoveDiagonal = 0;
        xx = round(xx);
        yy = round(yy);
    }
    
    var _xMin = x;
    var _xMax = x;
    var _yMin = y;
    var _yMax = y;
    
    with (o44__Game)
    {
        _xMin = areaX + 32 + 8;
        _xMax = (areaX + areaWidth) - 8;
        _yMin = areaY + 8;
        _yMax = (areaY + areaHeight) - 8;
    }
    
    x = clamp(x, _xMin, _xMax);
    y = clamp(y, _yMin, _yMax);
    xx = clamp(xx, _xMin, _xMax);
    yy = clamp(yy, _yMin, _yMax);
}

xCursor = (x + lengthdir_x(18, direction)) - 8;
yCursor = (y + lengthdir_y(18, direction)) - 8;
xCursor = round(xCursor / 16) * 16;
yCursor = round(yCursor / 16) * 16;
var yClampMax = (o44__Game.areaY + (floor(o44__Game.areaHeight / 16) * 16)) - 16;
xCursor = clamp(xCursor, o44__Game.areaX + 32, (o44__Game.areaX + o44__Game.areaWidth) - 16);
yCursor = clamp(yCursor, o44__Game.areaY, yClampMax);
cursorAlert = false;

if (o44__Game.substate == 0)
{
    if (place_meeting(xCursor + 8, yCursor + 8, o44__Active) || place_meeting(xCursor + 8, yCursor + 8, o44_Bush) || place_meeting(xCursor + 8, yCursor + 8, o44_Boulder))
        cursorAlert = true;
}

if (fire1pressed)
    attacking = true;

if (attacking && fire1)
{
    scrSfx(soundWeapon[weaponLevel], 50);
    isMoving = false;
    image_index = 1;
    image_speed = 0;
    var xShot = round(x + lengthdir_x(6, direction));
    var yShot = round(y + lengthdir_y(6, direction));
    var obj = instance_create(xShot, yShot, o44__pShot);
    obj.direction = direction;
    obj.speed = 2;
    scr44_SetupEntities(0, weaponLevel, obj);
}

if (!fire1)
    attacking = false;

if (fire2pressed)
{
    if (canInteract)
    {
        image_index = 0;
        image_speed = 0;
        tCursorBlink = 0;
        cursorAlert = false;
        event_user(0);
    }
}
