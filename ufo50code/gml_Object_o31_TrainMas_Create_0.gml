state = 0;
step = 0;
t = 240;
xBG = 0;
xBG2 = 0;
spawn = false;

for (var i = 3; i >= 0; i--)
{
    xSpawnA[i] = 112 + (48 * i);
    xSpawnA[i + 4] = 112 + (48 * i);
    ySpawnA[i] = 0;
    ySpawnA[i + 4] = 200;
}

sNum = -1;
dsSpawn = ds_list_create();

for (var i = 7; i >= 0; i--)
    ds_list_set(dsSpawn, i, i);

scrShuffle(dsSpawn);
xPuff = -1;
xPuffPrev = -1;
var pit = instance_create(48, 48, o31_Pit);
pit.image_xscale = 9;
pit.visible = false;
pit = instance_create(48, 160, o31_Pit);
pit.type = 1;
pit.image_xscale = 9;
pit.visible = false;
depth = 200;
