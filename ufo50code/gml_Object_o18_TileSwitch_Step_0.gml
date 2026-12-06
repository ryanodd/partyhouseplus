if (!pressed)
{
    if (instance_place(x, y, o18__Block) || instance_place(x, y, o18_Player) || instance_place(x, y, o18_Frog))
    {
        scrSfx(sfx_switch02, 50);
        pressed = true;
    }
}
else if (pressed)
{
    if (!instance_place(x, y, o18__Block) && !instance_place(x, y, o18_Player) && !instance_place(x, y, o18_Frog))
        pressed = false;
}
