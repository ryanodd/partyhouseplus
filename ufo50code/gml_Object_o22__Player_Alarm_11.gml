if (!sweatToggle)
{
    var obj = instance_create(x - 4, y - 16, oFX_Sweat);
    obj.direction = 135;
    obj.speed = 1;
}
else
{
    var obj = instance_create(x + 4, y - 16, oFX_Sweat);
    obj.direction = 45;
    obj.speed = 1;
}

sweatToggle = !sweatToggle;

if (sprite_index == sprLose)
    alarm[11] = 20;
else
    sweatToggle = true;
