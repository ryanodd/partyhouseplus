if (hp <= 0 && hp >= -5)
{
    scrSfx(o30_Game.soundEnemySplit, 50);
    var splitDir = scrChoose(0, 1);
    var child = instance_create(x, y, o30_WhaleChild);
    
    with (child)
    {
        state = CHASE;
        timer = 70;
        
        if (verify(o30_Player))
            moveDirection = scrJTopDown_AimAt(id, o30_Player.x, o30_Player.y, 0);
        
        if (splitDir == 1)
            moveDirection += 2;
        else
            moveDirection -= 2;
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
        
        faceDirection = moveDirection;
        parent = other.id;
    }
    
    child = instance_create(x, y, o30_WhaleChild);
    
    with (child)
    {
        state = CHASE;
        timer = 70;
        
        if (verify(o30_Player))
            moveDirection = scrJTopDown_AimAt(id, o30_Player.x, o30_Player.y, 0);
        
        splitDir = !splitDir;
        
        if (splitDir == 1)
            moveDirection += 2;
        else
            moveDirection -= 2;
        
        if (moveDirection > 8)
            moveDirection -= 8;
        
        if (moveDirection < 1)
            moveDirection += 8;
        
        faceDirection = moveDirection;
        parent = other.id;
    }
}
