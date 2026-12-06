if ((x + hspeed) < (o37_Game.areaX + (sprite_width / 2)) || (x + hspeed) > ((o37_Game.areaX + o37_Game.areaWidth) - (sprite_width / 2)) || (y + vspeed) < (o37_Game.areaY + (sprite_height / 2)) || (y + vspeed) > ((o37_Game.areaY + o37_Game.areaHeight) - (sprite_height / 2)))
{
    instance_create(x, y, oFX_WhiteBall);
    instance_destroy();
}
