scrSfx(sfx_special12, 80);
ballSpeed = 0;
o06__Game.golfBuster = true;
o06__Game.golfStrokes = o06__Game.golfStrokesMax;

with (other.id)
    instance_destroy();

with (o06_WallCrack)
{
    image_index = 0;
    image_speed = 0;
}

scrSaveGame(0);
var _tbox = scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, 48, -1000, scrString("upgrade_buster_get_1"), scrString("upgrade_buster_get_2"), "");
_tbox.alignCenter = true;
scrWin(global.GARDEN_WIN);
