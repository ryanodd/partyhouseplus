scrSfx(sfx_bird00, 70);

for (var i = 0; i < 15; i += 1)
{
    if (o06__Game.birdie[i] == 0)
    {
        o06__Game.birdie[i] = x + (y * 10000000);
        break;
    }
}

visible = true;

with (instance_place(x, y, o06_Bush))
    instance_destroy();

isFlying = true;
