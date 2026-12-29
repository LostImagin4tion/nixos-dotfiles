{ lib, pkgs, zen-browser, ... }:

{
  users.users.lostimagination.packages = [
    (import zen-browser { inherit pkgs; }).beta
  ];

  xdg.mime.defaultApplications = lib.genAttrs [
    "text/html"
    "application/xhtml+xml"
    "x-scheme-handler/http"
    "x-scheme-handler/https"
  ] (_: "zen-beta.desktop");
}
