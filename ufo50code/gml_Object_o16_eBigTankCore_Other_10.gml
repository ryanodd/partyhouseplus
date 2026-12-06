if (!instance_exists(wheel[0]))
    exit;

if (!instance_exists(wheel[1]))
    exit;

var dirBase = point_direction(wheel[0].x, wheel[0].y, wheel[1].x, wheel[1].y) - 90;
dirBase = scrWrap(dirBase, 360);
xBase = round((wheel[0].x + wheel[1].x) * 0.5);
yBase = round((wheel[0].y + wheel[1].y) * 0.5);
xBaseB = round(xBase + lengthdir_x(-2, dirBase));
yBaseB = round(yBase + lengthdir_y(-2, dirBase));
var aRef = dirBase + 22.5;
rotBase = floor((aRef - 90) / 90) * 90;
imgBase = floor((aRef - 90) / 45) % 2;
var coreDist = 16 - spread;
x = round(xBase + lengthdir_x(coreDist, dirBase));
y = round(yBase + lengthdir_y(coreDist, dirBase));

for (var i = 0; i < 2; i++)
{
    var aDir = wheel[i].dir + (180 * i);
    aDir = scrWrap(aDir, 360);
    rotShoulder[i] = (90 - (90 * face)) + scrQuantize(aDir, 90, 1);
    
    if (i == 1 && (aDir % 90) != 0)
        rotShoulder[i] += 90;
    
    rotShoulder[i] = scrWrap(rotShoulder[i], 360);
    imgShoulder[i] = floor(aDir / 45) % 2;
    var _wheelSpread = 16 - (spread * 0.5);
    var _wheelDir = wheel[i].dir + (90 * face);
    xShoulder[i] = wheel[i].x + lengthdir_x(_wheelSpread, _wheelDir);
    yShoulder[i] = wheel[i].y + lengthdir_y(_wheelSpread, _wheelDir);
}

if (stateTurret > 0)
{
    for (var i = 0; i < 2; i++)
    {
        var aDir = (wheel[i].dir + (90 * face) + 30) - (60 * i);
        aDir = scrWrap(aDir, 360);
        xTurret[i] = round(xShoulder[i] + lengthdir_x(16, aDir));
        yTurret[i] = round(yShoulder[i] + lengthdir_y(16, aDir));
    }
}

xCannon = round(xBase + lengthdir_x(coreDist + 24, dirBase));
yCannon = round(yBase + lengthdir_y(coreDist + 24, dirBase));
aRef = (dirBase - 90) + 11.25;
aRef = scrWrap(aRef, 360);
rotCannon = scrQuantize(aRef, 90, 1);
imgCannon = floor(aRef / 22.5) % 4;
