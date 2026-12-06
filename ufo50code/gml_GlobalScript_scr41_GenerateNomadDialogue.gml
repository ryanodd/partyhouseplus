function scr41_GenerateNomadDialogue(arg0, arg1, arg2)
{
    var numOptions = arg0;
    var stringPrefix = arg1;
    var dialogueArray = arg2;
    var dialogueRoll = scrIRandomRange(1, numOptions);
    
    if (is_array(dialogueArray))
    {
        for (var i = 0; i < array_length(dialogueArray); i++)
        {
            if ((dialogueArray[i][0] == o41_Game.smallX && dialogueArray[i][1] == o41_Game.smallY) || dialogueArray[i][0] == global.mmObjUnder.seed)
            {
                passiveText = scrStringExt(stringPrefix + string(dialogueArray[i][2]), 0, DIALOGUE_LENGTH, 0);
                return dialogueArray;
            }
        }
    }
    
    if (is_array(dialogueArray))
    {
        if (array_length(dialogueArray) >= numOptions)
        {
            passiveText = scrStringExt(stringPrefix + string(dialogueRoll), 0, DIALOGUE_LENGTH, 0);
            n = array_length(dialogueArray);
            
            if (!global.mmObjUnder.on)
            {
                dialogueArray[n][0] = o41_Game.smallX;
                dialogueArray[n][1] = o41_Game.smallY;
            }
            else
            {
                dialogueArray[n][0] = global.mmObjUnder.seed;
            }
            
            dialogueArray[n][2] = dialogueRoll;
            return dialogueArray;
        }
        
        for (var i = 0; i < array_length(dialogueArray); i++)
        {
            if (dialogueArray[i][2] == dialogueRoll)
            {
                var alreadyDelivered;
                
                do
                {
                    dialogueRoll = scrIRandomRange(1, numOptions);
                    alreadyDelivered = false;
                    
                    for (var j = 0; j < array_length(dialogueArray); j++)
                    {
                        if (dialogueArray[j][2] == dialogueRoll)
                            alreadyDelivered = true;
                    }
                }
                until (!alreadyDelivered);
            }
        }
    }
    
    passiveText = scrStringExt(stringPrefix + string(dialogueRoll), 0, DIALOGUE_LENGTH, 0);
    var n = array_length(dialogueArray);
    
    if (!global.mmObjUnder.on)
    {
        dialogueArray[n][0] = o41_Game.smallX;
        dialogueArray[n][1] = o41_Game.smallY;
    }
    else
    {
        dialogueArray[n][0] = global.mmObjUnder.seed;
    }
    
    dialogueArray[n][2] = dialogueRoll;
    return dialogueArray;
}
