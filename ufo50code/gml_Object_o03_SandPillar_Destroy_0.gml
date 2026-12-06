if (!gotHit)
    exit;

var target = instance_place(x, y + 16, o03_SandPillar);

with (target)
    alarm[0] = 15;

target = instance_place(x, y - 16, o03_SandPillar);

with (target)
    alarm[0] = 15;
