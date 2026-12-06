function scr13_ReadyToShoot()
{
    if (hp <= 0 || dizzyTimer || punching || onLadder || !loaded || objIndex != -4 || fireTimer || inRoll || loading)
        return false;
    else
        return true;
}
