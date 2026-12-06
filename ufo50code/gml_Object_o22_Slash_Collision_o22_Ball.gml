var ball = other.id;
var ballStopped = false;

if (o22_Game.state != o22_Game.STATE_PLAY_BALL || o22_Game.substate != o22_Game.SUB_PLAY)
    exit;

if (!verify(slashFrom))
    exit;

if (ball.z > 24 || ball.stopped > 0)
    exit;

with (slashFrom)
    weaponTapTimer = 0;

if (ball.spin > 0 || ball.flameCount > 0)
{
    mute(sfx_spin01);
    scrSfx(sfx_die02, 58);
}

instance_create(ball.x, ball.y, oFX_Pow);
ball.stopped = 8;

if (global.g22_enforceRules)
{
    if (o22_Game.onServe && ball.hitDir == faceDir)
        scr22_Penalty(slashFrom.team, scrString("serve_interference"), -1);
}

o22_Game.onServe = false;
ball.z = clamp(ball.z, 0, 16);
ball.zVel = 3;
ball.zAcc = ball.Z_GRAVITY;
ball.spin = 0;
ball.hitDir = faceDir;
var faceAngle = 180;

if (faceDir == RIGHT)
    faceAngle = 0;

var _spd_target = min(4 + ball.combo, 8) + (slashFrom.statHitPower - 2);

if (ball.speed > _spd_target)
    ball.speed = approach(ball.speed, _spd_target, 1);
else
    ball.speed = _spd_target;

ball.hspeed = faceDir * max(abs(ball.hspeed), 2);
ball.direction -= clamp(angle_difference(ball.direction, faceAngle) * 0.5, -15, 15);
NO_AIM = -1;
STOP_BALL = -2;
var aimAngle = NO_AIM;

if (faceDir == LEFT)
{
    if (left && up)
        aimAngle = 162;
    else if (left && down)
        aimAngle = 198;
    else if (left)
        aimAngle = 180;
    else if (up)
        aimAngle = 144;
    else if (down)
        aimAngle = 216;
    else if (right && slashType == SLASH_NORMAL)
        aimAngle = STOP_BALL;
}
else if (right && up)
{
    aimAngle = 18;
}
else if (right && down)
{
    aimAngle = 342;
}
else if (right)
{
    aimAngle = 0;
}
else if (up)
{
    aimAngle = 36;
}
else if (down)
{
    aimAngle = 324;
}
else if (left && slashType == SLASH_NORMAL)
{
    aimAngle = STOP_BALL;
}

if (aimAngle == STOP_BALL)
{
    if (faceDir == LEFT)
        ball.hspeed = ((camera_get_view_x(view_get_camera(0)) + 32) - ball.x) / 56 / (global.g22_speed + 0.2);
    
    if (faceDir == RIGHT)
        ball.hspeed = ((camera_get_view_x(view_get_camera(0)) + 384) - 32 - ball.x) / 56 / (global.g22_speed + 0.2);
    
    ball.vspeed = 0;
    ball.zVel = 8;
    ball.combo = 0;
    ballStopped = true;
}
else if (aimAngle != NO_AIM)
{
    var angleShift = angle_difference(ball.direction, aimAngle);
    angleShift *= (slashFrom.statControl / 3);
    ball.direction -= angleShift;
}

if (slashFrom.yVel != 0)
{
    ball.spin = sign(slashFrom.yVel) * (slashFrom.statControl - 0.5) * (ball.speed / 4);
    ball.spinActive = false;
    ball.zVel *= 0.5;
}

if (slashFrom.xVel != 0 && slashFrom.yVel == 0)
{
    if (!(sign(slashFrom.xVel) == sign(ball.hspeed) && aimAngle == STOP_BALL))
    {
        ball.hspeed += 2 * sign(slashFrom.xVel);
        ball.vspeed = 0;
    }
}

