if (o07__Game.hp < 1 && state != UnknownEnum.Value_m99)
    hp = max(hp, 1);

if (hp < 1 && state != UnknownEnum.Value_m99)
{
    with (o07__Game)
        scrSfx(soundBossExplode, 80);
    
    muteBGM();
    blink = 280;
    alarm[11] = 1;
    alarm[2] = 1;
    invincibility = 9999;
    moveCount = 280;
    state = UnknownEnum.Value_m99;
    
    with (o07_eGravEater)
        instance_destroy();
    
    with (o07_eGravEater2)
        instance_destroy();
    
    with (o07_eBossX_Phase3_Ball)
    {
        if (state == 1)
            instance_destroy();
    }
}

o07__Game.bossHP = approach(o07__Game.bossHP, hp, 5);
h_counter += hspd;
v_counter += vspd;
var h = round(h_counter);
var v = round(v_counter);
h_counter -= h;
v_counter -= v;
var collide = false;
var slope = false;

repeat (abs(h))
{
    if (place_meeting(x + sign(h), y, obj_floor))
    {
        if (!place_meeting(x + sign(h), y - 1, obj_floor))
        {
            y -= 1;
            x += sign(h);
            slope = true;
        }
        else
        {
            collide = true;
            break;
        }
    }
    else
    {
        if (on_ground)
        {
            if (!place_meeting(x + sign(h), y + 1, obj_floor) && place_meeting(x + sign(h), y + 2, obj_floor))
                y += 1;
        }
        
        x += sign(h);
    }
}

if (collide)
    event_perform(ev_other, ev_user0);

if (slope)
    hspd = approach(hspd, 0, S_SLOPE_SLOW);

collide = false;

repeat (abs(v))
{
    if (flip)
    {
        if (vspd >= 0)
        {
            if (place_meeting(x, y + sign(v), obj_floor))
            {
                collide = true;
                break;
            }
            else
            {
                y += sign(v);
            }
        }
        else if (checkAbove())
        {
            collide = true;
            break;
        }
        else
        {
            y += sign(v);
        }
    }
    else if (vspd <= 0)
    {
        if (place_meeting(x, y + sign(v), obj_floor))
        {
            collide = true;
            break;
        }
        else
        {
            y += sign(v);
        }
    }
    else if (checkBelow())
    {
        collide = true;
        break;
    }
    else
    {
        y += sign(v);
    }
}

if (collide)
    event_perform(ev_other, ev_user1);

enum UnknownEnum
{
    Value_m99 = -99
}
