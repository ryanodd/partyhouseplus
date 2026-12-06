if (instance_place(x, y, o49__Wall))
    instance_destroy();

if (instance_place(x, y, o49_Bumper))
    instance_destroy();

var otherSpike = collision_rectangle(bbox_left, bbox_top, bbox_right, bbox_bottom, o49_Spike, 0, true);

if (verify(otherSpike))
{
    if (otherSpike.owner != owner)
    {
        with (otherSpike)
            instance_destroy();
        
        instance_destroy();
    }
}

if (!scrOnScreenEx(16))
    instance_destroy();
