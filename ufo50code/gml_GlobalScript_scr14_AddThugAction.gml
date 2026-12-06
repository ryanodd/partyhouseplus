function scr14_AddThugAction(arg0, arg1, arg2)
{
    var k;
    
    if (is_array(o14_Game.thugActions))
        k = array_length(o14_Game.thugActions);
    else
        k = 0;
    
    o14_Game.thugActions[k][THUG_PLAYER] = arg0;
    o14_Game.thugActions[k][THUG_ACTION] = arg1;
    o14_Game.thugActions[k][THUG_QUIBBLE] = arg2;
}
