image_speed = 0;
image_index = 1;
scr48_SetDepth(140);

initialize = function()
{
    if (instance_place(x, y - 16, o48__Obstacle) && !instance_place(x, y - 16, o48_UFO))
    {
        instance_destroy();
        exit;
    }
    
    if (!instance_place(x, y + 16, o48_Hole) && !instance_place(x, y + 16, o48_HoleNotObstacle))
    {
        instance_create(x, y, o48_HoleNotObstacle);
        instance_destroy();
        exit;
    }
    
    if (!instance_place(x, y - 16, o48_Hole))
        image_index = 0;
};
