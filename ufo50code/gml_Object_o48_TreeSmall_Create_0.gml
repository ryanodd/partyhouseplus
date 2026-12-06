image_speed = 0;
scr48_SetDepth(100);

get_exploded = function()
{
    scrFX(s48_EnemyDie, 0.3, x + 8, y + 16);
    instance_destroy();
};
