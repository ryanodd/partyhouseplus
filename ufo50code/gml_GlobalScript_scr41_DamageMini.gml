function scr41_DamageMini(arg0)
{
    if (arg0 <= 0)
        exit;
    
    with (o41_Game)
        scrSfx(soundMiniDamage, 65);
    
    with (o41_Mini)
    {
        if (scr41_GetLevel() != LEVEL_REGULAR)
        {
            if (!global.mmUpgrades[UP_CHITIN])
                global.mmHP -= arg0;
            else
                global.mmHP -= scrQuantize(arg0 / 2, 0.5);
            
            if (global.mmHP < 0)
                global.mmHP = 0;
        }
        
        hurtTimer = 32;
        
        if (!poisoned)
            scrFFrame(8);
        
        scrFlickerInit(id);
        shrinkTimer = 0;
        growTimer = 0;
    }
}
