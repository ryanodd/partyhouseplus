flicker++;

if ((flicker % 2) != 0)
    exit;

var n = ds_list_size(dropletChosen) - 1;

for (var i = 0; i < n; i++)
{
    var _droplet = ds_list_find_value(dropletChosen, i);
    draw_sprite(s06_Shadow, 0, x + (ds_list_find_value(dropletListX, _droplet) * 16) + 8, y + (ds_list_find_value(dropletListY, _droplet) * 16) + 8);
}
