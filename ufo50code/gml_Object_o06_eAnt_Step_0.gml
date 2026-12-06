if (scr06_EnemyHandleCutscene())
    exit;

if (state == UnknownEnum.Value_3)
{
    if (miscCount == 30)
    {
        x = ((x div 16) * 16) + 8;
        y = ((y div 16) * 16) + 8;
        ballSpeed = 0;
        
        with (myHead)
            visible = false;
        
        with (myBody)
            visible = false;
        
        with (myButt)
            visible = false;
        
        visible = false;
        
        with (instance_create(x, y, o06_FallAnim))
        {
            sprite_index = s06_AntSmall;
            image_angle = (round(other.ballDir / 90) * 90) + 90;
            alarm[1] = 60;
            depth = other.depth + 1;
        }
        
        with (instance_create(myLoop.x, myLoop.y, o06_FallAnim))
        {
            sprite_index = s06_AntSmall;
            image_angle = 180;
            image_index = 5;
            progress = -1;
            alarm[1] = 30;
            depth = other.depth + 5;
        }
    }
    else if (miscCount == 0)
    {
        myHole = instance_nearest(xstart, ystart, o06_AntHole);
        ballDir = round(point_direction(xstart, ystart, myHole.x, myHole.y) / 45) * 45;
        ballSpeed = 0;
        x = myLoop.x;
        y = myLoop.y;
        isMoving = false;
        zVel = 1;
        aimDir = ballDir;
        ballSpeed = 1;
        
        with (myHead)
            visible = true;
        
        with (myBody)
            visible = true;
        
        with (myButt)
            visible = true;
        
        visible = true;
        state = UnknownEnum.Value_0;
    }
    
    miscCount--;
    exit;
}

if (ballSpeed <= 0.1 || !isMoving)
{
    if (isMoving)
        myHole = instance_nearest(x, y, o06_AntHole);
    
    var _dir = round(point_direction(x, y, myHole.x, myHole.y) / 45) * 45;
    isMoving = false;
    ballDir -= (angle_difference(ballDir, _dir) / 5);
    
    if (!place_meeting(x + lengthdir_x(16, ballDir), y + lengthdir_y(16, ballDir), oEnemy))
        ballSpeed = approach(ballSpeed, 1, 0.1);
    else
        ballSpeed = approach(ballSpeed, 0, 0.5);
    
    aimDir = ballDir;
    
    if (position_meeting(x, y, o06_AntHole) && z == 0)
    {
        miscCount = 30;
        state = UnknownEnum.Value_3;
    }
}
else
{
    isMoving = true;
    aimDir += (ballSpeed * 20);
}

if (ballSpeed > 0 && z == 0)
    scr06_SetMovement(UnknownEnum.Value_1, max(ballSpeed - fric, 0), ballDir, false);

scr06_HandleMovement();
scr06_HandleMovementZ();

enum UnknownEnum
{
    Value_0,
    Value_1,
    Value_3 = 3
}
