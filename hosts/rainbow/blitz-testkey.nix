# A software security key for testing Blitz's passkey signing page in
# Firefox (Blitz #20 stage B, deploy/targets/blitz-local/passkeys).
# `nix run .#blitzTestKey -- run` makes a virtual FIDO device through
# /dev/uhid, which is root-only by default.
#
# uhid lets its user create any HID device (a keyboard as easily as a
# security key), so only the uhid group gets it, not every local user.
# The hidraw node the key creates needs nothing here: systemd's fido_id
# rule tags FIDO devices for uaccess, so the seated user's Firefox can open it.
{ ... }:
{
  boot.kernelModules = [ "uhid" ];

  users.groups.uhid = { };
  users.users.vcaaron.extraGroups = [ "uhid" ];

  services.udev.extraRules = ''
    KERNEL=="uhid", SUBSYSTEM=="misc", GROUP="uhid", MODE="0660"
  '';
}
