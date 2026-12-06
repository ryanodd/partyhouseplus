scrSfx(sfx_special12, 80);
ballSpeed = 0;
o06__Game.golfBrake = true;
o06__Game.golfStrokes = o06__Game.golfStrokesMax;

with (other.id)
    instance_destroy();

scrSaveGame(0);
var _tbox = scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, scrString("upgrade_brake_get_1"), scrString("upgrade_brake_get_2"), scrString("upgrade_brake_get_3"));
_tbox.alignCenter = true;
