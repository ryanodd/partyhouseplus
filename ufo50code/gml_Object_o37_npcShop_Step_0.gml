if (type == -1)
    exit;

if (verify(oTextBox))
{
    if (hitActivate)
    {
        hitActivate = false;
        
        if (type != -1)
        {
            type = -1;
            
            with (instance_create(x - 20, y + 40, o37_eBorlg))
                state = 0;
            
            with (instance_create(x + 64 + 20, y + 40, o37_eBomber))
                state = 0;
        }
    }
}
else if (hitActivate)
{
    scrDrawTextBoxSplit(strHit);
}
else if (type == 0)
{
    var _PRICE = 2;
    
    if (activate)
    {
        scrDrawTextBoxSplit(scrStringVal("energy_for_tokens", _PRICE));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
            {
                soundText = o37_Game.soundTextShop;
                soundNavi = o37_Game.soundTextNavi;
            }
            
            yesNo = true;
            height = 48;
            callerID = other.id;
        }
        
        activate = false;
        yesNoWaiting = true;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            if (o37_Game.tTokens >= _PRICE)
            {
                if (verify(o37_Game))
                    scrSfx(o37_Game.soundCollectEnergy, 60);
                
                scrDrawTextBoxOpenedSplit(scrString("give_you_extra_time"));
                
                with (oTextBox)
                    height = 48;
                
                o37_Game.meatTime += 6000;
                o37_Game.tTokens -= _PRICE;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("sorry_need_more_tokens"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextShop;
                    
                    height = 48;
                }
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("alright_no_energy"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextShop;
                
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
else if (type == 1)
{
    var _PRICE = 3;
    
    if (activate)
    {
        scrDrawTextBoxSplit(scrStringVal("energy_for_tokens", _PRICE));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
            {
                soundText = o37_Game.soundTextShop;
                soundNavi = o37_Game.soundTextNavi;
            }
            
            yesNo = true;
            height = 48;
            callerID = other.id;
        }
        
        activate = false;
        yesNoWaiting = true;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            if (o37_Game.tTokens >= _PRICE)
            {
                if (verify(o37_Game))
                    scrSfx(o37_Game.soundCollectEnergy, 60);
                
                scrDrawTextBoxOpenedSplit(scrString("give_you_extra_time"));
                
                with (oTextBox)
                    height = 48;
                
                o37_Game.meatTime += 6000;
                o37_Game.tTokens -= _PRICE;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrStringVal("sorry_need_more_tokens"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextShop;
                    
                    height = 48;
                }
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("alright_no_energy"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextShop;
                
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
else if (type == 2)
{
    var _NUM_RESOURCES = 10;
    var _PRICE = 3;
    
    if (activate)
    {
        if (global.language == global.LANG_JAPANESE)
            scrDrawTextBoxSplit(scrStringVal("offer_science", _PRICE, _NUM_RESOURCES));
        else
            scrDrawTextBoxSplit(scrStringVal("offer_science", _NUM_RESOURCES, _PRICE));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
            {
                soundText = o37_Game.soundTextShop;
                soundNavi = o37_Game.soundTextNavi;
            }
            
            yesNo = true;
            height = 48;
            callerID = other.id;
        }
        
        activate = false;
        yesNoWaiting = true;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            if (o37_Game.tTokens >= _PRICE)
            {
                if (verify(o37_Game))
                    scrSfx(o37_Game.soundCollectScience, 60);
                
                scrDrawTextBoxOpenedSplit(scrString("science_sold"));
                
                with (oTextBox)
                    height = 48;
                
                o37_Game.tScience += _NUM_RESOURCES;
                o37_Game.tTokens -= _PRICE;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("sorry_need_more_tokens"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextShop;
                    
                    height = 48;
                }
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("science_not_sold"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextShop;
                
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
else if (type == 3)
{
    var _NUM_RESOURCES = 15;
    var _PRICE = 5;
    
    if (activate)
    {
        scrDrawTextBoxSplit(scrStringVal("offer_silk", _NUM_RESOURCES, _PRICE));
        
        with (oTextBox)
        {
            if (verify(o37_Game))
            {
                soundText = o37_Game.soundTextShop;
                soundNavi = o37_Game.soundTextNavi;
            }
            
            yesNo = true;
            height = 48;
            callerID = other.id;
        }
        
        activate = false;
        yesNoWaiting = true;
    }
    
    if (yesNoWaiting && yesNo != -1)
    {
        if (yesNo == 0)
        {
            if (o37_Game.tTokens >= _PRICE)
            {
                if (verify(o37_Game))
                    scrSfx(o37_Game.soundCollectScience, 60);
                
                scrDrawTextBoxOpenedSplit(scrString("silk_sold"));
                
                with (oTextBox)
                    height = 48;
                
                o37_Game.tSilk += _NUM_RESOURCES;
                o37_Game.tTokens -= _PRICE;
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("sorry_need_more_tokens"));
                
                with (oTextBox)
                {
                    if (verify(o37_Game))
                        soundText = o37_Game.soundTextShop;
                    
                    height = 48;
                }
            }
        }
        else
        {
            scrDrawTextBoxOpenedSplit(scrString("silk_not_sold"));
            
            with (oTextBox)
            {
                if (verify(o37_Game))
                    soundText = o37_Game.soundTextShop;
                
                height = 48;
            }
        }
        
        o37_Player.canCheck = false;
        yesNoWaiting = false;
        yesNo = -1;
    }
}
