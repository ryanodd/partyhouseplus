if (state == 1)
{
    speed = 0;
    y = o15_SpikeRoller.y - 16;
}

if (hp < 1 || trueHP < 1)
    instance_destroy();
