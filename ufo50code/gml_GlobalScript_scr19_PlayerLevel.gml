function scr19_PlayerLevel()
{
    for (var i = 0; i < 3; i++)
    {
        lizLevel[i] = global.g19_level;
        
        for (var j = 0; j < 2; j++)
        {
            var ii = (i * 2) + j;
            
            if (global.g19_invEquip[ii] == 83)
                lizLevel[i] += 1;
            
            if (global.g19_invEquip[ii] == 64)
                lizLevel[i] -= 1;
        }
        
        lizLevel[i] = clamp(lizLevel[i], 1, 16);
        lifeMax[i] = hpMax[lizLevel[i]];
    }
}
