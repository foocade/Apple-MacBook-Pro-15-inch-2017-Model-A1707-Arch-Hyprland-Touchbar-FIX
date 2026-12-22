-- Add to ~/.config/hypr/conf/keybindings/default.lua (manual fallback, no Alt):
hl.bind(mainMod .. " + SHIFT + K", hl.dsp.exec_cmd("sudo -n ~/.config/hypr/scripts/reload-touchbar.sh"), { description = "Reload T1 touch bar" })
