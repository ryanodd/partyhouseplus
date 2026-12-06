if (state == 10)
{
    if (t++ >= 90)
    {
        t = 0;
        image_index++;
        
        if (image_index >= 2)
        {
            var levend = instance_create(x, y, o46_LevelEnd);
            levend.bonusTimer = bonusTimer;
            levend.state = 0;
            state++;
        }
    }
}
