with (o42_Game)
{
    if (objective == OBJECTIVE_KO && mode == MODE_DRAFT)
    {
        other.isFlickering = true;
        other.timer++;
    }
    else
    {
        other.isFlickering = false;
    }
}

if (timer >= 32)
    instance_destroy();
