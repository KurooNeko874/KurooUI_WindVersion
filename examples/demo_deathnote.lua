-- ============================================================================
-- KurooUI — WindVersion (Death Note — L Edition) — SHOWCASE DEMO
-- Menampilkan tema DeathNote dengan background L_BG.jpg & icon L_Icon.png
-- ============================================================================

local RAW = "https://raw.githubusercontent.com/KurooNeko874/KurooUI_WindVersion/main"
local KurooUI = loadstring(game:HttpGet(RAW .. "/dist/KurooUI.lua"))()

local Window = KurooUI:CreateWindow({
    Title = "KurooUI",
    Author = "Death Note — L Edition",
    Folder = "KurooUI",
    Size = UDim2.fromOffset(580, 460),
    Theme = "DeathNote",
    -- Default otomatis aktif untuk Theme = "DeathNote":
    -- Background = assets/backgrounds/L_BG.jpg
    -- OpenButton.Icon = assets/icons/L_Icon.png
    -- ToggleKey = K (bisa diubah lewat tombol Gear di kanan profil)
})

Window:OnUnload(function()
    print("[KurooUI DeathNote Demo] Unload & cleanup selesai!")
end)

local HomeTab = Window:Tab({
    Title = "Investigation",
    Icon = "eye",
})

HomeTab:Paragraph({
    Title = "Selamat Datang — Death Note (L Edition)",
    Desc = "Tema gothic obsidian-slate, metallic silver-slate border, dan aksen steel blue L lengkap dengan wallpaper & floating icon L bawaan.",
})

HomeTab:Section({ Title = "Controls" })

HomeTab:Toggle({
    Title = "Deduction Mode",
    Desc = "Otomatis mati saat UI di-Unload atau re-execute",
    Value = true,
    Callback = function(state)
        print("[DeathNote] Deduction Mode:", state)
    end,
})

HomeTab:Slider({
    Title = "WalkSpeed",
    Desc = "Kecepatan gerak karakter",
    Step = 1,
    Value = { Min = 16, Max = 150, Default = 50 },
    Callback = function(val)
        print("[DeathNote] WalkSpeed:", val)
    end,
})

HomeTab:Button({
    Title = "Test Notification",
    Desc = "Menampilkan notifikasi tema Death Note",
    Callback = function()
        KurooUI:Notify({
            Title = "L — CASE FILE",
            Content = "Tema Death Note aktif dan berjalan mulus!",
            Duration = 4,
        })
    end,
})
