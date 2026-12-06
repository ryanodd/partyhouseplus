if (isCPU && point_distance(x, y, other.x, other.y) <= 26)
{
    speed = 0;
    
    if (ai == AI_ATTACK_SPIDER)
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
        scr25_SetAntAI(AI_ATTACK_SPIDER, 20);
    }
}
