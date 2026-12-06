function scr13_ObjectTrigger(arg0, arg1, arg2)
{
    if (!verify(o13_Game))
        exit;
    
    var alt = arg2;
    
    if (arg0 == o13_Switch)
    {
        scr13_Switch();
        var closestGearID = -4;
        var shortestDistance = 999999;
        
        with (o13_Gear)
        {
            var dist = point_distance(other.x, other.y, x, y);
            
            if (dist < shortestDistance)
            {
                shortestDistance = dist;
                closestGearID = id;
            }
        }
        
        with (o13_GearBG)
        {
            var dist = point_distance(other.x, other.y, x, y);
            
            if (dist < shortestDistance)
            {
                shortestDistance = dist;
                closestGearID = id;
            }
        }
        
        if (verify(closestGearID))
        {
            if (scr13_CameraGotoAction(closestGearID.x + 8, closestGearID.y + 8))
                scr13_FreezeFrame(24, -4, false);
        }
    }
    else if (arg0 == o13_GatlingGun)
    {
        if (objAmmo > 0)
        {
            if (objArmed == false)
            {
                with (o13_Game)
                    scrSfx(soundGatlingGunArm, 50);
                
                if (alt)
                    scrFX(s13_Spotted, 1/3, round((bbox_left + bboxRight()) / 2), bbox_top - 24);
                else
                    scrFX(s13_Spotted, 1/3, round((bbox_left + bboxRight()) / 2), bbox_top - 8);
                
                scr13_FreezeFrame(16, -4, false);
                
                if (verify(arg1))
                    objTeam = arg1.team;
                
                objArmed = true;
            }
            else if (verify(arg1))
            {
                if (arg1.team == objTeam)
                {
                    with (o13_Game)
                        scrSfx(soundGatlingGunDisarm, 50);
                    
                    objArmed = false;
                }
                else
                {
                    with (o13_Game)
                        scrSfx(soundGatlingGunArm, 50);
                    
                    scrFX(s13_Spotted, 1/3, round((bbox_left + bboxRight()) / 2), bbox_top - 8);
                    scr13_FreezeFrame(16, -4, false);
                    objTeam = arg1.team;
                }
            }
        }
    }
}
