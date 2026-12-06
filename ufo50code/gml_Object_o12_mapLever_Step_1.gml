if (!instance_exists(o12__Game))
    exit;

if (flipped == 0)
{
    if (num == 1 && o12__Game.storyLever1 == 1)
        flipped = 1;
    else if (num == 2 && o12__Game.storyLever2 == 1)
        flipped = 1;
    else if (num == 3 && o12__Game.storyLever3 == 1)
        flipped = 1;
    else if (num == 4 && o12__Game.storyLever4 == 1)
        flipped = 1;
    else if (num == 5 && o12__Game.storyLever5 == 1)
        flipped = 1;
    else if (num == 6 && o12__Game.storyLever6 == 1)
        flipped = 1;
}
