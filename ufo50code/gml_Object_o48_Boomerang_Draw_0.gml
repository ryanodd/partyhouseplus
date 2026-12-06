if (!verify(o48_Game))
    exit;

var roundX = true_round(x);
var roundY = true_round(y);

for (var i = 0; i < o48_Game.NUM_RESOURCES; i++)
{
    if (resources[i] != 0)
        draw_sprite(s48_Resource, i, roundX - 8, y - 8);
}

if (meat)
    draw_sprite(s48_Bait, 0, roundX, roundY);

if (healthUpgrades)
    draw_sprite(s48_HealthUpgrade, 0, roundX - 8, roundY - 8);

if (mapParts)
    draw_sprite(s48_TreasureMap, 0, roundX - 8, roundY - 8);

if (itemType)
    draw_sprite(s48_Item, itemType, roundX - 8, roundY - 8);

draw_sprite(sprite_index, image_index, roundX, roundY);
var shell = instance_place(x, y, o48_Shell);

if (verify(shell))
{
    if (shell.faceDirection == shell.DOWN)
        draw_sprite(s48_ArmoredShellCover, 0, shell.x, shell.y);
    
    if (shell.faceDirection == shell.UP)
        draw_sprite(s48_ArmoredShellCover, 1, shell.x, shell.y);
    
    if (shell.faceDirection == shell.RIGHT)
        draw_sprite(s48_ArmoredShellCover, 2, shell.x, shell.y);
    
    if (shell.faceDirection == shell.LEFT)
        draw_sprite_ext(s48_ArmoredShellCover, 2, shell.x, shell.y, -1, 1, 0, c_white, 1);
}
