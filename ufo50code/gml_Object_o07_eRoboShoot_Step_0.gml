if (instance_exists(oTextBox) || (verify(o07__Game) && o07__Game.state != 0) || (verify(o07_Player) && o07_Player.sprite_index == s07_pRespawn))
{
    x -= hspeed;
    y -= vspeed;
    image_index -= image_speed;
    exit;
}

event_inherited();
var _isFleeing = false;

if (instance_exists(o07_Player))
{
    if (point_distance(x, y, o07_Player.x, o07_Player.y) < (96 + (32 * (hp < (maxHP * 0.5)))) || ((point_distance(x, y, o07_Player.x, o07_Player.y) < (180 + (48 * (hp < (maxHP * 0.5)))) && (speed == 2.5 || isShooting)) && (abs(y - o07_Player.y) <= 64 || abs(y - o07_Player.y) <= 48)))
    {
        _isFleeing = true;
        
        if (!isShooting)
        {
            if (o07_Player.x < x)
                hspeed = 2.5;
            else
                hspeed = -2.5;
        }
        else
        {
            speed = 0;
        }
    }
    else
    {
        speed = 1;
        isShooting = false;
    }
}
else
{
    speed = 1;
    isShooting = false;
}

if (state == 0)
{
    if (hspeed > 0)
        faceLeft = false;
    else if (hspeed < 0)
        faceLeft = true;
    
    if (isShooting)
    {
        if (instance_exists(o07_Player))
        {
            if (o07_Player.x < x)
                faceLeft = true;
            else
                faceRight = true;
        }
        
        moveCount = max(moveCount - 1, 0);
        
        if (moveCount == 0)
        {
            with (o07__Game)
                scrSfx(soundEnemyShot, 40, false, false);
            
            var obj = instance_create(x + (8 * image_xscale), y, o07__EnemyShot);
            obj.direction = (90 - (90 * image_xscale)) + scrIRandomRange(-10, 10);
            obj.speed = 1;
            moveCount = 50;
        }
        
        exit;
    }
    
    if (place_meeting(x + hspeed, y, obj_floor) || place_meeting(x + hspeed, y, obj_jumpthru) || place_meeting(x + hspeed, y, o07_zDoor) || place_meeting(x + hspeed, y, o07__ExitArea))
    {
        faceLeft = !faceLeft;
        
        if (!_isFleeing)
        {
            hspeed *= -1;
        }
        else
        {
            isShooting = true;
            hspeed = 0;
        }
    }
    
    if (faceLeft)
    {
        if (!place_meeting((x - 16) + hspeed, y + (8 * image_yscale), obj_floor) && !place_meeting((x - 16) + hspeed, y + (8 * image_yscale), obj_jumpthru))
        {
            faceLeft = !faceLeft;
            
            if (!_isFleeing)
            {
                hspeed *= -1;
            }
            else
            {
                isShooting = true;
                hspeed = 0;
            }
        }
    }
    else if (!place_meeting(x + 16 + hspeed, y + (8 * image_yscale), obj_floor) && !place_meeting(x + 16 + hspeed, y + (8 * image_yscale), obj_jumpthru))
    {
        faceLeft = !faceLeft;
        
        if (!_isFleeing)
        {
            hspeed *= -1;
        }
        else
        {
            isShooting = true;
            hspeed = 0;
        }
    }
}
