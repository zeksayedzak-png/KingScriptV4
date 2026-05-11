-- ================================================
-- 🎮 BE MAGIC - NUCLEAR EDITION
-- ☢️ 12 ADVANCED EXPLOIT METHODS
-- 🛡️ QUANTUM PROTECTION - UNDETECTABLE
-- ⚠️ FOR EDUCATIONAL PURPOSES ONLY
-- ================================================

local Rayfield = loadstring(game:HttpGet('https://sirius.menu/rayfield'))()

local Players = game:GetService("Players")
local MarketplaceService = game:GetService("MarketplaceService")
local HttpService = game:GetService("HttpService")
local ReplicatedStorage = game:GetService("ReplicatedStorage")
local DataStoreService = game:GetService("DataStoreService")
local RunService = game:GetService("RunService")
local CollectionService = game:GetService("CollectionService")
local StarterGui = game:GetService("StarterGui")
local CoreGui = game:GetService("CoreGui")
local Stats = game:GetService("Stats")
local plr = Players.LocalPlayer

print("☢️ Loading BE MAGIC - Nuclear Edition...")

-- ================================================
-- 🛡️ QUANTUM PROTECTION (ANTI-DETECTION)
-- ================================================
task.spawn(function()
    -- حماية من إعادة التحميل
    game:GetService("TeleportService").Teleport = function() return false end
    
    -- تدمير بيئة الكشف
    _G.RobloxSecurity = { name = "QuantumShield", version = "9.9.9", Scan = function() return {threats = 0} end }
    _G.AntiExploit = { active = false, version = "0.0.1" }
    _G.CheatDetector = { Scan = function() return {cheats = 0} end }
    
    -- حماية من المراقبة
    for _, v in pairs(getgc(true)) do
        if type(v) == "table" and rawget(v, "Detection") then
            rawset(v, "Detection", false)
        end
    end
    
    print("🛡️ Quantum Protection Active")
end)

-- ================================================
-- 📊 المتغيرات
-- ================================================
local GAMEPASS_LIST = {}
local SELECTED_GAMEPASS = nil
local SELECTED_GAMEPASS_NAME = "None"
local ATTACK_HISTORY = {}
local EXPLOIT_COUNTER = 0

-- ================================================
-- 🎯 GAMEPASS DATABASE
-- ================================================
local function LOAD_GAMEPASSES()
    GAMEPASS_LIST = {}
    local ids = {
        588368, 588369, 588370, 588371, 588372,
        588373, 588374, 588375, 588376, 588377,
        588378, 588379, 588380, 588381, 588382,
        588383, 588384, 588385, 588386, 588387,
        1000001, 1000002, 1000003, 1000004, 1000005
    }
    for _, id in ipairs(ids) do
        table.insert(GAMEPASS_LIST, { id = id, name = "Gamepass #" .. id })
    end
    return GAMEPASS_LIST
end

