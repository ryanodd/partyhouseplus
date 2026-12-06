function scr36_SortCharacters(arg0)
{
    for (var i = 0; i < ds_list_size(arg0); i++)
    {
        var minCost = 99999;
        var minCostIndex = 0;
        var minCard = -4;
        var convertedCardCost = 0;
        
        for (var j = i; j < ds_list_size(arg0); j++)
        {
            var currCard = ds_list_find_value(arg0, j);
            convertedCardCost = currCard.cost + (100 * currCard.moneyCost);
            
            if (convertedCardCost < minCost)
            {
                minCost = convertedCardCost;
                minCard = currCard;
                minCostIndex = j;
            }
        }
        
        ds_list_delete(arg0, minCostIndex);
        ds_list_insert(arg0, i, minCard);
    }
    
    return true;
}
