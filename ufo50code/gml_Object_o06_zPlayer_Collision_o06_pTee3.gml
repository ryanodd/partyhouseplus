scrSfx(sfx_special12, 80);
ballSpeed = 0;
o06__Game.tee3 = true;
o06__Game.teesFound[2] = true;
o06__Game.golfStrokes = o06__Game.golfStrokesMax;

with (other.id)
    instance_destroy();

scrSaveGame(0);
var _tbox = scrDrawTextBoxString(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "holy_tee_collect");
_tbox.alignCenter = true;

if (_tbox.str[1] == "" && _tbox.str[2] == "")
{
    _tbox.str[1] = _tbox.str[0];
    _tbox.str[0] = "";
}
