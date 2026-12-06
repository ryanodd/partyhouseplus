if (invincibility > 0)
    invincibility -= 1;

if (blink > 0)
    blink -= 1;

if (updateTalk)
{
    var numShipParts = 0;
    
    if (o37_Game.shipPart1 == 1)
        numShipParts += 1;
    
    if (o37_Game.shipPart2 == 1)
        numShipParts += 1;
    
    if (o37_Game.shipPart3 == 1)
        numShipParts += 1;
    
    if (o37_Game.shipPart1 == 1 && o37_Game.shipPart2 == 1 && o37_Game.shipPart3 == 1 && rand(1, 4) == 1)
        talk = 103;
    else if (o37_Game.currRun > 0 && numShipParts > 1)
        talk = 107;
    else if (numShipParts > 2 && o37_Game.shopBought[5] == 1)
        talk = 107;
    else if (numShipParts > 2 && rand(1, 4) == 1)
        talk = 107;
    else if (o37_Game.friends > 3 && rand(1, 4) == 1)
        talk = 104;
    else if (o37_Game.spider > 0 && rand(1, 4) == 1)
        talk = 105;
    else if (o37_Game.gear && rand(1, 4) == 1)
        talk = 106;
    else if (talk == 0 && o37_buShack.level > 0)
        talk = rand(1, 5);
    
    updateTalk = false;
}

if (instance_exists(oTextBox))
{
    if (state == 1)
        state = 0;
    
    speed = 0;
    exit;
}

if (state == -1 && o37_buShack.level > 0)
{
    state = 0;
    moveCount = 360;
}

if (hitActivate)
{
    scrDrawTextBoxSplit(strHit);
    hitActivate = false;
}
else if (activate)
{
    if (state == -1)
    {
        scrDrawTextBoxSplit(scrString("that_was_quite_a_crash"));
    }
    else if (talk == 100)
    {
        scrDrawTextBoxSplit(scrString("wow_you_built_a_house"));
    }
    else if (talk == 101)
    {
        scrDrawTextBoxSplit(scrString("silo_will_protect_resources"));
    }
    else if (talk == 102)
    {
        scrDrawTextBoxSplit(scrString("camp_is_getting_nicer"));
    }
    else if (talk == 103)
    {
        scrDrawTextBoxSplit(scrString("were_going_to_miss_you"));
    }
    else if (talk == 104)
    {
        scrDrawTextBoxSplit(scrString("camp_never_been_so_lively"));
    }
    else if (talk == 105)
    {
        scrDrawTextBoxSplit(scrString("unktomi_scared_me"));
    }
    else if (talk == 106)
    {
        scrDrawTextBoxSplit(scrString("want_to_help_lumin"));
    }
    else if (talk == 107)
    {
        scrDrawTextBoxSplit(scrString("nozzlo_has_been_spotted"));
    }
    else if (talk > 0)
    {
        if (talk == 5)
            scrDrawTextBoxSplit(scrString("slard_crashed_here"));
        else if (talk == 4)
            scrDrawTextBoxSplit(scrString("gumma_trees_roots"));
        else if (talk == 3)
            scrDrawTextBoxSplit(scrString("the_borlgs"));
        else if (talk == 2)
            scrDrawTextBoxSplit(scrString("parvina_survived"));
        else
            scrDrawTextBoxSplit(scrString("zoldath_attracts_thrillseekers"));
    }
    else if (o37_Game.currRun > 0)
    {
        scrDrawTextBoxSplit(scrString("you_already_know_my_name"));
    }
    else
    {
        scrDrawTextBoxSplit(scrString("call_me_tiramisu"));
    }
    
    with (oTextBox)
    {
        if (verify(o37_Game))
            soundText = o37_Game.soundTextTiramisu;
        
        height = 48;
    }
    
    activate = false;
    state = 0;
    exit;
}

if (state == 0)
{
    if (moveCount > 0)
    {
        moveCount -= 1;
    }
    else
    {
        n = scrIRandomRange(1, 8);
        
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
        moveCount = 60;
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

if (instance_place(x + hspeed, y, obj_floor) || instance_place(x + hspeed, y, oPlayer) || instance_place(x + hspeed, y, o37__Slope) || instance_place(x + hspeed, y, o37_TiramisuBlock) || instance_place(x + hspeed, y, o37_FriendWall))
{
    state = 0;
    moveCount = 80;
    speed = 0;
}

if (instance_place(x, y + vspeed, obj_floor) || instance_place(x, y + vspeed, oPlayer) || instance_place(x, y + vspeed, o37__Slope) || instance_place(x, y + vspeed, o37_TiramisuBlock) || instance_place(x + hspeed, y, o37_FriendWall))
{
    state = 0;
    moveCount = 80;
    speed = 0;
}
