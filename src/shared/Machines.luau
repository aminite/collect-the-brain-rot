local ReplicatedStorage = game:GetService("ReplicatedStorage")

local config = {

    ["Tung Tung Tung Sahur"] = {
        Color = Color3.fromRGB(172, 122, 75),
        GeneratedCurrency = 1,
        Rarity = "Common",
        model = ReplicatedStorage.Machines["Tung Tung Tung Sahur"],
        chance = 0.34,
        BillBoardYOffset = 1.6,
        Price = 500,
        Image = "rbxassetid://98134243630071"
    },

    ["Pipi Avocado"] = {
        Color = Color3.fromRGB(204, 255, 110),
        GeneratedCurrency = 2,
        Rarity = "Common",
        model = ReplicatedStorage.Machines["Pipi Avocado"],
        chance = 0.2223,
        BillBoardYOffset = 1.5,
        Price = 1000,
        Image = "rbxassetid://100743480979980"
    },

    ["Lirilì Larilà"] = {
        Color = Color3.fromRGB(85, 255, 0),
        GeneratedCurrency = 3,
        Rarity = "Common",
        model = ReplicatedStorage.Machines["Lirilì Larilà"],
        chance = 0.17,
        BillBoardYOffset = 1.25,
        Price = 2500,
        Image = "rbxassetid://140613958499284"
    },

    ["Chimpanzini Bananini"] = {
        Color = Color3.fromRGB(228, 255, 106),
        GeneratedCurrency = 4,
        Rarity = "Common",
        model = ReplicatedStorage.Machines["Chimpanzini Bananini"],
        chance = 0.10,
        BillBoardYOffset = 1.5,
        Price = 5000,
        Image = "rbxassetid://70644996187776"
    },

    ["Tralalero Tralala"] = {
        Color = Color3.fromRGB(0, 81, 255),
        GeneratedCurrency = 6,
        Rarity = "Rare",
        model = ReplicatedStorage.Machines["Tralalero Tralala"],
        chance = 0.06,
        BillBoardYOffset = 1.7,
        Price = 10000,
        Image = "rbxassetid://90511633488375"
    },

    ["Tralalita Tralala"] = {
        Color = Color3.fromRGB(241, 88, 255),
        GeneratedCurrency = 8,
        Rarity = "Rare",
        model = ReplicatedStorage.Machines["Tralalita Tralala"],
        chance = 0.045,
        BillBoardYOffset = 1.7,
        Price = 15000,
        Image = "rbxassetid://107249280686313"
    },

    ["Avocadorilla"] = {
        Color = Color3.fromRGB(156, 190, 0),
        GeneratedCurrency = 12,
        Rarity = "Rare",
        model = ReplicatedStorage.Machines["Avocadorilla"],
        chance = 0.03,
        BillBoardYOffset = 2,
        Price = 20000,
        Image = "rbxassetid://70644996187776"
    },

    ["Te Te Te Sahur"] = {
        Color = Color3.fromRGB(255, 157, 76),
        GeneratedCurrency = 16,
        Rarity = "Rare",
        model = ReplicatedStorage.Machines["Te Te Te Sahur"],
        chance = 0.02,
        BillBoardYOffset = 2,
        Price = 30000,
        Image = "rbxassetid://137328227971819"
    },

    ["Strawberry Elephant"] = {
        Color = Color3.fromRGB(255, 95, 122),
        GeneratedCurrency = 22,
        Rarity = "Legendary",
        model = ReplicatedStorage.Machines["Strawberry Elephant"],
        chance = 0.012,
        BillBoardYOffset = 1.5,
        Price = 50000,
        Image = "rbxassetid://76306050820010"
    },

    ["La Vacca Saturno Saturnita"] = {
        Color = Color3.fromRGB(171, 255, 237),
        GeneratedCurrency = 30,
        Rarity = "Legendary",
        model = ReplicatedStorage.Machines["La Vacca Saturno Saturnita"],
        chance = 0.0007,
        BillBoardYOffset = 1,
        Price = 80000,
        Image = "rbxassetid://93642056192686"
    },

    ["Dragon Cannelloni"] = {
        Color = Color3.fromRGB(255, 149, 49),
        GeneratedCurrency = 45,
        Rarity = "Legendary",
        model = ReplicatedStorage.Machines["Dragon Cannelloni"],
        chance = 0,
        BillBoardYOffset = 1,
        Price = 120000,
        Image = "rbxassetid://79875834839829"
    }
}

return config
