{ inputs, ... }:

{
  flake.homeModules.firefox =
    { pkgs, ... }:
    {
      # https://wiki.nixos.org/wiki/Firefox/en#Advanced
      programs.firefox = {
        enable = true;
        # firefox esr won't apply the profile settings, until I figure out how
        # to make that work I will just have to suffer with the latest branch
        #package = pkgs.firefox-esr;

        policies = {
          AIControls = {
            Default = {
              Value = "blocked";
              Locked = true;
            };
          };
          AppAutoUpdate = false;
          BackgroundAppUpdate = false;
          Cookies = {
            Locked = true;
            Behavior = "partition-foreign";
            BehaviorPrivateBrowsing = "partition-foreign";
          };
          DisableAccounts = true;
          DisableDefaultBrowserAgent = true;
          DisableFeedbackCommands = true;
          DisableFirefoxScreenshots = true;
          DisableFirefoxStudies = true;
          DisableFirefoxAccounts = true;
          DisablePocket = true;
          DisableProfileImport = true;
          DisableProfileRefresh = true;
          DisableRemoteImprovements = true;
          DisableSystemAddonUpdate = true;
          DisableTelemetry = true;
          DisplayBookmarksToolbar = "newtab";
          DontCheckDefaultBrowser = true;
          EnableTrackingProtection = {
            Value = true;
            Locked = true;
            Cryptomining = true;
            Fingerprinting = true;
            EmailTracking = true;
            SuspectedFingerprinting = true;
            Category = "strict";
            BaselineExceptions = true;
            ConvenienceExceptions = true;
          };
          ExtensionUpdate = false;
          FirefoxHome = {
            Search = true;
            Weather = false;
            TopSites = false;
            SponsoredTopSites = false;
            Highlights = false;
            Pocket = false;
            Stories = false;
            SponsoredPocket = false;
            SponsoredStories = false;
            Snippets = false;
            Locked = true;
          };
          # US only, but if it ever comes to EU it's already off
          FirefoxSuggest = {
            WebSuggestions = false;
            SponsoredSuggestions = false;
            ImproveSuggest = false;
            Locked = true;
          };
          # this gets overridden by AIControls, but it can't hurt to have it
          GenerativeAI = {
            Enabled = false;
            Locked = true;
          };
          Homepage = {
            URL = "about:home";
            Locked = true;
            StartPage = "homepage-locked";
            NewTabOnRestore = true;
          };
          HttpsOnlyMode = "force_enabled";
          InstallAddonsPermission = {
            Default = false;
          };
          IPProtectionAvailable = false;
          ManualAppUpdateOnly = true;
          # makes the new tab page the firefox homepage
          NewTabPage = true;
          NoDefaultBookmarks = true;
          OfferToSaveLogins = false;
          # disables first run page
          OverrideFirstRunPage = "";
          # disables post update page
          OverridePostUpdatePage = "";
          Permissions = {
            Camera = {
              BlockNewRequests = false;
              Locked = true;
            };
            Microphone = {
              BlockNewRequests = false;
              Locked = true;
            };
            Autoplay = {
              Default = "allow-audio-video";
              Locked = true;
            };
            Location = {
              BlockNewRequests = true;
              Locked = true;
            };
            Notifications = {
              BlockNewRequests = true;
              Locked = true;
            };
            VirtualReality = {
              BlockNewRequests = true;
              Locked = true;
            };
            ScreenShare = {
              BlockNewRequests = false;
              Locked = true;
            };
          };
          PromptForDownloadLocation = true;
          RequestedLocales = [
            "nl"
            "en-GB"
          ];
          SearchEngines = {
            Default = "DuckDuckGo Lite";
            DefaultPrivate = "DuckDuckGo Lite";
            Add = [
              {
                Name = "DuckDuckGo Lite";
                URLTemplate = "https://www.duckduckgo.com/lite/?q={searchTerms}";
                Method = "GET";
                IconURL = "https://www.duckduckgo.com/favicon.ico";
                Alias = "@ddgl";
                Description = "DuckDuckGo Lite";
              }
            ];
            Remove = [
              "Google"
              "Bing"
              "DuckDuckGo"
              "eBay"
              "Ecosia"
              "Perplexity"
              "Qwant"
              "Wikipedia"
              "Wikipedia (nl)"
            ];
            PreventInstalls = true;
          };
          SkipTermsOfUse = true;
          UserMessaging = {
            WhatsNew = false;
            ExtensionRecommendations = false;
            FeatureRecommendations = false;
            UrlbarInterventions = false;
            SkipOnboarding = true;
            MoreFromMozilla = false;
            FirefoxLabs = false;
            Locked = true;
          };
        };

        languagePacks = [
          "nl"
          "en-GB"
        ];

        profiles.default = {
          id = 0;
          name = "default";
          isDefault = true;

          settings = {
            # enables extensions by default
            extensions.autoDisableScopes = 0;
          };

          # search = {
          #   force = true;
          #   default = "ddgl";
          #   privateDefault = "ddgl";
          #
          #   # https://discourse.nixos.org/t/combining-best-of-system-firefox-and-home-manager-firefox-settings/37721/2
          #   engines.ddgl.urls = [
          #     {
          #       template = "https://duckduckgo.com/lite/?";
          #       params = [
          #         {
          #           name = "q";
          #           value = "{searchTerms}";
          #         }
          #       ];
          #     }
          #   ];
          # };

          extensions = {
            force = true;
            packages = with pkgs.nur.repos.rycee.firefox-addons; [
              ublock-origin
              privacy-badger
            ];
          };
        };
      };

      home.sessionVariables = {
        BROWSER = "firefox";
      };
    };
}
