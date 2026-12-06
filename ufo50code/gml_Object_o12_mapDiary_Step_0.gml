if (!instance_exists(oTextBox))
{
    if (activate)
    {
        if (convo == 0)
        {
            scrDrawTextBoxSplit(scrString("diary_01"));
        }
        else if (convo == 1)
        {
            scrDrawTextBoxOpenedSplit(scrString("diary_02"));
        }
        else if (convo == 2)
        {
            dog = scr12_PartyCheckFor(o12__Game.PTYPE_DOG);
            
            if (scr12_PartyCheckForAlive(dog))
            {
                d = o12__Game.party[dog];
                scrDrawTextBoxOpenedSplit(scrStringVal("diary_03", d.name));
            }
            else
            {
                scrDrawTextBoxOpenedSplit(scrString("diary_04"));
            }
        }
        else if (convo == 3)
        {
            scrDrawTextBoxOpenedSplit(scrString("diary_05"));
        }
        
        if (convo < 3)
        {
            convo++;
        }
        else
        {
            convo = 0;
            activate = false;
        }
    }
}
