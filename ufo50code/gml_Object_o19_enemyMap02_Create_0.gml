event_inherited();

if (room == rm19_divers01)
    spawnSet = 12;
else if (room == rm19_divers02)
    spawnSet = scrChoose(12, 23);
else
    spawnSet = scrChoose(50, 51);

image_speed = 0.2;
t = scrChoose(0, 30, 60, 90);
flip = false;

if (place_meeting(x, y + 1, oBlockPar))
{
    flip = true;
    faceY = -1;
}

depth = 10;
