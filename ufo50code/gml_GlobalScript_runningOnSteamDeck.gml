function runningOnSteamDeck()
{
    return environment_get_variable("SteamDeck") == "1";
}
