for (var i = 0; i < instance_number(o05_Piece); i++)
{
    var _piece = instance_find(o05_Piece, i);
    
    if (verify(_piece))
    {
        var _gridX = scr05_GetGridX(_piece.id);
        var _gridY = scr05_GetGridY(_piece.id);
        var _type = _piece.type;
        scr05_HighlightPiecePattern(_type, _gridX, _gridY);
    }
}
