import Foundation

struct InspirationTattoo {
    let id: Int
    let title: String
    let style: String
    let styleId: Int  // Maps to featuredTattoos id in the app (deep link)
    let imageUrl: String
}

// styleId maps to featuredTattoos.id in lib/featured-tattoos.ts
// Images from styles (featured-tattoos), designs (sketch-design), and moods (moods.ts, celebrity-tattoos)
let inspirationTattoos: [InspirationTattoo] = [
    // ——— Styles (featured-tattoos gallery) ———
    InspirationTattoo(id: 1, title: "Dotwork", style: "Dotwork", styleId: 15, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/dotwork/arm-female.avif"),
    InspirationTattoo(id: 2, title: "Dotwork", style: "Dotwork", styleId: 15, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/dotwork/back-female-2.avif"),
    InspirationTattoo(id: 3, title: "Patchwork", style: "Patchwork", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/patchwork/arm-female.avif"),
    InspirationTattoo(id: 4, title: "Patchwork", style: "Patchwork", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/patchwork/back-male.avif"),
    InspirationTattoo(id: 5, title: "Couples", style: "Couples / Matching", styleId: 7, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/couples/arm-couple-1.avif"),
    InspirationTattoo(id: 6, title: "Couples", style: "Couples / Matching", styleId: 7, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/couples/wrist-couple-1.avif"),
    InspirationTattoo(id: 7, title: "Mini", style: "Mini", styleId: 10, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/mini/wrist-female-1.avif"),
    InspirationTattoo(id: 8, title: "Mini", style: "Mini", styleId: 10, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/mini/neck-female-1.avif"),
    InspirationTattoo(id: 9, title: "Aesthetic", style: "Aesthetic", styleId: 11, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/aesthetic/arm-female-4.avif"),
    InspirationTattoo(id: 10, title: "Aesthetic", style: "Aesthetic", styleId: 11, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/aesthetic/shoulder-female-1.avif"),
    InspirationTattoo(id: 11, title: "Japanese", style: "Japanese", styleId: 1, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/japanese-2/arm-female.avif"),
    InspirationTattoo(id: 12, title: "Japanese", style: "Japanese", styleId: 1, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/japanese-2/back-male.avif"),
    InspirationTattoo(id: 13, title: "Realistic", style: "Photorealism", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/photorealism-2/arm-female.avif"),
    InspirationTattoo(id: 14, title: "Realistic", style: "Photorealism", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/photorealism-2/back-female.avif"),
    InspirationTattoo(id: 15, title: "Blackwork", style: "Solid Black", styleId: 3, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/blackwork/sketch-design-blackwork-0.avif"),
    InspirationTattoo(id: 16, title: "Old School", style: "Old School", styleId: 4, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/old-school/sketch-design-old-school-0.avif"),
    InspirationTattoo(id: 17, title: "Neo Traditional", style: "Neo Traditional", styleId: 5, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/neo-traditional/sketch-design-neo-traditional-0.avif"),
    InspirationTattoo(id: 18, title: "Watercolor", style: "Watercolor", styleId: 6, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/watercolor/sketch-design-watercolor-0.avif"),
    InspirationTattoo(id: 19, title: "Hindu Goddess", style: "Hindu Goddess / Mythological", styleId: 8, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/hindu-goddess/sketch-design-hindu-goddess-0.avif"),
    InspirationTattoo(id: 20, title: "Chicano", style: "Chicano", styleId: 9, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/chicano/sketch-design-chicano-0.avif"),
    InspirationTattoo(id: 21, title: "Anime", style: "Anime", styleId: 12, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/anime/sketch-design-anime-0.avif"),
    // ——— Designs (sketch-design) ———
    InspirationTattoo(id: 22, title: "Dotwork Design", style: "Dotwork", styleId: 15, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/dotwork/sketch-design-dotwork-0.avif"),
    InspirationTattoo(id: 23, title: "Patchwork Design", style: "Patchwork", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/patchwork/sketch-design-patchwork-2.avif"),
    InspirationTattoo(id: 24, title: "Couples Design", style: "Couples / Matching", styleId: 7, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/couples/sketch-design-couples-3.avif"),
    InspirationTattoo(id: 25, title: "Mini Design", style: "Mini", styleId: 10, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/mini/sketch-design-mini-2.avif"),
    InspirationTattoo(id: 26, title: "Aesthetic Design", style: "Aesthetic", styleId: 11, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/aesthetic/sketch-design-aesthetic-3.avif"),
    InspirationTattoo(id: 27, title: "Japanese Design", style: "Japanese", styleId: 1, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/japanese/sketch-design-japanese-4.avif"),
    InspirationTattoo(id: 28, title: "Realistic Design", style: "Photorealism", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/realistic/sketch-design-realistic-5.avif"),
    InspirationTattoo(id: 29, title: "Blackwork Design", style: "Solid Black", styleId: 3, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/blackwork/sketch-design-blackwork-4.avif"),
    InspirationTattoo(id: 30, title: "Old School Design", style: "Old School", styleId: 4, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/old-school/sketch-design-old-school-5.avif"),
    InspirationTattoo(id: 31, title: "Neo Traditional Design", style: "Neo Traditional", styleId: 5, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/neo-traditional/sketch-design-neo-traditional-6.avif"),
    InspirationTattoo(id: 32, title: "Watercolor Design", style: "Watercolor", styleId: 6, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/watercolor/sketch-design-watercolor-7.avif"),
    InspirationTattoo(id: 33, title: "Hindu Goddess Design", style: "Hindu Goddess / Mythological", styleId: 8, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/hindu-goddess/sketch-design-hindu-goddess-2.avif"),
    InspirationTattoo(id: 34, title: "Chicano Design", style: "Chicano", styleId: 9, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/chicano/sketch-design-chicano-4.avif"),
    InspirationTattoo(id: 35, title: "Anime Design", style: "Anime", styleId: 12, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/designs/anime/sketch-design-anime-5.avif"),
    // ——— Mood: Vintage Soul (styleId 14 Patchwork for deep link) ———
    InspirationTattoo(id: 36, title: "Vintage Soul", style: "Vintage Soul", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/vintage-soul/arm-camera-female.avif"),
    InspirationTattoo(id: 37, title: "Vintage Soul", style: "Vintage Soul", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/vintage-soul/arm-vinyl-male.avif"),
    InspirationTattoo(id: 38, title: "Vintage Soul", style: "Vintage Soul", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/vintage-soul/back-male-vinyl.avif"),
    InspirationTattoo(id: 39, title: "Vintage Soul", style: "Vintage Soul", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/vintage-soul/arm-coffe-female.avif"),
    InspirationTattoo(id: 40, title: "Vintage Soul", style: "Vintage Soul", styleId: 14, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/vintage-soul/chest-female.avif"),
    // ——— Mood: Nature & Serenity (styleId 6 Watercolor) ———
    InspirationTattoo(id: 41, title: "Nature & Serenity", style: "Nature & Serenity", styleId: 6, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/nature-and-serenity/back-female-moon-phases.avif"),
    InspirationTattoo(id: 42, title: "Nature & Serenity", style: "Nature & Serenity", styleId: 6, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/nature-and-serenity/female-forearm-botanical.avif"),
    InspirationTattoo(id: 43, title: "Nature & Serenity", style: "Nature & Serenity", styleId: 6, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/nature-and-serenity/arm-male-botanical.avif"),
    InspirationTattoo(id: 44, title: "Nature & Serenity", style: "Nature & Serenity", styleId: 6, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/nature-and-serenity/hiking-female-arm.avif"),
    InspirationTattoo(id: 45, title: "Nature & Serenity", style: "Nature & Serenity", styleId: 6, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/nature-and-serenity/neck-female-floral.avif"),
    // ——— Mood: Dark & Mythic (styleId 3 Blackwork) ———
    InspirationTattoo(id: 46, title: "Dark & Mythic", style: "Dark & Mythic", styleId: 3, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/dark-mythic/arm-male-snake.avif"),
    InspirationTattoo(id: 47, title: "Dark & Mythic", style: "Dark & Mythic", styleId: 3, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/dark-mythic/shoulder-female.avif"),
    InspirationTattoo(id: 48, title: "Dark & Mythic", style: "Dark & Mythic", styleId: 3, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/dark-mythic/full-arm-female-dark-snake.avif"),
    InspirationTattoo(id: 49, title: "Dark & Mythic", style: "Dark & Mythic", styleId: 3, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/dark-mythic/sleeve-male-dark.avif"),
    InspirationTattoo(id: 50, title: "Dark & Mythic", style: "Dark & Mythic", styleId: 3, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/dark-mythic/arms-female-2.avif"),
    // ——— Athletic / Sports (styleId 2 Realistic) ———
    InspirationTattoo(id: 51, title: "Sports", style: "Sports", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/athletic/irish-fighter-back.avif"),
    InspirationTattoo(id: 52, title: "Sports", style: "Sports", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/athletic/box-arm.avif"),
    InspirationTattoo(id: 53, title: "Sports", style: "Sports", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/athletic/jump-full.avif"),
    InspirationTattoo(id: 54, title: "Sports", style: "Sports", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/athletic/running-back.avif"),
    InspirationTattoo(id: 55, title: "Sports", style: "Sports", styleId: 2, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/athletic/skate-full.avif"),
    // ——— Lifestyle (styleId 11 Aesthetic) ———
    InspirationTattoo(id: 56, title: "Lifestyle", style: "Lifestyle", styleId: 11, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/lifestyle/woman-book-cafe.avif"),
    InspirationTattoo(id: 57, title: "Lifestyle", style: "Lifestyle", styleId: 11, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/lifestyle/urban-train.avif"),
    InspirationTattoo(id: 58, title: "Lifestyle", style: "Lifestyle", styleId: 11, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/lifestyle/coffee-shop.avif"),
    InspirationTattoo(id: 59, title: "Lifestyle", style: "Lifestyle", styleId: 11, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/lifestyle/cycling-sleeve.avif"),
    // ——— Mythology (styleId 8 Hindu Goddess) ———
    InspirationTattoo(id: 60, title: "Mythology", style: "Mythology", styleId: 8, imageUrl: "https://d3ynb031qx3d1.cloudfront.net/ai-tattoo/mythology/arm-boxing.avif"),
]

func getDailyInspiration() -> InspirationTattoo {
    let calendar = Calendar.current
    let dayOfYear = calendar.ordinality(of: .day, in: .year, for: Date()) ?? 1
    let index = (dayOfYear - 1) % inspirationTattoos.count
    return inspirationTattoos[index]
}
