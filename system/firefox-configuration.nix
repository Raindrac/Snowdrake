{
	programs = {
		firefox = {
			enable = true;
			policies = {
				DisableFirefoxAccounts = true;
				PasswordManagerEnabled = false;
				AutofillAddressEnabled = false;
				AutofillCreditCardEnabled = false;
				HttpsOnlyMode = "enabled";
				SearchEngines = {
					Default = "DuckDuckGo";
					Remove = [ "Google" "Amazon.com" "Bing" "eBay" "Perplexity" ];
				};
				GenerativeAI = {
					Enabled = false;
				};
				SanitizeOnShutdown = {
					Cache = true;
					Cookies = true;
					FormData = true;
					Sessions = true;
					SiteSettings = true;
					Locked = false;
				};
				FirefoxHome = {
					Search = true;
					TopSites = true;
					SponsoredTopSites = false;
					Highlights = false;
					Pocket = false;
					Stories = false;
					SponsoredPocket = false;
					SponsoredStories = false;
					Snippets = false;
					Locked = true;
				};
				FirefoxSuggest = {
					Locked = true;
				};
				ExtensionSettings = let
					moz = short: "https://addons.mozilla.org/firefox/downloads/latest/${short}/latest.xpi";
				in {
					"*".installation_mode = "blocked";
					
					"uBlock0@raymondhill.net" = {
						install_url = moz "ublock-origin";
						installation_mode = "force_installed";
						updates_disabled = false;
					};
					"noai@duckduckgo.com" = {
						install_url = moz "duckduckgo-no-ai-search";
						installation_mode = "force_installed";
						updates_disabled = false;
					};
					"addon@darkreader.org" = {
						install_url = moz "darkreader";
						installation_mode = "force_installed";
						updates_disabled = false;
					};
				};
			};
			preferences = {
				"browser.newtabpage.activity-stream.topSitesRows" = 4;
				"media.hardwaremediakeys.enabled" = false;
				"privacy.globalprivacycontrol.enabled" = true;
				"privacy.globalprivacycontrol.functionality.enabled" = true;
				"places.history.enabled" = false;
				"browser.urlbar.suggest.addons" = false;
				"browser.urlbar.suggest.bookmark" = false;
				"browser.urlbar.suggest.engines" = false;
				"browser.urlbar.suggest.history" = false;
				"browser.urlbar.suggest.recentsearches" = false;
				"browser.urlbar.suggest.topsites" = false;
				"browser.urlbar.suggest.openpage" = false;
				"browser.urlbar.suggest.quickactions" = false;
				"browser.urlbar.suggest.quicksuggest.all" = false;
				"browser.urlbar.suggest.quicksuggest.nonsponsored" = false;
				"browser.urlbar.suggest.quicksuggest.sponsored" = false;
				"browser.toolbars.bookmarks.visibility" = "never";
			};
		};
	};
}
