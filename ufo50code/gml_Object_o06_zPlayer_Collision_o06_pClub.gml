scrSfx(sfx_special02, 80);
ballSpeed = 0;
o06__Game.golfStrokesMax += o06__Game.clubStrokeValue;
o06__Game.golfStrokes = o06__Game.golfStrokesMax;

with (other.id)
{
    for (var n = 0; n < 20; n += 1)
    {
        if (floor(o06__Game.clubs[n]) == 0)
        {
            o06__Game.clubs[n] = floor(x + (y * 10000000));
            break;
        }
    }
    
    instance_destroy();
}

scrSaveGame(0);
var _tbox = scrDrawTextBoxString(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, "upgrade_stroke_get");
_tbox.alignCenter = true;

if (_tbox.str[1] == "" && _tbox.str[2] == "")
{
    _tbox.str[1] = _tbox.str[0];
    _tbox.str[0] = "";
}
