if (phase == 1)
{
    if (instance_place(x, y, oPlayer))
    {
        if (instance_exists(o03_Mas))
            o03_Mas.coffeeCount++;
        
        scr03_Score(500);
        instance_destroy();
    }
}
