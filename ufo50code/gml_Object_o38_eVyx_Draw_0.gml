event_inherited();

if (stateDeath == 1)
    exit;

for (var i = 0; i < 6; i++)
    draw_sprite_ext(s38_eVyxGun, pimg[i], x + px[i], y + py[i], 1, 1, prot[i], c_white, 1);
