if (instance_exists(oTextBox))
    exit;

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
    else if (place_meeting(x + sign(h), y, o07_zDoorBlock))
    {
        collide = true;
        break;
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

scr07_PlayerHandleEnemyCollisions();
scr07_PlayerHandleCollectibles();

if (instance_exists(o07__Game))
{
    if (justCreated && o07__Game.tileFlicker > 0)
    {
        justCreated = false;
        yLand = y;
        yLandPrev = y;
    }
}
