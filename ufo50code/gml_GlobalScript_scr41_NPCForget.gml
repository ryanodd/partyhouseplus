function scr41_NPCForget(arg0)
{
    if (!verify(arg0))
        exit;
    
    if (arg0.category != CAT_NPC)
        exit;
    
    if (is_array(o41_Game.npcMemory))
    {
        for (var i = 0; i < array_length(o41_Game.npcMemory); i++)
        {
            if (o41_Game.npcMemory[i] == arg0.requestGivenMemory)
                o41_Game.npcMemory[i] = false;
            
            if (o41_Game.npcMemory[i] == arg0.completedMemory)
                o41_Game.npcMemory[i] = false;
        }
    }
}
