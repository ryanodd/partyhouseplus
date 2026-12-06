if (itemID > -1)
{
    if ((o10_Game.itemsCollected[itemID] > 0 && o10_Game.itemsCollected[itemID] < 3) || scr10_PlayerCarryingItem(-1, itemID))
    {
        if (!(object_index == o10_Egg && dropped < -10))
            instance_destroy();
    }
}
