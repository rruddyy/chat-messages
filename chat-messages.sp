#pragma semicolon 1
#pragma newdecls required

#include <sourcemod>

#define PREFIX "\x02★ ELITEGAMING.RO \x01» "

ConVar g_cvarAds;
char g_sAds[2048], g_sParts[16][256];
int g_iAdsCount, g_iCurrentAd;

public Plugin myinfo = 
{
    name = "Chat Announcements",
    author = "'rudy",
    description = "Simple chat advertisements system",
    version = "1.0"
};

public void OnPluginStart()
{
    g_cvarAds = CreateConVar("sm_chat_ads", "Message 1;Message 2;Message 3", "Separated with ;");
    AutoExecConfig(true, "chat_announcements");

    CreateTimer(90.0, Timer_PrintAd, _, TIMER_REPEAT);
}

public void OnConfigsExecuted()
{
    g_cvarAds.GetString(g_sAds, sizeof(g_sAds));
    g_iAdsCount = ExplodeString(g_sAds, ";", g_sParts, sizeof(g_sParts), sizeof(g_sParts[]));
    g_iCurrentAd = 0;
}

public Action Timer_PrintAd(Handle timer)
{
    if (g_iAdsCount > 0)
    {
        PrintToChatAll("%s%s", PREFIX, g_sParts[g_iCurrentAd]);
        
        g_iCurrentAd++;
        if (g_iCurrentAd >= g_iAdsCount)
            g_iCurrentAd = 0;
    }
    return Plugin_Continue;
}
