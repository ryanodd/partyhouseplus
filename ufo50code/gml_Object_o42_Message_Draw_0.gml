scrSetFont(fontType);

if (fontColor != -1)
    draw_set_color(fontColor);
else if (verify(o42_Game))
    draw_set_color(o42_Game.colorList[o42_Game.colorIndex]);

message = string_even(message, 4);
scrDrawTextCentered(message, xPos, yPos, 8, width);
