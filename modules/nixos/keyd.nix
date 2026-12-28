{ ... }:

{
  # Emulate Mod+LeftClick / Mod+RightClick on Mod+Z / Mod+X so moving the cursor
  # triggers Niri's built-in interactive window move / resize gestures.
  services.keyd = {
    enable = true;
    keyboards.default = {
      ids = [ "*" ];
      settings = {
        meta = {
          z = "M-leftmouse";
          x = "M-rightmouse";
        };
      };
    };
  };
}
