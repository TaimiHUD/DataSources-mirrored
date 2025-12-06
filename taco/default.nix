{ fetchFromGitHub, runCommand }: let
  file2drv = name: { source, hash }: runCommand name {
    inherit source;
    outputHash = hash;
  } ''
    cp "$source" "$out"
  '';
  repofile = name: { source, sourcePath, hash }: runCommand name {
    inherit source sourcePath;
    outputHashAlgo = null;
    outputHash = hash;
  } ''
    cp "$source/$sourcePath" "$out"
  '';
  mirrored = fetchFromGitHub {
    owner = "TaimiHUD";
    repo = "DataSources-mirrored";
    #branch = "taco";
    rev = "ddb623fdcd8d50b936637d0e625a5021ab55e8d7";
    hash = "sha256-lo9vChrRNkueB8cFVs8kwzk8xXd5VSrEWB1JYvBOdWw=";
  };
in {
  gw2taco.versions."2022-04-05" = rec {
    hash = "sha256-9StPq+IwQQAHmzG/u+oS2BHBKSsEQjEoVcn9zm11q5I=";
    source = fetchFromGitHub {
      owner = "BoyC";
      repo = "GW2TacO";
      rev = "0ccb34c7a8b89a417daeacbc3de3f1bb0a18fa71";
      hash = "sha256-OYP/uKRO9m6j7u3ajL4Fa1pCgW4DwRE0wB/iglkPwsA=";
    };
    sourcePath = "POIs/TacOMarkers.taco";
    src = repofile "TacOMarkers.taco" {
      inherit source sourcePath hash;
    };
  };
  reactif-en.versions = {
    "2024-12-22" = rec {
      hash = "sha256-KL+NaJ10cuTCwqzkxvzF0OwpLPEAxGv7nbh2VlCBt4g=";
      source = mirrored;
      sourcePath = "reactif/2024-12-22/reactif.en.taco";
      src = repofile "reactif-en.taco" {
        inherit source sourcePath hash;
      };
    };
    "2025-03-01" = rec {
      hash = "sha256-hKd7WI3E1J9TpqECx9eLf8l8GBToUy6IJ4lmr+WutwY=";
      source = mirrored;
      sourcePath = "reactif/2025-03-01/reactif.en.taco";
      src = repofile "reactif-en.taco" {
        inherit source sourcePath hash;
      };
    };
  };
  reactif-fr.versions = {
    "2020-11-30" = rec {
      hash = "sha256-7/DYvBiEGNW36pGMm08PsI2uQo/bPKVVRD3FHdyfbak=";
      source = mirrored;
      sourcePath = "reactif/2020-11-30/GW2 TacO ReActif FR Externe.taco";
      src = repofile "reactif-fr.taco" {
        inherit source sourcePath hash;
      };
    };
    "2025-03-01" = rec {
      hash = "sha256-0ZOUCmsSaTuGjHQn0xU0lGUU1YhHgzyOhK/2w2/Xi0g=";
      source = mirrored;
      sourcePath = "reactif/2025-03-01/reactif.fr.taco";
      src = repofile "reactif-fr.taco" {
        inherit source sourcePath hash;
      };
    };
  };
  tryhard.versions."2018-11-19" = rec {
    hash = "sha256-XFD4zU4ZM6IcxWPPOx1C3u0o8T5n9aQZC2bTtWxV604";
    source = mirrored;
    sourcePath = "tryhard/2018-11-19/Deroirs Tryhard Marker Pack.zip";
    src = repofile "tryhard.taco" {
      inherit source sourcePath hash;
    };
  };
}
