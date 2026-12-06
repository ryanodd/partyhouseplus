if (!objOnWatch)
    exit;

if (!objArmed)
    exit;

var gatX, gatY, gatAng;

if (objFaceDirection == RIGHT)
{
    gatX = 20;
    gatY = 4;
    gatAng = 0;
}
else
{
    gatX = -4;
    gatY = 4;
    gatAng = 180;
}

scr13_ObjectFire(gatX, gatY, gatAng);
