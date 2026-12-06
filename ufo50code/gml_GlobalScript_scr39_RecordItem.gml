function scr39_RecordItem(arg0)
{
    var TOTAL_ITEMS = 58;
    
    if (arg0 == "THE SPOON" || arg0 == "THE BOWL" || arg0 == "THE HAIRPIN" || arg0 == "THE COINS" || arg0 == "THE MATCHES" || arg0 == "THE KNIFE" || arg0 == "THE DRAIN CLEANER" || arg0 == "THE TWEEZERS" || arg0 == "THE SILVER KEY" || arg0 == "THE HOOK" || arg0 == "THE BRASS KEY" || arg0 == "THE GEAR" || arg0 == "THE DUCT TAPE" || arg0 == "THE OIL CAN" || arg0 == "THE POOL CUE" || arg0 == "THE SHEET MUSIC" || arg0 == "THE TAPED HOOK" || arg0 == "THE HOOKED POLE" || arg0 == "THE COPPER KEY" || arg0 == "THE WRENCH" || arg0 == "THE SCREWDRIVER" || arg0 == "THE HEDGE SHEARS" || arg0 == "THE SHOVEL" || arg0 == "THE BRONZE KEY" || arg0 == "THE SMALL MOTOR" || arg0 == "THE STEEL KEY" || arg0 == "THE CROWBAR" || arg0 == "THE GAS CAN" || arg0 == "THE ORNAMENTAL EGG" || arg0 == "THE GOLD KEY" || arg0 == "THE HACKSAW" || arg0 == "THE RUBY" || arg0 == "THE INSIGNIA RING" || arg0 == "THE EMERALD" || arg0 == "THE CIGAR BUTT" || arg0 == "THE TEA TREE OIL" || arg0 == "THE MAGNIFYING GLASS" || arg0 == "THE PEROXIDE" || arg0 == "THE NUMERICAL CODE" || arg0 == "THE DIAMOND" || arg0 == "THE DOLL" || arg0 == "THE ALUMINUM KEY" || arg0 == "THE PASSWORD" || arg0 == "THE RED GLASSES" || arg0 == "THE DIRECTIONS" || arg0 == "THE CROSSBOW" || arg0 == "THE PIANO WIRE" || arg0 == "THE TOPAZ" || arg0 == "THE CROSSBOW BOLT" || arg0 == "THE ARMED CROSSBOW" || arg0 == "THE IRON KEY" || arg0 == "THE BOWL WITH ONE INGREDIENT" || arg0 == "THE BOWL WITH TWO INGREDIENTS" || arg0 == "THE FUNGICIDE" || arg0 == "THE BATTERIES" || arg0 == "THE FLASHLIGHT" || arg0 == "THE LIT FLASHLIGHT" || arg0 == "THE NOTE")
    {
        if (arg0 == "THE CROSSBOW" || arg0 == "THE CROSSBOW BOLT" || arg0 == "THE ARMED CROSSBOW")
        {
            if (o39__Game.firedCrossbow == 0)
                o39__Game.itemsCollected++;
        }
        else
        {
            o39__Game.itemsCollected++;
        }
    }
    
    o39__Game.itemsPercent = round(100 * (o39__Game.itemsCollected / TOTAL_ITEMS));
}
