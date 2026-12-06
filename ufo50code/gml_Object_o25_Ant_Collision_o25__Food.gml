if (!carryFood)
{
    carryFood = true;
    
    if (isCPU)
    {
        ai = 1;
        moveCount = 20;
        state = 1;
    }
    else
    {
        scrSfx(sfx_collect04, 40);
    }
    
    with (other)
        instance_destroy();
}
