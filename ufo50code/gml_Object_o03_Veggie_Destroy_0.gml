var _flydir = scrChoose(-1, 1);

if (verify(o03_Ufo))
    _flydir = sign(x - o03_Ufo.x);

piecedir = 90 - (_flydir * 10) - (scrRandom(45) * _flydir);
pieceframe = 1;
piecesprite = sprite_index;

repeat (2)
{
    var _x = x + (pieceframe * 1 * -_flydir);
    var _y = y + (pieceframe * 1);
    var myPiece = instance_create(_x, _y, o03_VeggiePiece);
    myPiece.direction = piecedir;
    myPiece.sprite_index = piecesprite;
    myPiece.image_index = pieceframe;
    myPiece.speed -= pieceframe * 0.2;
    pieceframe += 2;
}

if (veggieNum < 1)
{
    var mySon = instance_create(xstart, ystart, o03_Veggie);
    mySon.veggieNum = veggieNum + 1;
    mySon.maxFallSpeed = maxFallSpeed + 0.2;
    mySon.maxHorizontalSpeed = maxHorizontalSpeed + 0.4;
}
else if (instance_number(o03_Veggie) <= 1)
{
    instance_create(3648, 96, o03_Tomato);
}
