event_inherited();
image_speed = 0;
depth = 450;
SCORE_OBJECT = true;
KNOCKDOWN_OBJECT = true;
returning = false;
spinning = true;
isDrone = false;
explodeTimer = 0;
drawShadow = false;
drawTrail = true;
tInvisible = 0;

for (var i = 0; i <= 10; i++)
{
    xTrail[i] = x;
    yTrail[i] = y;
    iTrail[i] = imageAngle;
}
