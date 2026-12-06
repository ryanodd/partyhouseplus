function scr48_NextOverworldAtom()
{
    h++;
    
    if (h > OVERWORLD_END_COL)
    {
        h = OVERWORLD_START_COL;
        k++;
        
        if (k > OVERWORLD_END_ROW)
            k = OVERWORLD_START_ROW;
    }
}
