if (!instance_exists(o29_Game))
    exit;

if (o29_Game.state == o29_Game.STATE_LEVEL_GEN)
    exit;

image_index = type - 1;

if (open)
{
    var gate = instance_create(x, y, o29_BlockGateOpen);
    
    with (gate)
        type = other.type;
    
    instance_destroy();
}
