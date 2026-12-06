if (!instance_exists(oTextBox))
{
    if (hitActivate)
    {
        scrDrawTextBoxSplit(strHit);
        hitActivate = false;
    }
    else if (activate)
    {
        if (o37_Game.tGun > 0 || o37_Game.gun > 0)
        {
            scrDrawTextBoxSplit(scrString("find_a_use"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextGrull;
                
                height = 48;
            }
        }
        else if (o37_Game.tLetter > 0)
        {
            scrDrawTextBoxSplit(scrString("take_this_funny_thing"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextGrull;
                
                height = 48;
            }
            
            ob = instance_create(x + 32, y + 32, o37__Gun);
            ob.direction = rand(225, 315);
            ob.speed = 1;
            o37_Game.tLetter = 0;
        }
        else
        {
            scrDrawTextBoxSplit(scrString("thinking_about_my_friend"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextGrull;
                
                height = 48;
            }
        }
        
        with (oTextBox)
            height = 48;
        
        activate = false;
    }
}
