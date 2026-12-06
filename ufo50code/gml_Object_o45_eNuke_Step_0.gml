with (o45__Game)
{
    if (modeTransition != 0 || state != 4)
        exit;
}

event_inherited();

if (state == -99)
{
    vspd = min(vspd + 0.1, 0.5);
    y += vspd;
    exit;
}

switch (state)
{
    case 0:
        x = max(x - 1, xposition);
        
        if (x == xposition)
        {
            if (moveCount-- <= 0)
            {
                state = 1;
                moveCount = 120;
                alarm[0] = 360;
            }
        }
        
        break;
    
    case 1:
        vspd = 0;
        
        if (moveCount > 80)
        {
            y += lengthdir_y(2, moveCount * 90);
        }
        else
        {
            x = lerp(x, xposition + 96, 0.1);
            
            if ((moveCount % 4) == 2)
            {
                if (!sfxTrig)
                {
                    with (o45__Game)
                        scrSfx(soundNukeBoost, 70);
                    
                    sfxTrig = true;
                }
                
                with (instance_create(x, y + scrIRandomRange(-16, 16), o45_eBullet))
                {
                    sprite_index = s45_eNukeBlast;
                    direction = 180;
                    speed = max(other.moveCount * 0.1, 2);
                    image_index = scrIRandomRange(0, 3);
                    z = 0;
                }
            }
        }
        
        if (moveCount-- <= 0)
        {
            state = 2;
            moveCount = 120;
            
            if (alarm[0] == -1)
                alarm[0] = 360;
        }
        
        break;
    
    case 2:
        x = approach(x, xposition, 1);
        
        if (moveCount > 20)
        {
            if ((o45__pHux.y > y || (abs(o45__pHux.y - y) < 16 && vspd < -0.5) || y > ((camera_get_view_y(view_get_camera(0)) + 216) - 64)) && y > (camera_get_view_y(view_get_camera(0)) + 64))
                vspd = max(vspd - 0.1, -2);
            else
                vspd = min(vspd + 0.1, 2);
        }
        else
        {
            vspd = approach(vspd, sign(vspd) * 0.5, 0.1);
        }
        
        y = clamp(y + vspd, o45__Game.areaY + 32, (o45__Game.areaY + o45__Game.areaHeight) - 32);
        
        if (y == (o45__Game.areaY + 32) || y == ((o45__Game.areaY + o45__Game.areaHeight) - 32))
            vspd *= -1;
        
        if (moveCount-- <= 0)
        {
            sfxTrig = false;
            state = scrChoose(1, 3);
            
            if (hp < (hpMax * 0.5))
            {
                state = scrChoose(state, 4);
                
                if (state == 4)
                    moveCount = 0;
            }
            else
            {
                moveCount = 120;
            }
            
            if (alarm[0] == -1)
                alarm[0] = 360;
        }
        
        break;
    
    case 3:
        x = approach(x, xposition, 1);
        y = clamp(y + vspd, o45__Game.areaY + 32, (o45__Game.areaY + o45__Game.areaHeight) - 32);
        
        if (y == (o45__Game.areaY + 32) || y == ((o45__Game.areaY + o45__Game.areaHeight) - 32))
            vspd *= -1;
        
        if (moveCount-- <= 0)
        {
            sfxTrig = false;
            state = scrChoose(1, 2);
            moveCount = 120;
            
            if (alarm[0] == -1)
                alarm[0] = 360;
        }
        
        break;
    
    case 4:
        image_index = 1;
        
        if (x > (o45__Game.areaX - 96))
        {
            moveCount++;
            x = approach(x, o45__Game.areaX - 96, min(2, moveCount * 0.1));
            
            if (x == (o45__Game.areaX - 96))
            {
                moveCount = 120;
            }
            else if ((moveCount % 20) == 0)
            {
                with (o45__Game)
                    scrSfx(soundNukeShot, 50);
                
                var _l = ((moveCount div 20) % 2) * 2;
                
                for (var i = _l; i < (2 + _l); i++)
                {
                    with (instance_create(x + 144 + (96 * (i div 2)), (y - 24) + (48 * (i % 2)), o45_eBullet))
                    {
                        if ((i % 2) == 0)
                            direction = 90;
                        else
                            direction = 270;
                        
                        speed = 2;
                        sprite_index = s45_eFireball;
                    }
                }
            }
        }
        else if (moveCount-- <= 0)
        {
            state = 3;
            moveCount = 120;
            image_index = 0;
            
            if (alarm[0] == -1)
                alarm[0] = 360;
        }
        
        break;
}
