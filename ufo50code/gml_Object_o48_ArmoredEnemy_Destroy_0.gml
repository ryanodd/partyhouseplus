if (hp <= 0)
{
    var shell = instance_create(x, y, o48_Shell);
    
    if (faceDirection == RIGHT)
        shell.image_index = 2;
    
    if (faceDirection == LEFT)
    {
        shell.image_index = 2;
        shell.displayXScale = -1;
    }
    
    if (faceDirection == UP)
        shell.image_index = 1;
    
    if (faceDirection == DOWN)
        shell.image_index = 0;
    
    shell.faceDirection = faceDirection;
    shell.xPos = xPos;
    shell.yPos = yPos;
    
    with (shell)
    {
        var player = instance_place(x, y, o48_Spaceman);
        
        if (verify(player))
        {
            with (o48_Game)
                hp = 0;
        }
    }
}
