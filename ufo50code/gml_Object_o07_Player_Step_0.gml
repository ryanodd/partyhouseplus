if (scr07_CheckPlayerSkip())
    exit;

scrGetInput(0);

if (!verify(o07__Game))
    exit;

if (scr07_CheckPlayerInteract())
    exit;

for (var i = 0; i < 4; i++)
    modLoad[i] = 0;

for (var i = 0; i < 4; i++)
{
    if (o07__Game.modSlot[i] == 1)
        modLoad[0]++;
    
    if (o07__Game.modSlot[i] == 2)
        modLoad[1]++;
    
    if (o07__Game.modSlot[i] == 3)
        modLoad[2]++;
    
    if (o07__Game.modSlot[i] == 4)
        modLoad[3]++;
}

if (invincibility > 0)
    invincibility -= 1;

if (stableFlipCount > 0)
    stableFlipCount -= 1;

blink = max(blink - 1, 0);

if (blink == 0)
    blinkToggle = true;

o07__Game.heatArea = false;

if (place_meeting(x, y, o07_eHeatRoom))
    o07__Game.heatArea = true;

mask_index = s07_pMaskStand;

if (flipqueue == -1 && !place_meeting(x, y, obj_jumpthrubox))
{
    flipqueue = 0;
    flip = true;
}
else if (flipqueue == 1 && !place_meeting(x, y, obj_jumpthrubox))
{
    flipqueue = 0;
    flip = false;
}

scr07_PlayerHandleMovement();
scr07_PlayerHandleShot();
leechFrom = -4;

if (o07__Game.modSlot[2] == 2 && leechNum == -1)
{
    with (o07_pDrone)
    {
        if (verify(isHacking))
        {
            other.leechFrom = isHacking;
            other.leechPosX = x;
            other.leechPosY = y;
        }
    }
    
    if (other.leechFrom == -4)
    {
        with (o07__Enemy)
        {
            if (object_index != o07_eElec && object_index != o07_eElecGen && !noLeech)
            {
                if (other.leechFrom == -4)
                {
                    if (point_distance(x, y, other.x, other.y) < 128 && collision_line(x, y, other.x, other.y, obj_floor, 0, 0) == -4)
                        other.leechFrom = id;
                }
                else if (point_distance(x, y, other.x, other.y) < point_distance(other.leechFrom.x, other.leechFrom.y, other.x, other.y) && collision_line(x, y, other.x, other.y, obj_floor, 0, 0) == -4)
                {
                    other.leechFrom = id;
                }
            }
        }
        
        with (o07__EnemyMoveable)
        {
            if (other.leechFrom == -4)
            {
                if (point_distance(x, y, other.x, other.y) < 128 && collision_line(x, y, other.x, other.y, obj_floor, 0, 0) == -4)
                    other.leechFrom = id;
            }
            else if (point_distance(x, y, other.x, other.y) < point_distance(other.leechFrom.x, other.leechFrom.y, other.x, other.y) && collision_line(x, y, other.x, other.y, obj_floor, 0, 0) == -4)
            {
                other.leechFrom = id;
            }
        }
    }
}

var _is = 0.5;
image_speed = 0;

if (on_ground)
{
    if (instance_exists(oTextBox))
    {
        image_index = 0;
    }
    else if (hspd != 0)
    {
        _is = 0.1;
        sprite_index = s07_pRun;
    }
    else
    {
        sprite_index = s07_pStand;
    }
}
else if (tumbled == 0)
{
    if (elecCount > 20)
    {
        sprite_index = s07_pElecField;
    }
    else if (flip)
    {
        if (vspd != 0)
        {
            if (vspd > 0)
                sprite_index = s07_pJump;
            else
                sprite_index = s07_pFall;
        }
    }
    else if (vspd != 0)
    {
        if (vspd < 0)
            sprite_index = s07_pJump;
        else
            sprite_index = s07_pFall;
    }
}

if (sprite_index == s07_pJump || sprite_index == s07_pRun || sprite_index == s07_pFall || sprite_index == s07_pStand)
    image_index = ((image_index + _is) % (sprite_get_number(sprite_index) / 3)) + (floor(sprite_get_number(sprite_index) / 3) * (o07__Game.modSlot[0] == 2 && o07__Game.modSlot[3] == 2));

image_speed = _is;
