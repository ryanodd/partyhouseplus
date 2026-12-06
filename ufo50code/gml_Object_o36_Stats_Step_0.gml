if (scorePopularity)
{
    image_index = 1;
    timer = 25;
    scorePopularity = false;
}

if (scoreMoney)
{
    image_index = 2;
    timer = 25;
    scoreMoney = false;
}

if (scoreTime)
{
    image_index = 3;
    timer = 25;
    scoreTime = false;
}

timer--;

if (timer == 0)
    image_index = 0;
