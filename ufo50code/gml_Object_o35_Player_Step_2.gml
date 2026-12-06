if (o35_Game.hp <= 0)
    o35_Game.hp = 0;

if (o35_Game.stam <= 0)
{
    o35_Game.stam = 0;
    
    if (tiredCount == 0)
        tiredBuffer = true;
}
