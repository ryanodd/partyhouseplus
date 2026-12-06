animTimer++;

if (animTimer >= 6)
{
    animFrame++;
    animTimer = 0;
}

for (var i = 3364; i <= 3748; i += 32)
{
    for (var j = 3332; j <= 3684; j += 32)
    {
        if (((i == 3364) + (i == 3748) + (j == 3332) + (j == 3684)) < 2)
            draw_sprite(s41_Snow, animFrame, i, j);
    }
}
