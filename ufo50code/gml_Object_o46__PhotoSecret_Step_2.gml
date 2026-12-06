if (state == 0)
{
    if (photoed)
    {
        image_index = 1;
        
        for (var i = 1; i <= bonusCount; i++)
        {
            var balloon = instance_create(xx + xOffset, yy + yOffset, o46_Balloon);
            balloon.direction = 180 + (i * 20 * scrChoose(-1, 1)) + scrIRandomRange(-15, 15);
            balloon.speed = scrRandomRange(0.1, 0.5);
        }
        
        global.g46_secretPhotos++;
        state = 1;
    }
}
else if (state == 1)
{
    if (t++ == 1)
    {
        t = 0;
        step++;
        scrFX(s46_Sparkle, 1, x + scrIRandomRange(0, xTot), y + scrIRandomRange(0, yTot));
        
        if (step >= 15)
            state++;
    }
}