if (sprite_index == s22_SlashFire)
{
    if (up)
        ball.spin = -0.5;
    else if (down)
        ball.spin = 0.5;
    else
        other.spin = 0;
    
    ball.speed = 10.5;
    ball.z = 0;
}
else if (sprite_index == s22_KnifeFire)
{
    ball.spin = 0;
    
    if (up)
    {
        ball.vspeed = -6;
        ball.spin = -3;
    }
    else if (down)
    {
        ball.vspeed = 6;
        ball.spin = 3;
    }
    
    ball.alarm[2] = chargeCount * 15;
    
    if (!up && !down)
        ball.speed = 7 + chargeCount;
    else
        ball.speed = 6 + chargeCount;
}
else if (sprite_index == s22_Slash2Fire)
{
    ball.speed = 8;
    var _dir = 90 - (90 * faceDir);
    ball.direction -= clamp(angle_difference(ball.direction, _dir), -25, 25);
    ball.spin = 0;
    var _f = sign(-angle_difference(other.direction, point_direction(ball.x, ball.y, camera_get_view_x(view_get_camera(0)) + 192, camera_get_view_y(view_get_camera(0)) + 108))) * 20;
    var _g = sign(_f);
    
    for (var _a = 1; _a < (chargeCount + 1); _a++)
    {
        var obj = instance_create(o22_Ball.x, o22_Ball.y, o22_BallFake);
        
        if (ball.direction < 90 || other.direction > 270)
        {
            if ((other.direction + (_a * _f)) > 75 && (other.direction + (_a * _f)) < 285)
            {
                _f = -_f;
                _g = sign(_f);
            }
        }
        else if ((other.direction + (_a * _f)) < 105 || (other.direction + (_a * _f)) > 255)
        {
            _f = -_f;
            _g = sign(_f);
        }
        
        obj.direction = ball.direction + (_g * _f);
        obj.speed = ball.speed;
        obj.visible = true;
        obj.spin = 0;
        obj.stopped = ball.stopped;
        obj.combo = ball.combo;
        obj.z = ball.z;
        obj.zVel = ball.zVel;
        obj.flameCount = 50;
        _g += 1;
    }
}
else if (sprite_index == s22_StrikeFire)
{
    ball.speed = 6 + (chargeCount * 2);
    var _dir = 90 - (90 * faceDir);
    ball.direction -= angle_difference(ball.direction, _dir) * (chargeCount / 4);
    ball.z = 4;
    ball.spinActive = false;
    ball.spin = -(30 + (max(0, chargeCount - 1) * 20));
    ball.alarm[4] = 30 + scrIRandom(10);
    _specialhit = true;
}
else if (sprite_index == s22_BladeFire)
{
    if (up)
        ball.spin = -2;
    else if (down)
        ball.spin = 2;
    
    ball.invisCount = 30 + (20 * chargeCount);
    ball.speed = 6;
}
else if (sprite_index == s22_SpearFire)
{
    ball.alarm[1] = 10;
    ball.alarm[2] = 20 + chargeCount;
    ball.speed = 8 + chargeCount;
    ball.vspeed = 0;
    
    if (up)
        ball.spin = chargeCount - 1;
    
    if (down)
        ball.spin = -(chargeCount - 1);
    
    x += (16 * faceDir);
}

if (slashType == SLASH_SPECIAL)
{
    ball.flameCount = 50;
    ball.force = slashFrom.statHitPower;
    
    if (faceDir == LEFT)
        ball.hspeed = min(-1, other.hspeed);
    else
        ball.hspeed = max(1, other.hspeed);
}
else
{
    ball.alarm[1] = -1;
    ball.alarm[2] = -1;
    
    if (ball.spin != 0)
        scrSfx(sfx_spin01, 55);
}

with (o22_Ball)
{
    speed *= global.g22_speed;
    zVel *= global.g22_speed;
}

scr22_AIReact();

if ((o22_Game.lastSide != LT && slashFrom.faceDir == RIGHT) || (o22_Game.lastSide != RT && slashFrom.faceDir == LEFT))
{
    o22_Game.rallyHits += 1;
    
    if (o22_Game.rallyHits == 8)
        o22_Ref.alarm[11] = 1;
    
    if (slashType == SLASH_NORMAL)
    {
        with (slashFrom)
        {
            ammoRechargeCount++;
            
            if (ammoRechargeCount >= ammoRechargeMax)
            {
                scr22_AmmoChange(1);
                ammoRechargeCount = 0;
            }
        }
    }
}

if (!ballStopped)
    ball.combo = min(ball.combo + 1, 8);

o22_Game.lastHitterOverall = slashFrom.num;
o22_Game.lastHitter[slashFrom.team] = slashFrom.num;
o22_Game.lastSide = slashFrom.team;

if (!ballStopped)
    o22_Game.stallTime = 0;
