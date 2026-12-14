{ wrapFirefox
, zenPkg
}:

wrapFirefox zenPkg {
  pname = "zen-browser";
  wmClass = "zen";

  extraPolicies = {
    DisableTelemetry = true;
    DisablePocket = true;
    ExtensionSettings = {
      "dfyoutube@example.com" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/df-youtube/latest.xpi";
        installation_mode = "force_installed";
      };
      "{f209234a-76f0-4735-9920-eb62507a54cd}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/unpaywall/latest.xpi";
        installation_mode = "force_installed";
      };
      "firefox-translations-addon@mozilla.org" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/firefox-translations/latest.xpi";
        installation_mode = "force_installed";
      };
      "jid1-q4sG8pYhq8KGHs@jetpack" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/adblock-for-youtube/latest.xpi";
        installation_mode = "force_installed";
      };
      "{34daeb50-c2d2-4f14-886a-7160b24d66a4}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/youtube-shorts-block/latest.xpi";
        installation_mode = "force_installed";
      };
      "sponsorBlocker@ajay.app" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/sponsorblock/latest.xpi";
        installation_mode = "force_installed";
      };
      "idcac-pub@guus.ninja" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/istilldontcareaboutcookies/latest.xpi";
        installation_mode = "force_installed";
      };
      "{c2c003ee-bd69-42a2-b0e9-6f34222cb046}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/auto-tab-discard/latest.xpi";
        installation_mode = "force_installed";
      };
      "@forcereaderview" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/force-reader-view/latest.xpi";
        installation_mode = "force_installed";
      };
      "uBlock0@raymondhill.net" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/ublock-origin/latest.xpi";
        installation_mode = "force_installed";
      };
      "languagetool-webextension@languagetool.org" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/languagetool/latest.xpi";
        installation_mode = "force_installed";
      };
      "jid1-ZAdIEUB7XOzOJw@jetpack" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/duckduckgo-for-firefox/latest.xpi";
        installation_mode = "force_installed";
      };
      "{ddc62400-f22d-4dd3-8b4a-05837de53c2e}" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/read-aloud/latest.xpi";
        installation_mode = "force_installed";
      };
      "addon@darkreader.org" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/darkreader/latest.xpi";
        installation_mode = "force_installed";
      };
      "jid1-BoFifL9Vbdl2zQ@jetpack" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/decentraleyes/latest.xpi";
        installation_mode = "force_installed";
      };
      "87677a2c52b84ad3a151a4a72f5bd3c4@jetpack" = {
        install_url = "https://addons.mozilla.org/firefox/downloads/latest/grammarly-1/latest.xpi";
        installation_mode = "force_installed";
      };
    };
  };

  extraPrefs = ''
    pref("browser.ai.control.sidebarChatbot", false);
    pref("browser.ctrlTab.sortByRecentlyUsed", true);
    pref("browser.download.alwaysOpenPanel", false);
    pref("browser.download.useDownloadDir", false);
    pref("browser.newtabpage.activity-stream.feeds.section.topstories", false);
    pref("browser.newtabpage.activity-stream.feeds.topsites", false);
    pref("browser.newtabpage.enabled", false);
    pref("browser.tabs.closeWindowWithLastTab", false);
    pref("browser.tabs.warnOnClose", true);
    pref("findbar.highlightAll", true);
    pref("general.autoScroll", true);
    pref("network.dns.disablePrefetch", true);
    pref("network.http.speculative-parallel-limit", 0);
    pref("network.prefetch-next", false);
    pref("privacy.donottrackheader.enabled", true);
    pref("privacy.globalprivacycontrol.enabled", true);
    pref("privacy.trackingprotection.enabled", true);
    pref("sidebar.verticalTabs", true);
  '';
}
