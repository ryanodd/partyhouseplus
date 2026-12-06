depth = 50;

if (instance_exists(oPlayer))
{
    var xVeil = round((oPlayer.x - 344) / 16) * 16;
    var yVeil = round((oPlayer.y - 216) / 16) * 16;
    draw_sprite(bg19_Divers_veil_transparent, 0, xVeil, yVeil);
}
