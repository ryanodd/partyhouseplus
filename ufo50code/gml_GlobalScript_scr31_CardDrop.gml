function scr31_CardDrop(arg0, arg1, arg2)
{
    var _x = arg0;
    var _y = arg1;
    var _chance = arg2;
    
    if (_chance == 0)
        exit;
    
    if (!instance_exists(o31_Mas))
        exit;
    
    if (scrIRandom(99) <= _chance)
    {
        var _seed = rngSeed;
        
        if (_seed < 0)
            _seed = scrIRandom(4);
        
        var cardBag;
        
        with (o31_Mas)
        {
            for (var i = 0; i < 6; i++)
            {
                var _player = i div 3;
                var _slot = i % 3;
                var _currCard = cardSlot[_player][_slot];
                
                if (_currCard == UnknownEnum.Value_5)
                    cardBag[i] = _seed;
                else
                    cardBag[i] = _currCard;
            }
        }
        
        var _cardType = cardBag[scrIRandom(5)];
        var _xCard = scrQuantize(_x - 8, 16);
        var _yCard = scrQuantize(_y - 8, 16);
        var card = instance_create(_xCard, _yCard, o31_Card);
        
        with (card)
        {
            type = _cardType;
            image_index = _cardType;
            var _otherCard = instance_place(x, y, o31_Card);
            
            with (_otherCard)
                instance_destroy();
        }
    }
}

enum UnknownEnum
{
    Value_5 = 5
}
