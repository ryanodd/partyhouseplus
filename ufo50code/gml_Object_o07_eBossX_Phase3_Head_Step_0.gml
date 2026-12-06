if (scr07_CheckEnemyFreeze(true, true, false))
    exit;

with (o07_eBossX_Phase3)
{
    if (state == -99)
    {
        other.speed = 0;
        exit;
    }
}

event_inherited();

if (!instance_exists(myBody))
{
    instance_destroy();
    exit;
}

if (hp < hpPrev)
{
    with (myBody)
        hp -= (other.hpPrev - other.hp);
}

hpPrev = hp;
var _neckLength = 0;
var _distFromBod = point_distance(myBody.x + (32 * myBody.image_xscale), myBody.y + (16 * myBody.image_yscale), x, y);
var _dirFromBod = point_direction(myBody.x + (32 * myBody.image_xscale), myBody.y + (16 * myBody.image_yscale), x, y);

with (o07_eBossX_Phase3_Ball)
{
    if (state != 0)
        continue;
    
    _neckLength++;
    myBody = other.myBody;
    
    if (blink == 0)
    {
        blink = other.blink;
        alarm[11] = 4;
    }
    
    num = 10;
}

var _k = 0.5;

with (o07_eBossX_Phase3_Ball)
{
    if (state != 0)
        continue;
    
    num = _k;
    x = lerp(other.x, myBody.x + (32 * myBody.image_xscale), 1 - (_k / _neckLength)) + lengthdir_x(4, (current_time * 0.5) - (_k * 45));
    y = lerp(other.y - 8, myBody.y + (24 * myBody.image_yscale), 1 - (_k / _neckLength));
    
    with (o07_eBossX_Phase3_Ball)
    {
        if (num == (_k - 1))
        {
            if (point_distance(x, y, other.x, other.y) <= 8 && other.visible && scrChoose(1, 0))
                visible = !visible;
            else
                visible = true;
        }
    }
    
    _k++;
}

image_yscale = myBody.image_yscale;
faceLeft = myBody.faceLeft;

switch (state)
{
    case 0:
        if (_distFromBod >= (16 * _neckLength) || (y > myBody.y && image_yscale == 1) || (y < myBody.y && image_yscale == -1) || (image_xscale == -1 && x > (myBody.x - 16)) || (image_xscale == 1 && x < (myBody.x + 16)))
        {
            if (_distFromBod >= (((16 * _neckLength) + 8) * (_neckLength > 0)))
            {
                x = myBody.x + (32 * myBody.image_xscale) + lengthdir_x((16 * _neckLength) + 7, _dirFromBod);
                y = myBody.y + (16 * myBody.image_yscale) + lengthdir_y((16 * _neckLength) + 7, _dirFromBod);
            }
            
            direction -= (angle_difference(direction, point_direction(x, y, myBody.x + (32 * myBody.image_xscale), myBody.y - (16 * image_yscale)) + scrRandomRange(-20, 20)) * 0.1);
            speed = 0.5;
        }
        else
        {
            direction += lengthdir_x(1, (moveCount / moveCountMax) * 360);
        }
        
        moveCount--;
        
        if (moveCount <= 0)
        {
            if (_neckLength < 5)
            {
                if (canGrow)
                    instance_create(x, y, o07_eBossX_Phase3_Ball);
            }
            else
            {
                canGrow = false;
            }
            
            if (_neckLength == 0)
                canGrow = true;
            
            moveCount = moveCountMax;
        }
        
        break;
    
    case 1:
        break;
    
    case 2:
        x = lerp(x, myBody.x + (myBody.image_xscale * 32), 0.15);
        y = lerp(y, myBody.y - (myBody.image_yscale * 16 * _neckLength), 0.15);
        speed = 0;
        break;
    
    case 3:
        break;
}

shieldCount -= 1;

if (shieldCount <= 0)
{
    shieldCount = shieldCountMax;
    sprite_index = s07_eBossXFinal_Head;
    weakSpot = 0;
    reflectShot = false;
    image_speed = 0.25;
}
else if (shieldCount < shieldOnThresh)
{
    sprite_index = s07_eBossXFinal_HeadShielded;
    weakSpot = 4;
    reflectShot = true;
    image_speed = 1;
}
