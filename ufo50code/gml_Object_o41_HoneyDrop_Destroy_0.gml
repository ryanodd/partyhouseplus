if (scrOnScreenEx(0) && scrIRandomRange(0, 1) == 0)
{
    with (o41_Game)
        scrSfx(soundMiscDrip[scrIRandomRange(0, 3)], 10, false, false);
}

scr41_CreateShrapnel(sprite_index, 1, x + 4, y + 4, -1, -2);
scr41_CreateShrapnel(sprite_index, 1, x + 4, y + 4, 1, -2);
