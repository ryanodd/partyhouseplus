for (var i = 0; i < 5; i++)
{
    if (stepped && footCount == 0)
        scrSfx(sndBubble[scrIRandomRange(0, 3)], 20);
    
    obj = instance_create(x + 8, y + 8, o15_BubblePuff);
    obj.direction = rand(1, 360);
    obj.speed = rand(1, 10) / 10;
}

if (rand(1, 3) == 1)
    instance_create(x + 8, y + 8, oFX_BubbleSmall);
