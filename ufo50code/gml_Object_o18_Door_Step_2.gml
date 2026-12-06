var _openPrev = open;

if (!(instance_place(x, y, o18_Player) || instance_place(x, y, o18_Frog) || instance_place(x, y, o18__Block)))
    open = false;

with (o18_TileSwitch)
{
    if (pressed)
    {
        with (o18_Door)
            open = true;
    }
}

if (_openPrev & !open)
    scrSfx(sfx_drop00, 30, false, false);
