function scr13_HandsFree()
{
    if (hp <= 0 || dizzyTimer || punching || onLadder || loaded || objIndex != -4 || fireTimer || inRoll || loading || throwDelay)
        return false;
    else
        return true;
}
