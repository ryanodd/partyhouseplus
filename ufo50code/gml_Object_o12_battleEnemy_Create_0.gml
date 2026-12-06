depth = -50 - floor((x - camera_get_view_x(view_get_camera(0))) / 16);
name = "MONSTER";
size = 0;
type = 0;
battleID = 0;
hp = 10;
hpMax = 10;
xp = 10;
teeth = 10;
atkMax = 5;
atk = atkMax;
numShots = 1;
defMax = 5;
def = defMax;
spdMax = 5;
spd = spdMax;
evdMax = 5;
evd = evdMax;
stunned = false;
stepForwardCount = 0;
spNum = 0;
spChance = 40;

for (i = 0; i < 4; i++)
{
    spName[i] = -1;
    spEffect[i] = 0;
}

summonType = "";
moved = false;
turnCount = 0;
shakeCount = 0;
kill = false;
killDelay = 30;
top = 0;
item1 = "HERB";
item2 = "HERB";
sfxTrig = false;
