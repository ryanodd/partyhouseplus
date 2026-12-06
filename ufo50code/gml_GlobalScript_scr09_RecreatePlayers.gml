function scr09_RecreatePlayers()
{
    obj = instance_create(x, y, o09__Player);
    obj.player = player;
    
    if (obj.hspd < 0)
        obj.faceLeft = true;
    else
        obj.faceLeft = false;
    
    if (player == 0)
    {
        if (o09__Game.p1_type == 1)
            obj.sprite_index = s09_pCat;
        else if (o09__Game.p1_type == 2)
            obj.sprite_index = s09_pVictor;
        else if (o09__Game.p1_type == 3)
            obj.sprite_index = s09_pAmy;
        
        if (o09__Game.p1_hp < 1)
        {
            obj2 = instance_create(x, y, o09__pGhost);
            obj2.player = obj;
            obj2.faceLeft = obj.faceLeft;
            
            if (o09__Game.p1_type == 1)
                obj2.sprite_index = s09_pCatGhost;
            else if (o09__Game.p1_type == 2)
                obj2.sprite_index = s09_pVictorGhost;
            else if (o09__Game.p1_type == 3)
                obj2.sprite_index = s09_pAmyGhost;
            
            obj.visible = false;
            obj.ghost = obj2;
        }
        
        if (type == 0)
        {
            with (obj)
            {
                hp = o09__Game.p1_hp;
                cash = o09__Game.p1_cash;
                itemType = o09__Game.p1_item;
                
                if (itemType > -1)
                    hasWeapon = true;
                
                myPower = o09__Game.p1_power;
                myRecov = o09__Game.p1_recov;
                myTough = o09__Game.p1_tough;
                myThrow = o09__Game.p1_throw;
                pickupTime = 20 - (myRecov * 3);
                landTime = 10 - (myRecov * 2);
            }
        }
        
        o09__Game.p1 = obj;
    }
    else
    {
        if (o09__Game.p2_type == 1)
            obj.sprite_index = s09_pCat;
        else if (o09__Game.p2_type == 2)
            obj.sprite_index = s09_pVictor;
        else if (o09__Game.p2_type == 3)
            obj.sprite_index = s09_pAmy;
        
        if (o09__Game.p2_hp < 1)
        {
            obj2 = instance_create(x, y, o09__pGhost);
            obj2.player = obj;
            obj2.faceLeft = obj.faceLeft;
            
            if (o09__Game.p2_type == 1)
                obj2.sprite_index = s09_pCatGhost;
            else if (o09__Game.p2_type == 2)
                obj2.sprite_index = s09_pVictorGhost;
            else if (o09__Game.p2_type == 3)
                obj2.sprite_index = s09_pAmyGhost;
            
            obj.visible = false;
            obj.ghost = obj2;
        }
        
        if (type == 0)
        {
            with (obj)
            {
                hp = o09__Game.p2_hp;
                cash = o09__Game.p2_cash;
                itemType = o09__Game.p2_item;
                
                if (itemType > -1)
                    hasWeapon = true;
                
                myPower = o09__Game.p2_power;
                myRecov = o09__Game.p2_recov;
                myTough = o09__Game.p2_tough;
                myThrow = o09__Game.p2_throw;
                pickupTime = 20 - (myRecov * 3);
                landTime = 10 - (myRecov * 2);
            }
        }
        
        o09__Game.p2 = obj;
    }
}
