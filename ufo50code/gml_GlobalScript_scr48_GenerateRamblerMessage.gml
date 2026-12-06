function scr48_GenerateRamblerMessage(arg0)
{
    var genMsg = "";
    var rr = 0;
    var loopEscape = 0;
    
    do
    {
        rr = scrIRandomRange(0, NUM_MESSAGES_PER_NATURE - 1);
        loopEscape++;
        
        if (loopEscape >= 100)
            break;
    }
    until (!messagesAssigned[arg0][rr]);
    
    messagesAssigned[arg0][rr] = true;
    genMsg = "nature_" + string(arg0) + "_msg_" + string(rr);
    return genMsg;
}
