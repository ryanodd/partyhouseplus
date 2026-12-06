if (!visible)
    exit;

if (instance_exists(oTextBox))
    exit;

if (!instance_exists(o35b__Game))
    exit;

if (!canMove)
{
    speed = approach(speed, 0, 0.1);
    
    if (instance_place(x + hspeed, y + vspeed, obj_floor) || instance_place(x + hspeed, y + vspeed, oEnemy))
        speed = 0;
    
    if (place_meeting(x, y, obj_floor))
    {
        for (var _i = 0; _i < 8; _i++)
        {
            if (!place_meeting(x + _i, y, obj_floor))
            {
                x += _i;
                break;
            }
            else if (!place_meeting(x - _i, y, obj_floor))
            {
                x -= _i;
                break;
            }
            else if (!place_meeting(x, y + _i, obj_floor))
            {
                y += _i;
                break;
            }
            else if (!place_meeting(x, y - _i, obj_floor))
            {
                y -= _i;
                break;
            }
        }
    }
    
    exit;
}

if (!canCheck)
{
    canCheck = true;
    exit;
}

speed = 0;

if (o35b__Game.state == 1 || o35b__Game.state == -3)
    exit;

if (o35b__Game.state == 2)
{
    if (!verify(oEnemy))
    {
        miscCount = 100;
        state = -3;
        exit;
    }
    else if (ap < 1 && !verify(o35b_pHit))
    {
        canMove = false;
        
        with (o35b__Game)
            event_perform(ev_other, ev_user2);
    }
}

if (state == 100)
{
    if (!oGame.fadeOut && oGame.sprite_index == sFadeBlack)
    {
        x = warpToX;
        y = warpToY;
        set_view(x - 192, y - 108);
        o35b__Game.areaX = areaX;
        o35b__Game.areaY = areaY;
        o35b__Game.areaWidth = areaWidth;
        o35b__Game.areaHeight = areaHeight;
        state += 1;
    }
    
    exit;
}
else if (state == 101)
{
    if (!oGame.fadeIn && oGame.sprite_index == -1)
        state = 0;
    
    exit;
}

xVel = 0;
yVel = 0;
scrGetInput(0);
accelerate = false;

if (holdUp)
{
    currSpeed = approach(currSpeed, speedMax, acc);
    yVel -= currSpeed;
    accelerate = true;
    direction = 90;
}

if (holdDown)
{
    currSpeed = approach(currSpeed, speedMax, acc);
    yVel += currSpeed;
    accelerate = true;
    direction = 270;
}

if (holdLeft)
{
    faceLeft = true;
    currSpeed = approach(currSpeed, speedMax, acc);
    xVel -= currSpeed;
    accelerate = true;
    direction = 180;
}
else if (holdRight)
{
    faceLeft = false;
    currSpeed = approach(currSpeed, speedMax, acc);
    xVel += currSpeed;
    accelerate = true;
    direction = 0;
}
else
{
}

if (holdUp)
    direction = 90;
else if (holdDown)
    direction = 270;
else if (holdLeft)
    direction = 180;
else if (holdRight)
    direction = 0;

if (!accelerate)
    currSpeed = 0;

if ((sqr(xVel) + sqr(yVel)) > sqr(currSpeed))
{
    xVel *= sqrt(0.5);
    yVel *= sqrt(0.5);
}

if (instance_place(x + xVel, y, obj_floor) || instance_place(x + xVel, y, oEnemy))
    xVel = 0;

if (instance_place(x, y + yVel, obj_floor) || instance_place(x, y + yVel, oEnemy))
    yVel = 0;

x += xVel;
y += yVel;

if (state == 2)
{
    steps += (abs(xVel) + abs(yVel));
    
    if (steps >= stepsAP)
    {
        steps -= stepsAP;
        ap -= 1;
    }
    
    if (fire1pressed || fire2pressed)
    {
        if (ap > 0)
        {
            ap -= 1;
            
            if (direction == 0)
                instance_create(x + 16, y, o35b_pHit);
            else if (direction == 90)
                instance_create(x, y - 16, o35b_pHit);
            else if (direction == 180)
                instance_create(x - 16, y, o35b_pHit);
            else if (direction == 270)
                instance_create(x, y + 16, o35b_pHit);
        }
    }
    
    exit;
}

ap = apMax;

if (fire1pressed || fire2pressed)
{
    if (canCheck)
    {
        with (o35b__Game)
            scrSfx(soundCheck, 40);
        
        checkObj = -1;
        
        if (direction == 0)
            checkObj = instance_place(x + 16, y, o35b__Thing);
        else if (direction == 90)
            checkObj = instance_place(x, y - 16, o35b__Thing);
        else if (direction == 180)
            checkObj = instance_place(x - 16, y, o35b__Thing);
        else
            checkObj = instance_place(x, y + 16, o35b__Thing);
        
        if (instance_exists(checkObj))
            checkObj.activate = true;
        else
            scrDrawTextBoxSplit(scrStringManual("game_51_default_interact", 0));
        
        canCheck = false;
    }
    else
    {
        canCheck = true;
    }
}
