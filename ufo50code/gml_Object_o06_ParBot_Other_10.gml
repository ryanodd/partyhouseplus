scrSfx(sfx_explosion09, 70, false, false);
var _x = x;
var _y = y;

with (o06__Game)
{
    for (var n = 0; n < 15; n++)
    {
        if (floor(parbot[n]) == 0)
        {
            parbot[n] = floor(_x + (_y * 10000000));
            break;
        }
    }
}

var _textbox_width = (global.g06_tw / 8) - 4;
var _str = scrStringSplit("parbot_destroy", _textbox_width, 3);
scrDrawTextBoxEx(global.g06_tx, global.g06_ty, global.g06_tw, global.g06_th, -1000, _str[0], _str[1], _str[2], data[0], data[1], data[2]);
destroyed = 1;
scrSaveGame(0);
