if (global.g06_inCutscene)
    exit;

var _textbox_exists = global.textboxExists;

if (global.g06_game_state == UnknownEnum.Value_100 && !_textbox_exists)
{
    ballSpeed = 0;
    
    with (o06_AimBall)
        visible = false;
    
    with (o06_pTeeHole)
    {
        o06_ScrollBall.x = x;
        o06_ScrollBall.y = y;
        
        if (state == 1)
            o06_ScrollBall.y -= min(o06_PlayerBall.tee_lerp / 2, 4) * 16;
        
        global.g06_direction_limit = 0;
        oCamera.lerp_speed = 0.2;
        oCamera.x_speed_max = 80;
        oCamera.y_speed_max = 80;
    }
    
    exit;
}

if (heightLevel == 0)
    depth = 500;
else
    depth = 50;

if (global.g06_game_state != UnknownEnum.Value_100 || _textbox_exists)
{
    o06_PlayerBall.x = x;
    o06_PlayerBall.y = y - 2 - z;
}

o06_PlayerBallOutline.x = x;
o06_PlayerBallOutline.y = y - 2 - z;

while (round(aimDir) < 0)
{
    aimDir += 360;
    aimDir = round(aimDir);
}

while (round(aimDir) >= 360)
{
    aimDir -= 360;
    aimDir = round(aimDir);
}

with (o06_AimBall)
{
    x = other.x + lengthdir_x(10 + other.powLevel, other.aimDir);
    y = (other.y + lengthdir_y(8 + other.powLevel, other.aimDir)) - 2 - other.z;
}

enum UnknownEnum
{
    Value_100 = 100
}
