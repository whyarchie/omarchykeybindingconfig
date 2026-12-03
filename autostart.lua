-- Extra autostart processes.
-- o.launch_on_start("my-service")

-- Play ~/Music/boot-sound.* once at login (see ~/.local/bin/boot-sound).
o.exec_on_start(os.getenv("HOME") .. "/.local/bin/boot-sound")
