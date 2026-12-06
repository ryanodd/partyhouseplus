event_inherited();

if (puddleTimer)
{
    puddleTimer--;
    
    if (puddleTimer == 0)
        hp--;
}

if (hp <= 0 && puddleTimer <= 0)
    instance_destroy();

if (instance_place(x, y, oJTopDown_Wall))
    instance_destroy();
