if (o35_Game.hp > 0 && other.hopCount == 0)
{
    o35_Game.stam -= 2;
    
    if (o35_Game.stam < 0)
        o35_Game.stam = 0;
}
