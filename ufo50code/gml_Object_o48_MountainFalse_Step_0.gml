if (!verify(o48_Game))
{
    instance_destroy();
    exit;
}

if (key == o48_Game.ITEM_SHRINK_RAY)
{
    key = -1;
    
    if (orientation == 1 || orientation == 3)
    {
        mask_index = s48_FakeTreeMask;
    }
    else
    {
        mask_index = s48_FakeTreeMaskV;
        var invisibleLog = instance_create(x + 16, y, o48_LogVerticalObstacle);
        invisibleLog.invisible = true;
    }
}

if (key == o48_Game.ITEM_PULSE_DEVICE)
{
    if (o48_Game.flashTimer && o48_Game.pX == xPos && o48_Game.pY == yPos)
    {
        scrFX(s48_EnemyDie, 0.3, x + 16, y + 16);
        instance_destroy();
    }
}

if (key == o48_Game.ITEM_BOOMERANG)
{
    if (instance_place(x, y, o48_Boomerang))
    {
        with (o48_Game)
            scrSfx(soundEnemyDie, 75);
        
        scrFX(s48_EnemyDie, 0.3, x + 16, y + 16);
        instance_destroy();
    }
}

if (key == o48_Game.ITEM_NAIL_GUN)
{
    if (instance_place(x, y, o48_Nail))
    {
        with (o48_Game)
            scrSfx(soundEnemyDie, 75);
        
        scrFX(s48_EnemyDie, 0.3, x + 16, y + 16);
        instance_destroy();
    }
}

if (key == o48_Game.ITEM_BOMB)
{
    if (collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom + 16, o48_Explosion, 0, 1))
    {
        scrFX(s48_EnemyDie, 0.3, x + 16, y + 16);
        instance_destroy();
    }
}
