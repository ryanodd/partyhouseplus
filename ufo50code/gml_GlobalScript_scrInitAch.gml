function scrInitAch()
{
    instance_create_depth(-32, -32, 0, oAchManager);
    scrDefineAch();
    scrOpenAccount();
    
    for (var i = 0; i < global.ACH_TOTAL; i++)
        global.ach[i] = scrReadAccount("ach" + string(i), 0);
    
    scrCloseAccount();
}
