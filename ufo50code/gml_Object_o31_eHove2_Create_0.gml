event_inherited();
life = 6;
dropRate = 60;
dir = 0;
spd = 0;
range = 0;
rot = scrChoose(0, 90, 180, 270);

if (((floor(x / 16) * 16) % 32) == 0)
    rdir = 1;
else
    rdir = -1;

for (var i = 0; i < 2; i++)
{
    for (var j = 0; j < 3; j++)
    {
        var n = (i * 3) + j;
        orb[n] = instance_create(x, y, o31_eBullet8);
        orb[n].image_index = j;
    }
}
