function scrSetFont(arg0)
{
    var _font = arg0;
    
    if (font_exists(_font))
    {
        if (global.language == global.LANG_JAPANESE)
        {
            switch (_font)
            {
                case global.fontDefault:
                case global.fontBlocky:
                case global.fontUFO:
                    _font = global.fontDefault_JP;
                    break;
                
                case global.fontDefaultNoShadow:
                case global.fontNoShadow:
                case global.fontTerminal:
                case global.fontHandwriting:
                    _font = global.fontDefaultNoShadow_JP;
                    break;
                
                case global.fontTallBG:
                case global.fontGradient:
                    _font = global.fontTall;
                    break;
                
                case global.fontGrimstone:
                    _font = global.fontGrimstone;
                    break;
                
                case global.fontFancyShort:
                    _font = global.fontFancyShort;
                    break;
                
                case global.fontAvianos:
                    _font = global.fontAvianos;
                    break;
                
                case global.fontBigWestern:
                    _font = global.fontBigWestern;
                    break;
                
                case global.fontDotMatrix:
                    _font = global.fontDotMatrix;
                    break;
                
                case global.fontThinOutline:
                    _font = global.fontDefault_JP;
                    break;
                
                case global.fontKanji12:
                    _font = global.fontKanji12;
                    break;
            }
        }
        
        draw_set_font(_font);
        global.currFont = _font;
        return true;
    }
    else
    {
        trace("BAD FONT!");
        return false;
    }
}
