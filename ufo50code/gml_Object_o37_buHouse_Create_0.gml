event_inherited();
num = 1;

if (x == 256)
    num = 2;

level = 0;

if (verify(o37_Game))
{
    if (num == 1)
        level = o37_Game.house1;
    else
        level = o37_Game.house2;
}
