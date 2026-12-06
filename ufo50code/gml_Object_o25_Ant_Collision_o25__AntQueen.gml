if (other.type == type)
{
    if (carryFood)
    {
        other.food += 1;
        carryFood = false;
        
        if (isCPU)
        {
            state = 0;
            moveCount = 20;
        }
        else
        {
            scrSfx(sfx_deposit00, 50);
        }
    }
}
else if (point_distance(x, y, other.x, other.y) <= 18)
{
    if (isCPU)
    {
        if (ai == AI_ATTACK_QUEEN)
        {
            if (moveCount > 0)
            {
                moveCount -= 1;
            }
            else
            {
                instance_create(x, y, oFX_Pow);
                other.shakeCount = 20;
                other.hp -= 1;
                moveCount = 20;
            }
        }
        else
        {
            speed = 0;
            scr25_SetAntAI(AI_ATTACK_QUEEN, 20);
        }
    }
    else if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        instance_create(x, y, oFX_Pow);
        other.shakeCount = 20;
        other.hp -= 1;
        moveCount = 20;
    }
}
