final: prev:
let
  helium = prev.callPackage ./helium.nix { };
in
{
  inherit helium;

  # Deprecated: Helium ships with Widevine, so this is now just `helium`.
  helium-wv = builtins.trace
    "helium-wv is deprecated: Helium ships with Widevine, use helium instead"
    helium;
}
