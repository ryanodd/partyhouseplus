if (state == 0)
{
    if (x == (origX - 384))
    {
        state = 1;
        depth = 1001;
        
        with (o45_ShmupRoad)
        {
            y += 224;
            state = 1;
        }
    }
}
else
{
    speed = 0;
}
