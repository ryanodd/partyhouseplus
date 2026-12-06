event_inherited();

if (global.mmObj.type == o41_Enemy9 || global.mmObj.type == o41_Enemy9Cave)
    requestShortText = scrStringExt("moldok_cook_qs_alt", "*", DIALOGUE_LENGTH, 0);
else
    requestShortText = requestText;

if (global.mmObj.type == o41_Enemy3Cave)
    completedText[0] = scrStringExt("moldok_cook_c1_alt", "*", DIALOGUE_LENGTH, 0);
else
    scrStringExt("moldok_cook_c1", "*", DIALOGUE_LENGTH, 0);
