function scr36_SetupScenarios()
{
    for (var i = 0; i < 6; i++)
        ds_list_clear(scenario[i]);
    
    scenarioName[0] = scrStringExt("scenario_1", 0, 16, 0);
    ds_list_add(scenario[0], scr36_CreateCard(CHAR_ALIEN), scr36_CreateCard(CHAR_AUCTIONEER), scr36_CreateCard(CHAR_SECURITY), scr36_CreateCard(CHAR_DRIVER), scr36_CreateCard(CHAR_ROCK_STAR), scr36_CreateCard(CHAR_DANCER), scr36_CreateCard(CHAR_COMEDIAN), scr36_CreateCard(CHAR_MONKEY), scr36_CreateCard(CHAR_TICKET_TAKER), scr36_CreateCard(CHAR_CATERER), scr36_CreateCard(CHAR_DOG), scr36_CreateCard(CHAR_HIPPY), scr36_CreateCard(CHAR_MR_POPULAR));
    scr36_SortCharacters(scenario[0]);
    scenarioName[1] = scrStringExt("scenario_2", 0, 16, 0);
    ds_list_add(scenario[1], scr36_CreateCard(CHAR_WRESTLER), scr36_CreateCard(CHAR_GRILLMASTER), scr36_CreateCard(CHAR_GANGSTER), scr36_CreateCard(CHAR_SPY), scr36_CreateCard(CHAR_CUTE_DOG), scr36_CreateCard(CHAR_PRIVATE_I), scr36_CreateCard(CHAR_MASCOT), scr36_CreateCard(CHAR_WRITER), scr36_CreateCard(CHAR_CLIMBER), scr36_CreateCard(CHAR_INTROVERT), scr36_CreateCard(CHAR_GAMBLER), scr36_CreateCard(CHAR_SUPERHERO), scr36_CreateCard(CHAR_MERMAID));
    scr36_SortCharacters(scenario[1]);
    scenarioName[2] = scrStringExt("scenario_3", 0, 16, 0);
    ds_list_add(scenario[2], scr36_CreateCard(CHAR_PHOTOGRAPHER), scr36_CreateCard(CHAR_STYLIST), scr36_CreateCard(CHAR_HIPPY), scr36_CreateCard(CHAR_CELEBRITY), scr36_CreateCard(CHAR_COUNSELOR), scr36_CreateCard(CHAR_BARTENDER), scr36_CreateCard(CHAR_ATHLETE), scr36_CreateCard(CHAR_CHEERLEADER), scr36_CreateCard(CHAR_WRESTLER), scr36_CreateCard(CHAR_MONKEY), scr36_CreateCard(CHAR_ROCK_STAR), scr36_CreateCard(CHAR_DINOSAUR), scr36_CreateCard(CHAR_GENIE));
    scr36_SortCharacters(scenario[2]);
    scenarioName[3] = scrStringExt("scenario_4", 0, 16, 0);
    ds_list_add(scenario[3], scr36_CreateCard(CHAR_SPY), scr36_CreateCard(CHAR_PRIVATE_I), scr36_CreateCard(CHAR_PHOTOGRAPHER), scr36_CreateCard(CHAR_COMEDIAN), scr36_CreateCard(CHAR_TICKET_TAKER), scr36_CreateCard(CHAR_CATERER), scr36_CreateCard(CHAR_GANGSTER), scr36_CreateCard(CHAR_SECURITY), scr36_CreateCard(CHAR_ATHLETE), scr36_CreateCard(CHAR_STYLIST), scr36_CreateCard(CHAR_CUTE_DOG), scr36_CreateCard(CHAR_DRAGON), scr36_CreateCard(CHAR_LEPRECHAUN));
    scr36_SortCharacters(scenario[3]);
    scenarioName[4] = scrStringExt("scenario_5", 0, 16, 0);
    ds_list_add(scenario[4], scr36_CreateCard(CHAR_GAMBLER), scr36_CreateCard(CHAR_WEREWOLF), scr36_CreateCard(CHAR_CELEBRITY), scr36_CreateCard(CHAR_CUPID), scr36_CreateCard(CHAR_INTROVERT), scr36_CreateCard(CHAR_AUCTIONEER), scr36_CreateCard(CHAR_CLIMBER), scr36_CreateCard(CHAR_DANCER), scr36_CreateCard(CHAR_DOG), scr36_CreateCard(CHAR_HOST), scr36_CreateCard(CHAR_MAGICIAN), scr36_CreateCard(CHAR_UNICORN), scr36_CreateCard(CHAR_GHOST));
    scr36_SortCharacters(scenario[4]);
}
