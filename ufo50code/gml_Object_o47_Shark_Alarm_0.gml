if (shots == 0)
{
    with (o47_Control)
        scrSfx(soundSharkShoot, 60);
}

if (spawnSide == 1)
    teethstart = room_width - 32;
else
    teethstart = 32;

var _x;

if (!odd)
    _x = teethstart + (32 * -spawnSide) + (64 * (shots * -spawnSide));
else
    _x = teethstart + (64 * (shots * -spawnSide));

var _y = ystart + 32;
instance_create(_x, _y, o47_SharkTooth);

if (shots == 0)
{
    image_index = 1;
    alarm[2] = 30;
}

shots++;
alarm[0] = 5;
var _checkshotnum;

if (odd)
    _checkshotnum = 6;
else
    _checkshotnum = 5;

if (shots >= _checkshotnum)
{
    shots = 0;
    
    if (odd)
        shotloop++;
    
    odd *= -1;
    alarm[0] = 60;
    
    if (shotloop >= shotloopend)
    {
        alarm[0] = 0;
        alarm[1] = 60;
    }
}
