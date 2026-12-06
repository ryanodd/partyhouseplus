function scrCutsceneAddCredits()
{
    var _cs = argument[0];
    var _credits = instance_create_depth(0, 0, 0, oCutsceneCredits);
    
    with (_credits)
    {
        myScene = argument[1];
        myMessage = argument[2];
        
        if (argument_count > 3)
            skipfull = argument[3];
    }
    
    return _credits;
}
