function scr36_MessageSet()
{
    if (argument_count > 1 && argument[1] == true)
        messageLines = 1;
    else
        messageLines = 2;
    
    scrMessageSet(argument[0]);
    scrMessageInsertBreaks(280);
}
