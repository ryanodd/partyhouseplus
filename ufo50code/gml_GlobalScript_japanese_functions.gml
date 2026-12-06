var _sp_ = " ";
global.hiragana_lut = ["あ", "か", "さ", "た", "な", "は", "ま", "や", "ら", "わ", "ぁ", "っ", "い", "き", "し", "ち", "に", "ひ", "み", _sp_, "り", _sp_, "ぃ", _sp_, "う", "く", "す", "つ", "ぬ", "ふ", "む", "ゆ", "る", "を", "ぅ", "ゃ", "え", "け", "せ", "て", "ね", "へ", "め", _sp_, "れ", _sp_, "ぇ", "ゅ", "お", "こ", "そ", "と", "の", "ほ", "も", "よ", "ろ", "ん", "ぉ", "ょ", "～", "？", "！"];
global.katakana_lut = ["ア", "カ", "サ", "タ", "ナ", "ハ", "マ", "ヤ", "ラ", "ワ", "ァ", "ッ", "イ", "キ", "シ", "チ", "ニ", "ヒ", "ミ", _sp_, "リ", _sp_, "ィ", _sp_, "ウ", "ク", "ス", "ツ", "ヌ", "フ", "ム", "ユ", "ル", "ヲ", "ゥ", "ャ", "エ", "ケ", "セ", "テ", "ネ", "ヘ", "メ", _sp_, "レ", _sp_, "ェ", "ュ", "オ", "コ", "ソ", "ト", "ノ", "ホ", "モ", "ヨ", "ロ", "ン", "ォ", "ョ", "～", "？", "！"];

function get_dakuten(arg0)
{
    switch (arg0)
    {
        case "か":
            return "が";
        
        case "き":
            return "ぎ";
        
        case "く":
            return "ぐ";
        
        case "け":
            return "げ";
        
        case "こ":
            return "ご";
        
        case "さ":
            return "ざ";
        
        case "し":
            return "じ";
        
        case "す":
            return "ず";
        
        case "せ":
            return "ぜ";
        
        case "そ":
            return "ぞ";
        
        case "た":
            return "だ";
        
        case "ち":
            return "ぢ";
        
        case "つ":
            return "づ";
        
        case "て":
            return "で";
        
        case "と":
            return "ど";
        
        case "は":
            return "ば";
        
        case "ひ":
            return "び";
        
        case "ふ":
            return "ぶ";
        
        case "へ":
            return "べ";
        
        case "ほ":
            return "ぼ";
        
        case "が":
            return "か";
        
        case "ぎ":
            return "き";
        
        case "ぐ":
            return "く";
        
        case "げ":
            return "け";
        
        case "ご":
            return "こ";
        
        case "ざ":
            return "さ";
        
        case "じ":
            return "し";
        
        case "ず":
            return "す";
        
        case "ぜ":
            return "せ";
        
        case "ぞ":
            return "そ";
        
        case "だ":
            return "た";
        
        case "ぢ":
            return "ち";
        
        case "づ":
            return "つ";
        
        case "で":
            return "て";
        
        case "ど":
            return "と";
        
        case "ば":
            return "は";
        
        case "び":
            return "ひ";
        
        case "ぶ":
            return "ふ";
        
        case "べ":
            return "へ";
        
        case "ぼ":
            return "ほ";
        
        case "カ":
            return "ガ";
        
        case "キ":
            return "ギ";
        
        case "ク":
            return "グ";
        
        case "ケ":
            return "ゲ";
        
        case "コ":
            return "ゴ";
        
        case "サ":
            return "ザ";
        
        case "シ":
            return "ジ";
        
        case "ス":
            return "ズ";
        
        case "セ":
            return "ゼ";
        
        case "ソ":
            return "ゾ";
        
        case "タ":
            return "ダ";
        
        case "チ":
            return "ヂ";
        
        case "ツ":
            return "ヅ";
        
        case "テ":
            return "デ";
        
        case "ト":
            return "ド";
        
        case "ハ":
            return "バ";
        
        case "ヒ":
            return "ビ";
        
        case "フ":
            return "ブ";
        
        case "ヘ":
            return "ベ";
        
        case "ホ":
            return "ボ";
        
        case "ガ":
            return "カ";
        
        case "ギ":
            return "キ";
        
        case "グ":
            return "ク";
        
        case "ゲ":
            return "ケ";
        
        case "ゴ":
            return "コ";
        
        case "ザ":
            return "サ";
        
        case "ジ":
            return "シ";
        
        case "ズ":
            return "ス";
        
        case "ゼ":
            return "セ";
        
        case "ゾ":
            return "ソ";
        
        case "ダ":
            return "タ";
        
        case "ヂ":
            return "チ";
        
        case "ヅ":
            return "ツ";
        
        case "デ":
            return "テ";
        
        case "ド":
            return "ト";
        
        case "バ":
            return "ハ";
        
        case "ビ":
            return "ヒ";
        
        case "ブ":
            return "フ";
        
        case "ベ":
            return "ヘ";
        
        case "ボ":
            return "ホ";
        
        case "ぱ":
            return "ば";
        
        case "ぴ":
            return "び";
        
        case "ぷ":
            return "ぶ";
        
        case "ぺ":
            return "べ";
        
        case "ぽ":
            return "ぼ";
        
        case "パ":
            return "バ";
        
        case "ピ":
            return "ビ";
        
        case "プ":
            return "ブ";
        
        case "ペ":
            return "ベ";
        
        case "ポ":
            return "ボ";
        
        default:
            return "";
    }
}

function get_handakuten(arg0)
{
    switch (arg0)
    {
        case "は":
            return "ぱ";
        
        case "ひ":
            return "ぴ";
        
        case "ふ":
            return "ぷ";
        
        case "へ":
            return "ぺ";
        
        case "ほ":
            return "ぽ";
        
        case "ぱ":
            return "は";
        
        case "ぴ":
            return "ひ";
        
        case "ぷ":
            return "ふ";
        
        case "ぺ":
            return "へ";
        
        case "ぽ":
            return "ほ";
        
        case "ハ":
            return "パ";
        
        case "ヒ":
            return "ピ";
        
        case "フ":
            return "プ";
        
        case "ヘ":
            return "ペ";
        
        case "ホ":
            return "ポ";
        
        case "パ":
            return "ハ";
        
        case "ピ":
            return "ヒ";
        
        case "プ":
            return "フ";
        
        case "ペ":
            return "ヘ";
        
        case "ポ":
            return "ホ";
        
        case "ば":
            return "ぱ";
        
        case "び":
            return "ぴ";
        
        case "ぶ":
            return "ぷ";
        
        case "べ":
            return "ぺ";
        
        case "ぼ":
            return "ぽ";
        
        case "バ":
            return "パ";
        
        case "ビ":
            return "ピ";
        
        case "ブ":
            return "プ";
        
        case "ベ":
            return "ペ";
        
        case "ボ":
            return "ポ";
        
        default:
            return "";
    }
}
