if (!visible || o27__Game.state == -99 || o27__Game.state == 100)
    exit;

if (o27__Game.state == -2)
{
    if (o27__Game.tutFreeze)
        exit;
}

if (o27__Game.state == -1)
{
    scrGetInput(0);
    
    if (holdRight || holdDown)
    {
        scrBGM(bgm27_gameplay);
        o27__Game.state = 0;
        o27__Game.alarm[1] = 240;
    }
    
    exit;
}

if (skipFrame)
{
    skipFrame = false;
    exit;
}

if (eaterCount > 0)
{
    eaterCount -= 1;
    
    if (eaterCount == 50 || eaterCount == 100 || eaterCount == 150)
        scrSfx(sfx_select06, 75);
    
    if (eaterCount == 0)
    {
        with (o27__Enemy)
        {
            state = 0;
            moveCount = 120;
            moveTimer = 0;
        }
        
        multiplier = 1;
        eatMush = false;
        o27__Game.alarm[1] = 1;
    }
}

if (!global.attractMode)
    scrGetInput(0);

if (z == 0)
{
    oldDirChoice = dirChoice;
    
    if (pressRight && direction != 180)
        dirChoice = 0;
    else if (pressUp && direction != 270)
        dirChoice = 90;
    else if (pressLeft && direction != 0)
        dirChoice = 180;
    else if (pressDown && direction != 90)
        dirChoice = 270;
    else if (holdRight && !holdUp && !holdLeft && !holdDown && direction != 180)
        dirChoice = 0;
    else if (holdUp && !holdRight && !holdLeft && !holdDown && direction != 270)
        dirChoice = 90;
    else if (holdLeft && !holdUp && !holdRight && !holdDown && direction != 0)
        dirChoice = 180;
    else if (holdDown && !holdUp && !holdLeft && !holdRight && direction != 90)
        dirChoice = 270;
}

debugBackedUp = false;

if (oldDirChoice != dirChoice && moveTimer >= (16 - LATE_TURN_AMOUNT) && !turned)
{
    x -= (dcos(direction) * walkSpeed * (16 - moveTimer));
    y += (dsin(direction) * walkSpeed * (16 - moveTimer));
    moveTimer = 0;
    debugBackedUp = true;
}

if (moveTimer == 0)
{
    if (direction != dirChoice)
        turned = true;
    else
        turned = false;
    
    direction = dirChoice;
    deltaX = dcos(dirChoice) * walkSpeed;
    deltaY = -dsin(dirChoice) * walkSpeed;
    
    if (dirChoice == 90)
        dir = 0;
    else if (dirChoice == 270)
        dir = 1;
    else if (dirChoice == 180)
        dir = 2;
    else if (dirChoice == 0)
        dir = 3;
    
    moveTimer = 16;
}

if (moveTimer > 0)
{
    moveTimer -= 1;
    x += deltaX;
    y += deltaY;
    
    if (moveTimer == 0)
    {
    }
}

var i = NUM_HISTORY_STEPS - 1;

while (i > 0)
{
    xHistory[i] = xHistory[i - 1];
    yHistory[i] = yHistory[i - 1];
    i--;
}

xHistory[0] = x;
yHistory[0] = y;

for (i = 0; i < ds_list_size(followList); i++)
{
    var _follower = ds_list_find_value(followList, i);
    
    if (verify(_follower))
    {
        _follower.x = xHistory[_follower.historyIndex];
        _follower.y = yHistory[_follower.historyIndex];
    }
}

if (z == 0)
{
    if (fire1pressed && !dropOffAnim)
    {
        sprite_index = s27_PlayerDropOff;
        image_index = 0;
        dropOffAnim = true;
        
        if (!ds_list_empty(followList))
            event_perform(ev_other, ev_user0);
    }
    else if (fire2pressed)
    {
        sprite_index = s27_Player;
        dropOffAnim = false;
        oldDirChoice = dirChoice;
        
        if (z == 0)
        {
            scrSfx(sfx_jump03, 30);
            z = 1;
            zVel = jumpVel;
        }
    }
}

if (z <= 0)
{
    z = 0;
    zVel = 0;
}
else if (zVel > -4)
{
    zVel -= grav;
}

z += zVel;