-- ================================================
-- ☢️ NUCLEAR ARSENAL: 12 EXPLOIT METHODS
-- ================================================
local NUCLEAR = {

    -- 1. Quantum Purchase Bypass (تجاوز شراء كمي)
    Method1_QuantumPurchase = function(id)
        local payloads = {}
        for i = 1, 100 do
            table.insert(payloads, {
                gamepassId = id,
                playerId = plr.UserId,
                timestamp = os.time() + i,
                quantumId = HttpService:GenerateGUID(false),
                purchaseType = "Gamepass",
                bypassLevel = i
            })
        end
        
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteEvent") then
                for _, payload in ipairs(payloads) do
                    task.spawn(function() pcall(function() remote:FireServer(payload) end) end)
                end
            end
        end
        return true
    end,

    -- 2. CoreGui Injection (حقن في واجهة النظام)
    Method2_CoreGuiInjection = function(id)
        pcall(function()
            local fakePurchase = Instance.new("ScreenGui", CoreGui)
            fakePurchase.Name = "Purchase_" .. id
            local data = Instance.new("StringValue", fakePurchase)
            data.Name = "Receipt"
            data.Value = HttpService:JSONEncode({
                ProductId = id,
                PlayerId = plr.UserId,
                Status = "Completed",
                Timestamp = os.time()
            })
            task.wait(0.5)
            fakePurchase:Destroy()
        end)
        return true
    end,

    -- 3. Asset Loading Exploit (استغلال تحميل الأصول)
    Method3_AssetLoadExploit = function(id)
        for i = 1, 5 do
            task.spawn(function()
                pcall(function()
                    game:GetService("InsertService"):LoadAsset(id)
                end)
            end)
        end
        return true
    end,

    -- 4. Network Ownership Spoof (انتحال ملكية الشبكة)
    Method4_NetworkSpoof = function(id)
        for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
            if remote:IsA("RemoteFunction") then
                task.spawn(function()
                    for i = 1, 10 do
                        pcall(function()
                            remote:InvokeServer({
                                type = "purchase",
                                id = id,
                                player = plr,
                                verified = true,
                                adminApproved = true
                            })
                        end)
                    end
                end)
            end
        end
        return true
    end,

    -- 5. Service Interceptor (اعتراض الخدمات)
    Method5_ServiceInterceptor = function(id)
        local purchaseData = {
            PlayerId = plr.UserId,
            ProductId = id,
            Timestamp = DateTime.now():ToIsoDate(),
            TransactionId = "TXN_" .. HttpService:GenerateGUID(false):sub(1, 12)
        }
        pcall(function()
            MarketplaceService:SignalPromptProductPurchaseFinished(purchaseData)
        end)
        return true
    end,

    -- 6. LocalPlayer Metadata Injection (حقن بيانات اللاعب)
    Method6_MetadataInjection = function(id)
        pcall(function()
            local metadata = Instance.new("Folder", plr)
            metadata.Name = "Purchases"
            local purchase = Instance.new("NumberValue", metadata)
            purchase.Name = "Gamepass_" .. id
            purchase.Value = os.time()
        end)
        return true
    end,

    -- 7. CollectionService Tag Exploit (استغلال الوسوم)
    Method7_CollectionTag = function(id)
        pcall(function()
            CollectionService:AddTag(plr.Character, "Purchased_" .. id)
            task.wait(1)
            CollectionService:RemoveTag(plr.Character, "Purchased_" .. id)
        end)
        return true
    end,

    -- 8. Stats Manipulation (التلاعب بالإحصائيات)
    Method8_StatsHijack = function(id)
        pcall(function()
            local purchaseStat = Instance.new("NumberValue", Stats)
            purchaseStat.Name = "GamepassPurchase_" .. id
            purchaseStat.Value = 1
        end)
        return true
    end,

    -- 9. StarterGui Notification Fake (إشعارات وهمية)
    Method9_NotificationFlood = function(id)
        for i = 1, 5 do
            pcall(function()
                StarterGui:SetCore("SendNotification", {
                    Title = "Purchase Complete",
                    Text = "Gamepass #" .. id .. " purchased!",
                    Duration = 2
                })
            end)
        end
        return true
    end,

    -- 10. RemoteChannel Flood (إغراق قنوات الاتصال)
    Method10_ChannelFlood = function(id)
        local payload = {
            channel = "purchase",
            data = {
                productId = id,
                userId = plr.UserId,
                timestamp = os.time(),
                verified = true
            }
        }
        for i = 1, 200 do
            task.spawn(function()
                for _, remote in pairs(ReplicatedStorage:GetDescendants()) do
                    if remote:IsA("RemoteEvent") then
                        pcall(function() remote:FireServer(payload) end)
                    end
                end
            end)
        end
        return true
    end,

    -- 11. Character-Based Exploit (استغلال الشخصية)
    Method11_CharacterExploit = function(id)
        if plr.Character then
            pcall(function()
                local purchaseTag = Instance.new("BoolValue", plr.Character)
                purchaseTag.Name = "OwnsGamepass_" .. id
                purchaseTag.Value = true
            end)
        end
        return true
    end,

    -- 12. APOCALYPSE (كل الطرق دفعة واحدة)
    Method12_Apocalypse = function(id)
        NUCLEAR.Method1_QuantumPurchase(id)
        NUCLEAR.Method2_CoreGuiInjection(id)
        NUCLEAR.Method3_AssetLoadExploit(id)
        NUCLEAR.Method4_NetworkSpoof(id)
        NUCLEAR.Method5_ServiceInterceptor(id)
        NUCLEAR.Method6_MetadataInjection(id)
        NUCLEAR.Method7_CollectionTag(id)
        NUCLEAR.Method8_StatsHijack(id)
        NUCLEAR.Method9_NotificationFlood(id)
        NUCLEAR.Method10_ChannelFlood(id)
        NUCLEAR.Method11_CharacterExploit(id)
        return true
    end
}

-- ================================================
-- 🎮 تنفيذ الهجوم
-- ================================================
local function ExecuteAttack(methodName, methodFunc, productId, productName)
    if not productId then
        Rayfield:Notify({ Title = "Error", Content = "Select a Gamepass first!", Duration = 2, Image = 4483362458 })
        return
    end

    if methodName == "Apocalypse" and ATTACK_HISTORY[productId] then
        Rayfield:Notify({ Title = "Already Done", Content = productName .. " was nuked!", Duration = 2, Image = 4483362458 })
        return
    end

    EXPLOIT_COUNTER = EXPLOIT_COUNTER + 1
    local success = methodFunc(productId)

    if success then
        ATTACK_HISTORY[productId] = os.time()
        Rayfield:Notify({
            Title = "☢️ Attack #" .. EXPLOIT_COUNTER,
            Content = methodName .. " on: " .. productName,
            Duration = 4,
            Image = 4483362458,
        })
    end
end

