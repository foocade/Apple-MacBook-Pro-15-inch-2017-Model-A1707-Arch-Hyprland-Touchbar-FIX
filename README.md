# Apple-MacBook-Pro-15-inch-2017-Model-A1707-Arch-Hyprland-Touchbar-FIX
This makes the t1 touch bar funcition as normally intended while on Arch


MacBookPro14,3 (A1707): T1 Touch Bar Setup & Recovery

Companion files for MacBookPro14-3-t1-touchbar-setup.pdf. T1Bridge config 2 (host-rendered Touch Bar) on Arch Linux + Hyprland.
Prerequisites

    t1bridge, t1bridge-dkms, dkms, acpi_call-dkms, LTS kernel with DKMS modules (appletbdrm, t1_cfgsel, apple_t1_ncm) built for the running kernel
    Keep Apple's original EFI System Partition intact (T1 firmware lives there)

File map
File 	Destination

t1bridge.conf 	/etc/mkinitcpio.conf.d/t1bridge.conf (then mkinitcpio -P)

modprobe-t1bridge.conf 	/usr/lib/modprobe.d/t1bridge.conf (package-provided reference)

99-zz-t1bridge-touchbar.rules 	/usr/lib/udev/rules.d/99-zz-t1bridge-touchbar.rules

t1-touchbar-override.conf 	~/.config/systemd/user/t1-touchbar.service.d/override.conf

reload-touchbar.sh 	~/.config/hypr/scripts/reload-touchbar.sh (chmod +x)

99-reload-touchbar.sudoers 	/etc/sudoers.d/99-reload-touchbar (chmod 0440)

keybindings-snippet.lua 	append to ~/.config/hypr/conf/keybindings/default.lua

Apply


bootctl set-default arch-linux-lts.efi

sudo install -m 644 t1bridge.conf /etc/mkinitcpio.conf.d/t1bridge.conf

sudo mkinitcpio -P

sudo install -m 644 99-zz-t1bridge-touchbar.rules /usr/lib/udev/rules.d/

sudo udevadm control --reload && sudo udevadm trigger

install -D -m 644 t1-touchbar-override.conf ~/.config/systemd/user/t1-touchbar.service.d/override.conf

systemctl --user daemon-reload && systemctl --user restart t1-touchbar.service

install -D -m 755 reload-touchbar.sh ~/.config/hypr/scripts/reload-touchbar.sh

visudo -cf 99-reload-touchbar.sudoers   # after substituting <username> and <absolute-home>

sudo install -m 440 99-reload-touchbar.sudoers /etc/sudoers.d/99-reload-touchbar



Verify



lsusb | grep 05ac:8600

ls -l /dev/dri/touchbar

systemctl is-active t1-touchbar-hw.service

systemctl --user is-active t1-touchbar.service

dkms status


Note on sleep

T1 config 2 does not survive suspend. Use the companion lid-lock + backlight workaround (MacBookPro14-3-lid-lock-sleep-workaround.pdf) to avoid the broken resume path and keep the Touch Bar alive.
