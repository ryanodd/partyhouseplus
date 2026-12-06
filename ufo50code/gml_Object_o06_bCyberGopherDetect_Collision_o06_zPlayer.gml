with (other.id)
{
    if (!isMoving && !other.bossFightStarted)
    {
        other.bossFightStarted = 1;
        
        with (o06_bCyberGopher)
            state = 1;
    }
}
