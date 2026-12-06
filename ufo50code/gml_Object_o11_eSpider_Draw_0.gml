if (!active)
    exit;

if (!scrOnScreenEx(1))
    exit;

if (tRevive >= 0)
{
    if (tRevive < 120 || (tRevive % 8) < 4)
        exit;
}

for (var i = webCut; i < (y - 4); i += 8)
    draw_sprite(s11_Web, 0, x, i);

draw_self();
