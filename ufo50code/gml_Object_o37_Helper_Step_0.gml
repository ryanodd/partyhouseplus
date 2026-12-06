if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (instance_exists(oTextBox))
{
    if (state == 1)
        state = 0;
    
    speed = 0;
    exit;
}

if (activate)
{
    if (research)
    {
        scrDrawTextBoxSplit(scrString("ask_to_take_break"));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
            {
                soundText = o37_Game.soundTextDefault;
                soundNavi = o37_Game.soundTextNavi;
            }
            
            yesNo = true;
            height = 48;
            callerID = other.id;
        }
        
        activate = false;
        yesNoWaiting = true;
    }
    else
    {
        if (verify(o37_Game))
            scrSfx(o37_Game.soundHelperWhistle, 50);
        
        scrDrawTextBoxSplit(scrString("friend_whistles_tune"));
        
        with (oTextBox)
            height = 48;
        
        activate = false;
        state = 0;
        exit;
    }
}

if (yesNoWaiting && yesNo != -1)
{
    if (yesNo == 0)
    {
        scrDrawTextBoxOpenedSplit(scrString("asked_to_take_break"));
        instance_create(x, y, o37_HelperFriend);
        o37_Game.friends += 1;
        o37_Game.labrats -= 1;
        instance_destroy();
    }
    else
    {
        scrDrawTextBoxOpenedSplit(scrString("leave_them_be"));
    }
    
    with (oTextBox)
    {
        if (verify(o37_Game))
            soundText = o37_Game.soundTextDefault;
        
        height = 48;
    }
    
    o37_Player.canCheck = false;
    yesNoWaiting = false;
    yesNo = -1;
}

if (state == 0)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else if (research || x > 576)
    {
        n = rand(1, 4);
        
        if (n == 1)
        {
            direction = 90;
            dir = 0;
        }
        else if (n == 2)
        {
            direction = 270;
            dir = 1;
        }
        else if (n == 3)
        {
            direction = 180;
            dir = 2;
        }
        else
        {
            direction = 0;
            dir = 3;
        }
        
        state = 1;
        moveCount = rand(30, 60);
    }
    else if (instance_exists(o37_Unktomi))
    {
        n = rand(1, 2);
        
        if (n == 1)
        {
            if (o37_Unktomi.y < y)
            {
                direction = 90;
                dir = 0;
            }
            else
            {
                direction = 270;
                dir = 1;
            }
        }
        else if (o37_Unktomi.x < x)
        {
            direction = 180;
            dir = 2;
        }
        else
        {
            direction = 0;
            dir = 3;
        }
        
        state = 1;
        moveCount = rand(30, 60);
    }
    else
    {
        n = rand(1, 8);
        
        if (n == 1)
        {
            if (oPlayer.y < y)
            {
                direction = 90;
                dir = 0;
            }
            else
            {
                direction = 270;
                dir = 1;
            }
        }
        else if (n == 2)
        {
            if (oPlayer.x < x)
            {
                direction = 180;
                dir = 2;
            }
            else
            {
                direction = 0;
                dir = 3;
            }
        }
        else
        {
            dir = scrIRandomRange(0, 3);
            
            if (dir == 0)
                direction = 90;
            
            if (dir == 1)
                direction = 270;
            
            if (dir == 2)
                direction = 180;
            
            if (dir == 3)
                direction = 0;
        }
        
        state = 1;
        moveCount = rand(30, 60);
    }
}
else if (state == 1)
{
    speed = 1;
    
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        speed = 0;
        state = 0;
        moveCount = 80;
    }
}

if (instance_place(x + hspeed, y + vspeed, obj_floor) || instance_place(x + hspeed, y + vspeed, o37_FriendWall) || instance_place(x + hspeed, y + vspeed, o37__Slope))
    speed = 0;

if (object_index == o37_HelperFriend && whistleTimer-- <= 0)
{
    whistleTimer = scrIRandomRange(300, 500);
    var note = scrFX(s37_MusicNote, 0.05, x, y - 8);
    
    with (note)
    {
        depth = other.depth - 1;
        speed = 0.5;
        direction = 90;
    }
}
