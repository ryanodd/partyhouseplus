function scr13_ObjectClear()
{
    if (!verify(o13_Game))
        exit;
    
    if (team == 1)
        o13_Game.stolenMoney -= abs(objHasMoney);
    
    scr13_ObjectInit();
}
