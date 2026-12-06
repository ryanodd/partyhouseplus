function scr19_PlayerMapDamage(arg0)
{
    var dmg = arg0;
    
    if (!instance_exists(o19_Mas))
        exit;
    
    scrSfx(o19_Mas.soundPlayerDamageA, 40);
    iFrames = 60;
    dFlash = 15;
    var lizCurr = scrIRandomRange(0, 2);
    var safety = 0;
    
    while (!global.g19_alive[lizCurr])
    {
        lizCurr = scrIRandomRange(0, 2);
        
        if (safety++ >= 100)
            break;
    }
    
    o19_Mas.tDamageFeedback[lizCurr] = 20;
    o19_Mas.lifePre[lizCurr] = global.g19_life[lizCurr];
    
    if (dmg != -1)
        global.g19_life[lizCurr] = max(1, global.g19_life[lizCurr] - dmg);
    else
        global.g19_life[lizCurr] = max(1, floor(global.g19_life[lizCurr] * 0.5));
}
