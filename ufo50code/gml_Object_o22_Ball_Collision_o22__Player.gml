if (o22_Game.numPlayers == 4)
{
    if (o22_Game.lastSide == LT && other.faceDir == RIGHT)
        exit;
    
    if (o22_Game.lastSide == RT && other.faceDir == LEFT)
        exit;
}

if (z > 24 || stopped > 0)
    exit;

var plyr = other.id;
var ball = id;

if (plyr.slashing && plyr.slashType == SLASH_AUTO)
    exit;

if (plyr.state == plyr.STATE_AUTO_SLASH)
    exit;

with (o22__Player)
{
    if (state == STATE_BALL_DEADLOCK && id != plyr)
        exit;
}

if (invisCount > 15)
    exit;

if (plyr.state != plyr.STATE_STUNNED)
{
    spin = 0;
    
    if (force >= plyr.statHitPower && plyr.faceDir != hitDir)
    {
        if (plyr.faceDir == LEFT)
            x = min(x, plyr.x - 24);
        else
            x = max(x, plyr.x + 24);
        
        xprevious = x;
        yprevious = y;
        z = max(z, 8);
        stopped = 8;
        
        with (plyr)
        {
            if (state != STATE_BALL_DEADLOCK)
            {
                scrSfx(sfx_crash00, 70);
                var speedRebalanced = speed / global.g22_speed;
                alarm[1] = lerp((60 - (speedRebalanced * 2) - (ball.force * 2)) + (statHitPower * 2), 20, ai);
            }
            
            stopped = 10;
            scr22_SwitchState(STATE_BALL_DEADLOCK);
        }
    }
    else if (plyr.slashing && plyr.faceDir != hitDir && invisCount > 0)
    {
        with (plyr)
        {
            xVel = 0;
            yVel = 0;
            scr22_SwitchState(STATE_STUNNED);
            stunCount = round(16 * global.g22_speedR);
            stunSprite = false;
            z = 1;
            zVel = 2;
            stopped = 16;
        }
        
        scrTextPopup(x, y, scrString("sloppy"), 60);
        
        if (plyr.faceDir == LEFT)
            x = min(x, plyr.x - 16);
        else
            x = max(x, plyr.x + 16);
        
        hspeed = -sign(x - (camera_get_view_x(view_get_camera(0)) + 192)) * 4;
        z = max(z, 16);
        stopped = 8;
        hitDir = plyr.faceDir;
    }
    else if (speed > 1 && plyr.faceDir != hitDir)
    {
        scrSfx(sfx_damage00, 70);
        
        with (plyr)
        {
            scr22_SwitchState(STATE_STUNNED);
            stunCount = round(12 * global.g22_speedR);
            stunCount *= 4;
            stunSprite = true;
            z = 1;
            zVel = 3;
            chargeCount = 0;
            
            if (rollTimer > 0)
                rollTimer = 0;
            
            if (ball.x < x)
                xVel = 1;
            else
                xVel = -1;
        }
        
        if (plyr.faceDir == RIGHT)
        {
            if (x > plyr.bbox_left)
                hspeed = 2.5;
            else
                hspeed = -2.5;
            
            o22_Game.lastSide = LT;
        }
        else
        {
            if (x < bboxRight(plyr.id))
                hspeed = -2.5;
            else
                hspeed = 2.5;
            
            o22_Game.lastSide = RT;
        }
        
        vspeed = 0;
        zVel = 5 * global.g22_speed;
        z = max(z, 16);
        stopped = 5;
        hitDir = plyr.faceDir;
        combo = max(0, combo - 2);
    }
    else if (other.stopped == 0)
    {
        var _angle = point_direction(other.x, other.y, x, y);
        direction = _angle;
        speed = 0.9;
        
        with (plyr)
        {
            if (rollTimer == 0)
            {
                stopped = 12;
                
                if (other.y < y && place_meeting(x, y - 32, o22__Wall))
                    y += 1;
                else if (other.y > y && place_meeting(x, y + 32, o22__Wall))
                    y -= 1;
            }
        }
    }
    
    scr22_AIReact();
}
