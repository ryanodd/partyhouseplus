function scr14_GetCurrQ(arg0)
{
    if (arg0 == false)
    {
        scrShuffle(quibbles);
        currQ[0] = ds_list_find_value(quibbles, 0);
        currQ[1] = ds_list_find_value(quibbles, 1);
        currQ[2] = ds_list_find_value(quibbles, 2);
    }
    else
    {
        for (var k = 0; k < 3; k++)
        {
            currQ[k] = ds_list_find_value(quibbleDeck, deckIndex);
            deckIndex++;
        }
    }
}
