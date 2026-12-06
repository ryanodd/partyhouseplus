event_inherited();

if (level == 0 && o37_Game.shack > 0)
{
    level = o37_Game.shack;
    createTime = 18000;
    createTime -= (o37_Game.prest1 * 600);
    
    if (o37_Game.meatAlarm > 0)
        createTime = o37_Game.meatAlarm;
    
    if (o37_Game.meatRemainder > 0)
    {
        createTime -= o37_Game.meatRemainder;
        o37_Game.meatRemainder = 0;
    }
    
    if (createTime < 0)
        createTime += (18000 - (o37_Game.prest1 * 600));
    
    alarm[0] = createTime;
    meat = o37_Game.shackMeat + o37_Game.newMeat;
    o37_Game.shackMeat = 0;
    o37_Game.newMeat = 0;
    
    if (meat > MEAT_MAX)
        meat = MEAT_MAX;
}
