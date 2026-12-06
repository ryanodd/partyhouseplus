if (global.g06_game_state == UnknownEnum.Value_100 && tee_lerp > 1 && (round(tee_lerp * 100) % 2) == 0)
    gpu_set_fog(true, global.palette[0], 0, 1);

var _x = round(x + lengthdir_x(min(2, wobble * 0.5), wobble * 60));
var _z = o06_zPlayer.z;

if (o06_zPlayer.ballSpeed == 0)
{
    draw_sprite(sprite_index, 0, _x, y);
}
else
{
    image_speed = min(0.1 * o06_zPlayer.ballSpeed, 1);
    draw_sprite(sprite_index, image_index, _x, y);
}

var _prevDefault = defaultBallSprite;

if (o06_zPlayer.heightLevel == 0 || !place_meeting(x, y, o06_Bridge))
{
    if (position_meeting(x, y, o06_RoughGrass) && _z == 0)
    {
        if (room == rm06_Golfania2)
        {
            draw_sprite_ext(s06_InGrass, 0, x, y, 1 - (2 * sign((((x + y) div 8) % 2) == 0)), 1, 0, c_white, 1);
            defaultBallSprite = s06_PlayerBall_Green;
        }
        else
        {
            draw_sprite_ext(s06_InGrassCave, 0, x, y, 1 - (2 * sign((((x + y) div 8) % 2) == 0)), 1, 0, c_white, 1);
            defaultBallSprite = s06_PlayerBall_Purple;
        }
    }
    else if (position_meeting(x, y, o06_SandTrap) && _z == 0)
    {
        draw_sprite_ext(s06_InSand, 0, x, y + 2, 1 - (2 * sign((((x + y) div 8) % 2) == 0)), 1, 0, c_white, 1);
        defaultBallSprite = s06_PlayerBall_Sandy;
    }
    else if (position_meeting(x, y + 6, o06_Water) && _z == 0)
    {
        draw_sprite_ext(s06_InWater, 0, x, y + 2, 1 - (2 * sign((((x + y) div 8) % 2) == 0)), 1, 0, c_white, 1);
        defaultBallSprite = s06_PlayerBall;
    }
    else if (_z == 0)
    {
        defaultBallSprite = s06_PlayerBall;
    }
}
else if (_z == 0)
{
    defaultBallSprite = s06_PlayerBall;
}

if (_prevDefault != defaultBallSprite && sprite_index == _prevDefault)
    sprite_index = defaultBallSprite;

gpu_set_fog(false, global.palette[0], 0, 1);

enum UnknownEnum
{
    Value_100 = 100
}
