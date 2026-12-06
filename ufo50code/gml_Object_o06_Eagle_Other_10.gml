scrSfx(sfx_flap02, 70);

for (var i = 0; i < 15; i += 1)
{
    if (o06__Game.eagle[i] == 0)
    {
        o06__Game.eagle[i] = x + (y * 10000000);
        break;
    }
}

visible = true;
isFlying = true;
