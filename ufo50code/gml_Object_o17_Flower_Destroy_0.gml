event_inherited();

with (o17__EnemyShot)
    instance_destroy();

with (o17_Fly)
    instance_destroy();

scrSfx(sfx_explosion08, 81);

with (o17__Game)
    alarm[11] = 1;
