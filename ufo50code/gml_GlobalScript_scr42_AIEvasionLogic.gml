function scr42_AIEvasionLogic(arg0)
{
    var _dontDeflect = false;
    
    if (closestWeapon.object_index == o42_Bomb && object_index != o42_Elevator)
        _dontDeflect = true;
    
    if (closestWeapon.object_index == o42_Rocket && object_index != o42_Elevator && object_index != o42_GravFlipper)
        _dontDeflect = true;
    
    if (scrRandom(100) <= deflectOdds[d] && weaponAvail && !deflecting && !_dontDeflect)
    {
        if (closestWeapon.object_index != o42_Bomb || object_index == o42_Elevator)
        {
            if (x < closestWeapon.x)
                aiDirection = RIGHT;
            else
                aiDirection = LEFT;
            
            scr42_PressButton(F1, 1);
            scr42_PressButton(UP, arg0);
            scr42_PressButton(DOWN, false);
        }
    }
    else if (scrRandom(100) <= dodgeOdds[d] && meleeAvail)
    {
        if (x < closestWeapon.x)
            aiDirection = RIGHT;
        else
            aiDirection = LEFT;
        
        scr42_PressButton(F1, 1);
        scr42_PressButton(DOWN, 1);
    }
}
