timeAlive++;

if (!disableMovement)
    event_inherited();

var shooter = instance_place(x, y, o41_WallShooter);

if (verify(shooter))
{
    if (owner != shooter)
    {
        shooter.deathTimer = 16;
        deathSprite = -4;
        instance_destroy();
        exit;
    }
}

if (!scr41_OnScreen(id) && !fliesOffScreen)
    instance_destroy();

var wall = instance_place(x, y, o41__Wall);

if (verify(wall))
{
    if (owner != wall.id)
        instance_destroy();
}

if (breakOnGround)
{
    if (collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o41__Platform, 0, 0))
        instance_destroy();
    
    if (collision_rectangle(bbox_left, bbox_bottom, bbox_right, bbox_bottom + 1, o41__Wall, 0, 0))
        instance_destroy();
}
