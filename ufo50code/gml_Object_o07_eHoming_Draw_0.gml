if (verify(o07_Player) && o07_Player.sprite_index == s07_pRespawn)
    exit;

var img = round((direction % 360) / 45);
draw_sprite(sprite_index, img, x, y);
