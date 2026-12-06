x += face;
ysp += 0.1;

if (ysp < 0)
{
    if (!place_meeting(x, floor(y + ysp), oBlockPar))
        y += ysp;
    
    exit;
}

var _x1 = x - 3;
var _y1 = y + 4;
var _x2 = _x1 + 6;
var _y2 = ceil(_y1 + ysp);
var _ground = collision_rectangle(_x1, _y1, _x2, _y2, oBlockPar, 0, 0);
var _cliff = collision_rectangle(_x1, _y1, _x2, _y2, oCliff, 0, 0);

if (!(verify(_ground) || verify(_cliff)))
{
    y += ysp;
    exit;
}

bump++;

if (bump >= 3)
{
    instance_destroy();
    exit;
}

if (scrOnScreenEx(32))
{
    with (o24_Mas)
        scrSfx(soundBulletBounce, 20, false, false);
}

x = scrQuantize(x - 8, 16) + 8;

if (verify(_ground))
    y = _ground.y - 6;
else if (verify(_cliff))
    y = _cliff.y - 6;

ysp = -3.3;
image_index++;
