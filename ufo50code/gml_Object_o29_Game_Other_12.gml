if ((instance_number(o29_Player) + instance_number(o29_PlayerParachute) + instance_number(o29_Torpedo) + instance_number(o29_PlayerTurnToStone) + instance_number(o29_PlayerDie)) == 0 && exitTimer == 0)
{
    futureState = STATE_RESPAWN;
    exit;
}

if (tBgmStart != -1)
{
    if (tBgmStart-- == 0)
    {
        scrBGM(bgm29_gameplay);
        tBgmStart = -1;
    }
}

if (holdToQuitMessage)
    holdToQuitMessage--;

if (exitTimer == 0)
{
    with (o29_Player)
    {
        other.exitDoor = instance_place(x, y, o29_Exit);
        
        if (instance_exists(other.exitDoor) && !onFire)
        {
            disableMovement = true;
            hp = 9999;
            
            if (other.exitDoor.object_index != o29_ExitSpaceShip)
                invincibility = 9999;
            
            other.oxygen = 9999;
            burnCounter = 0;
            other.exitTimer = 1;
            
            if (other.exitDoor.object_index == o29_ExitPit)
                instance_destroy();
        }
    }
}

if (exitTimer > 0 && instance_exists(exitDoor))
{
    exitDoor.visible = true;
    exitTimer++;
    
    if (exitTimer == 10)
    {
        scrBGM(bgm29_stingWin, false);
        exitDoor.image_index = 1;
    }
    
    if (exitTimer == 20)
        exitDoor.image_index = 2;
    
    if (exitTimer == 25)
    {
        with (o29_Player)
            visible = false;
    }
    
    if (exitTimer == 30)
        exitDoor.image_index = 1;
    
    if (exitTimer == 35)
        exitDoor.image_index = 0;
    
    if (exitTimer == 40)
    {
        if (lvl == 7)
            scrWin(global.GARDEN_WIN);
        
        if (exitDoor.object_index == o29_ExitPit && lvl == 1)
            gotoLevel = 5;
        else if (exitDoor.object_index == o29_ExitPit && lvl == 5)
            gotoLevel = 8;
        else if (exitDoor.object_index == o29_ExitPit && lvl == 8)
            gotoLevel = 10;
        else
            gotoLevel = lvl + 1;
        
        if (gotoLevel == 2)
            gotoLevel = 3;
        
        futureState = STATE_LEVEL_COMPLETE;
        
        with (o29_Player)
            instance_destroy();
    }
}
