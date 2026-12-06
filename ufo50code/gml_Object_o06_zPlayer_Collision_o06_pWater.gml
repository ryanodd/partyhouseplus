scrSfx(sfx_special12, 80);
ballSpeed = 0;
o06__Game.golfWaterRoll = true;
o06__Game.golfStrokes = o06__Game.golfStrokesMax;
waterWalk = true;

with (other.id)
    instance_destroy();

scrSaveGame(0);
var _tbox = scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, 48, -1000, scrString("upgrade_water_get_1"), scrString("upgrade_water_get_2"), "");
_tbox.alignCenter = true;
