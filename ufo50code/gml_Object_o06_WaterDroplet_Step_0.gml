if (z > 0)
{
    z = max(z - (128 / max(z, 1)), 0);
    exit;
}

with (o06_zPlayer)
{
    if (isMoving)
    {
        other.trackingPlayer = true;
    }
    else if (other.trackingPlayer)
    {
        other.water_turns--;
        other.trackingPlayer = false;
    }
}

if (bounceCount > 0)
    instance_destroy();

if (water_turns <= 0)
    instance_destroy();

image_index = 3 - water_turns;
