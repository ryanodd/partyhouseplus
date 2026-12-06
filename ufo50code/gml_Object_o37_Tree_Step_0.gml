if (!verify(o37_Game))
    exit;

if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (o37_Game.plants >= 6)
        {
            scrDrawTextBoxSplit(scrString("no_more_seeds"));
            
            with (oTextBox)
            {
                soundText = o37_Game.soundTextTree;
                soundNavi = o37_Game.soundTextNavi;
                height = 48;
            }
        }
        else
        {
            seedCost = floor(10 * power(costRatio, o37_Game.plants));
            scrDrawTextBoxSplit(scrStringVal("drops_for_seed", seedCost));
            
            with (oTextBox)
            {
                soundText = o37_Game.soundTextTree;
                soundNavi = o37_Game.soundTextNavi;
                yesNo = true;
                height = 48;
                callerID = other.id;
            }
            
            yesNoWaiting = true;
        }
        
        activate = false;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            seedCost = floor(10 * power(costRatio, instance_number(o37_Plant)));
            
            if (o37_Game.drops >= seedCost)
            {
                if (verify(o37_Game))
                    scrSfx(o37_Game.soundPlantSeed, 80);
                
                scrDrawTextBoxOpenedSplit(scrString("heres_your_seed"));
                
                with (oTextBox)
                    height = 48;
                
                var ob = instance_create(x, y, o37_Seed);
                ob.direction = rand(225, 315);
                ob.speed = 1;
                o37_Game.plants += 1;
                o37_Game.drops -= seedCost;
                createSeed = false;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("sorry_need_more_drops", seedCost - o37_Game.drops));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextTree;
                    
                    height = 48;
                }
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("return_for_seed"));
            
            with (oTextBox)
            {
                soundText = o37_Game.soundTextTree;
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
