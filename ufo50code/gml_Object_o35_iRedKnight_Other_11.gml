if (o35_Game.redKnightAngered == 1)
{
    dialog[0] = scrString("redknight_angered_1");
    dialog[1] = scrString("redknight_angered_2");
    interactName[0] = scrString("redknight_speak_prompt");
    interactName[1] = scrString("redknight_fight_prompt");
}
else
{
    interactName[0] = scrString("redknight_speak_prompt");
    interactName[1] = scrString("redknight_fight_prompt");
    
    switch (dialogOption)
    {
        case 0:
            dialog = ["redknight_1_1", "redknight_1_2", "redknight_1_3"];
            break;
        
        case 1:
            dialog = ["redknight_2_1", "redknight_2_2", "redknight_2_3"];
            break;
        
        case 2:
            if (o35_Game.redKnightAngered == 0)
            {
                dialog = ["redknight_3_1", "redknight_3_2"];
                
                if (o35_Game.redKnightFavor > 0 && o35_Game.redKnightAngered == 0 && !o35_Game.redCoinReceived)
                    array_push(dialog, "redknight_3_3");
            }
            else
            {
                dialog = ["redknight_1_2"];
            }
            
            break;
        
        case 3:
            dialog = ["redknight_4_1", "redknight_4_2", "redknight_4_2"];
            break;
    }
}
