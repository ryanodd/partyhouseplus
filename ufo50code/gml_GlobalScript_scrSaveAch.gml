function scrSaveAch()
{
    scrOpenAccount();
    
    for (var i = 0; i < global.ACH_TOTAL; i++)
        scrWriteAccount("ach" + string(i), global.ach[i]);
    
    scrCloseAccount();
}
