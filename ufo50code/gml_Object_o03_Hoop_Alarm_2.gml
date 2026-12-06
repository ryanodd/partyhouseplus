instance_create(3504 + (16 * i), 176, o03_eSpikeBall);
instance_create(3600 + (16 * i), 160, o03_eSpikeBall);
instance_create(3696 + (16 * i), 144, o03_eSpikeBall);
i++;

if (i < 6)
    alarm[2] = 10;
else
    instance_create(3632, 96, o03_eSpikeBall);
