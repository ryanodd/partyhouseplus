if (!verify(o42_Game))
    exit;

timer++;

if ((timer % 20) == 0 && !o42_Game.freezeFrame)
    bgModToggle = !bgModToggle;
