if (point_distance(x, y, other.x, other.y) <= 24)
{
    speed = 0;
    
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
        state = 1;
        ai = AI_ATTACK_QUEEN;
        moveCount = 20;
    }
}
