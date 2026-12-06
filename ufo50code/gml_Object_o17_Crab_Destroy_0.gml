event_inherited();
var fx = instance_create(x, y - 32, o17_Debris);
fx.sprite_index = s17_CrabShell;

with (o17_bgGen)
    instance_destroy();

with (o17__Obstacle)
{
    nullDeath = true;
    instance_destroy();
}