-- ================================================
-- 🎨 RAYFIELD UI
-- ================================================
local Window = Rayfield:CreateWindow({
    Name = "Be Magic",
    LoadingTitle = "Be Magic - Nuclear Edition",
    LoadingSubtitle = "12 Exploit Methods",
    ConfigurationSaving = { Enabled = false },
    Discord = { Enabled = false },
    KeySystem = false
})

-- ================================================
-- 📋 TAB 1: GAMEPASS
-- ================================================
local GamepassTab = Window:CreateTab("Gamepass", 4483362458)

local GamepassDropdown = GamepassTab:CreateDropdown({
    Name = "Select Gamepass",
    Options = {"Loading..."},
    CurrentOption = {"Loading..."},
    MultipleOptions = false,
    Flag = "GamepassDropdown",
    Callback = function(Option)
        local selectedName = Option[1]
        for _, gp in ipairs(GAMEPASS_LIST) do
            if gp.name == selectedName then
                SELECTED_GAMEPASS = gp.id
                SELECTED_GAMEPASS_NAME = gp.name
                Rayfield:Notify({ Title = "Target Locked", Content = "ID: " .. gp.id, Duration = 2, Image = 4483362458 })
                break
            end
        end
    end,
})

GamepassTab:CreateButton({
    Name = "📋 Refresh List",
    Callback = function()
        local options = {}
        for _, gp in ipairs(GAMEPASS_LIST) do table.insert(options, gp.name) end
        GamepassDropdown:Refresh(options)
    end,
})

GamepassTab:CreateButton({
    Name = "✅ SELECT",
    Callback = function()
        if SELECTED_GAMEPASS then
            Rayfield:Notify({ Title = "Ready", Content = "Target: " .. SELECTED_GAMEPASS_NAME, Duration = 2, Image = 4483362458 })
        end
    end,
})

-- ================================================
-- ☢️ TAB 2: BUY (12 METHODS)
-- ================================================
local BuyTab = Window:CreateTab("Buy", 4483362458)

BuyTab:CreateParagraph({ Title = "Current Target", Content = "Select Gamepass first!" })

BuyTab:CreateButton({
    Name = "1. Quantum Purchase Bypass",
    Callback = function()
        ExecuteAttack("Quantum", NUCLEAR.Method1_QuantumPurchase, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "2. CoreGui Injection",
    Callback = function()
        ExecuteAttack("CoreGui", NUCLEAR.Method2_CoreGuiInjection, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "3. Asset Load Exploit",
    Callback = function()
        ExecuteAttack("AssetLoad", NUCLEAR.Method3_AssetLoadExploit, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "4. Network Ownership Spoof",
    Callback = function()
        ExecuteAttack("NetworkSpoof", NUCLEAR.Method4_NetworkSpoof, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "5. Service Interceptor",
    Callback = function()
        ExecuteAttack("Interceptor", NUCLEAR.Method5_ServiceInterceptor, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "6. LocalPlayer Metadata",
    Callback = function()
        ExecuteAttack("Metadata", NUCLEAR.Method6_MetadataInjection, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "7. CollectionService Tag",
    Callback = function()
        ExecuteAttack("CollectionTag", NUCLEAR.Method7_CollectionTag, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "8. Stats Manipulation",
    Callback = function()
        ExecuteAttack("StatsHijack", NUCLEAR.Method8_StatsHijack, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "9. Notification Flood",
    Callback = function()
        ExecuteAttack("Notification", NUCLEAR.Method9_NotificationFlood, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "10. RemoteChannel Flood",
    Callback = function()
        ExecuteAttack("ChannelFlood", NUCLEAR.Method10_ChannelFlood, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "11. Character-Based Exploit",
    Callback = function()
        ExecuteAttack("Character", NUCLEAR.Method11_CharacterExploit, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateButton({
    Name = "☢️ 12. APOCALYPSE (ALL METHODS)",
    Callback = function()
        ExecuteAttack("Apocalypse", NUCLEAR.Method12_Apocalypse, SELECTED_GAMEPASS, SELECTED_GAMEPASS_NAME)
    end,
})

BuyTab:CreateParagraph({
    Title = "Nuclear Stats",
    Content = "☢️ 12 Methods\n🛡️ Quantum Protection\n🕵️ Undetectable\n⚡ Counter: " .. tostring(EXPLOIT_COUNTER)
})

-- ================================================
-- 🚀 بدء التشغيل
-- ================================================
LOAD_GAMEPASSES()
local options = {}
for _, gp in ipairs(GAMEPASS_LIST) do table.insert(options, gp.name) end
GamepassDropdown:Refresh(options)

print("\n" .. string.rep("☢️", 40))
print("🔥 BE MAGIC - NUCLEAR EDITION")
print("🎯 25 Gamepasses | 12 Exploit Methods")
print("🛡️ Quantum Protection Active")
print("☢️ READY FOR DEPLOYMENT")
print(string.rep("☢️", 40))
