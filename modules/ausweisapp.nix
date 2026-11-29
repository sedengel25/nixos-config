# AusweisApp — Online-Ausweisfunktion (eID) des Personalausweises.
#
# Installiert die AusweisApp. openFirewall öffnet den Port, über den ein
# Smartphone (mit der AusweisApp im Modus "Smartphone als Kartenleser")
# im selben WLAN als Kartenleser gefunden wird. Ohne USB-NFC-Leser ist das
# der übliche Weg am Laptop/Desktop.
{ ... }:

{
  programs.ausweisapp = {
    enable = true;
    openFirewall = true;
  };
}
