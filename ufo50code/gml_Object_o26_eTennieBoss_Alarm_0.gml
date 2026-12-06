with (o26__Game)
    scrSfx(soundBoss1Attack, 60);

var obj = instance_create(x, y - 16, o26_shotRacket);
obj.direction = 120;
obj = instance_create(x, y - 16, o26_shotRacket);
obj.direction = 100;
obj = instance_create(x, y - 16, o26_shotRacket);
obj.direction = 80;
obj = instance_create(x, y - 16, o26_shotRacket);
obj.direction = 60;
alarm[0] = 240;
