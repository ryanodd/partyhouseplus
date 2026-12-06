if (activeState == STATE_INACTIVE)
    exit;

if (rise < riseMax)
{
    rise += 0.75;
    rise = min(rise, riseMax);
}

if (abs(pushback) > 0)
{
    pushback *= 0.96;
    
    if (abs(pushback) < 1)
        pushback = 0;
}

if (state == 0)
{
    sine1 -= 3;
    sine1 = scrWrap(sine1, 360);
    sineStem = dsin(sine1) * 5;
    sine2 += 5;
    sine2 = scrWrap(sine2, 360);
    
    if (instance_exists(oPlayer))
    {
        var dirP = point_direction(x, y - rise, oPlayer.x, oPlayer.y);
        var dirReach = 90 - (angle_difference(270, dirP) * 0.5);
        
        if (abs(dirStem - dirReach) > 2)
        {
            var nudge = angle_difference(dirStem, dirReach) * 0.1;
            dirStem -= nudge;
        }
        
        dirStem = scrWrap(dirStem, 360);
        dirStem = clamp(dirStem, 90 - leanMax, 90 + leanMax);
        dirBul = point_direction(x, y, oPlayer.x, oPlayer.y);
        
        if (oPlayer.x < x)
        {
            face = -1;
            
            if (dirBul < 210)
            {
                dirBul = 200;
                image_index = 0;
            }
            else
            {
                dirBul = 220;
                image_index = 1;
            }
        }
        else
        {
            face = 1;
            
            if (dirBul < 90 || dirBul > 330)
            {
                dirBul = 340;
                image_index = 0;
            }
            else
            {
                dirBul = 320;
                image_index = 1;
            }
        }
    }
    
    if (t-- <= 0)
    {
        t = 0;
        image_index += 2;
        state++;
    }
}
else if (state == 1)
{
    t++;
    
    if ((t % 12) == 0 && scrOnScreenEx(8))
    {
        with (o24_Mas)
            scrSfx(soundPlantShot, 50);
        
        var xb = x + lengthdir_x(8, dirBul);
        var yb = y + lengthdir_y(8, dirBul);
        var bul = instance_create(xb, yb, o24_eBullet3);
        bul.direction = dirBul;
        bul.speed = 1.2;
    }
    
    if (t >= 40)
    {
        t = scrChoose(6, 7, 8) * 30;
        image_index -= 2;
        state = 0;
    }
}

x = xBase + lengthdir_x(rise, dirStem + sineStem + pushback);
y = yBase + lengthdir_y(rise, dirStem + sineStem + pushback);
var xMid = (xBase + x) * 0.5;
var yMid = (yBase + y) * 0.5;
var dirCurve = dirStem + (90 * face);

for (var i = 0; i < 4; i++)
{
    xNode[i] = round(lerp(xBase, x, i * 0.25));
    yNode[i] = round(lerp(yBase, y, i * 0.25));
    curveOff = 0;
    
    if (i == 1)
        curveOff = 6;
    else if (i == 2)
        curveOff = 8;
    else if (i == 3)
        curveOff = 6;
    
    curveOff *= ((angle_difference(dirStem, 90) / leanMax) * face);
    
    if (rise < riseMax)
        curveOff *= (rise / riseMax);
    
    xNode[i] += lengthdir_x(curveOff, dirCurve);
    yNode[i] += lengthdir_y(curveOff, dirCurve);
    var sineJiggle = dsin(sine2 + (90 * i));
    xNode[i] += sineJiggle;
}
