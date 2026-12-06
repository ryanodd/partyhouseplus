event_inherited();

if (nextTurn)
{
    if (faceDirection == UP)
    {
        if (nextTurn == RIGHT)
            sprite_index = s49_EnemySpikeTurnRight;
        
        if (nextTurn == LEFT)
            sprite_index = s49_EnemySpikeTurnLeft;
    }
    
    if (faceDirection == DOWN)
    {
        if (nextTurn == RIGHT)
            sprite_index = s49_EnemySpikeTurnLeft;
        
        if (nextTurn == LEFT)
            sprite_index = s49_EnemySpikeTurnRight;
    }
    
    if (faceDirection == LEFT)
    {
        if (nextTurn == UP)
            sprite_index = s49_EnemySpikeTurnRight;
        
        if (nextTurn == DOWN)
            sprite_index = s49_EnemySpikeTurnLeft;
    }
    
    if (faceDirection == RIGHT)
    {
        if (nextTurn == UP)
            sprite_index = s49_EnemySpikeTurnLeft;
        
        if (nextTurn == DOWN)
            sprite_index = s49_EnemySpikeTurnRight;
    }
}
else
{
    sprite_index = s49_EnemySpike;
}
