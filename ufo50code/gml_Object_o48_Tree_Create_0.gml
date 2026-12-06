image_speed = 0;
visible = false;
crystalRevertTimer = 0;
scr48_SetDepth(100);
scrFlickerInit(id);

get_exploded = function()
{
    scrFX(s48_EnemyDie, 0.3, x + 16, y + 24);
    instance_destroy();
};
