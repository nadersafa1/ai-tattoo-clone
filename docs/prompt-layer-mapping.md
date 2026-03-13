# Prompt layer mapping (presets → layers)

Presets and selects map to **one layer each** with no overlap. This keeps Nano Banana reasoning consistent and avoids foundation drift.

## Mapping table

| Preset / select | Layer | Where it goes | Example |
|-----------------|--------|----------------|---------|
| **Tattoo style** (e.g. from featured styles, style picker) | **L5 — Style** | `styleDescription` in `buildTextToImagePrompt(prompt, { styleDescription })` | "Traditional Japanese irezumi, bold black outlines, flat color blocks" |
| **Body part / placement** (e.g. arm, back, chest) | **L2 — Subject / Content** | `bodyPartPlacement` in `buildTextToImagePrompt(prompt, { bodyPartPlacement })` | "Upper arm, outer placement" |
| **Aspect ratio** (e.g. 1:1, 16:9) | **L1 — Composition / Frame** | `aspectRatio` in builders; must match API `generationConfig.imageConfig.aspectRatio` when used | "1:1" |
| **Color option** (black & white vs color) | **L5 — Style** | `colorOption` in `buildCombineTwoImagesPrompt({ colorOption })` | "blackwhite" \| "color" |
| **Custom instructions** (free text) | **L5 — Style** (combine) or user prompt (text-to-image) | `customInstructions` in combine; or part of improved user prompt in L2/L5 for text-to-image | "Keep linework bold" |
| **Output type** (design only vs person shot) | **L0 — Base / Persona** | `outputType` in `buildTextToImagePrompt` / `buildImageEditPrompt` | "design_only" \| "person_shot" |

## Rules

1. **No overlap:** A preset is sent to exactly one layer. Do not put style in both L2 and L5, or placement in both L1 and L2.
2. **L1 aspect ratio:** When the client or API sends an aspect ratio, pass it into the builder so L1 text and `generationConfig.imageConfig.aspectRatio` stay in sync.
3. **Design Only vs Person Shot:** Mutually exclusive. Set via `outputType`; L0 persona text is chosen accordingly (no separate L0 for "both").
4. **Style presets:** When you have structured style data (e.g. from `featured-tattoos`), pass it as `styleDescription` so it is merged only into L5.
5. **Body part presets:** When you have structured body part/placement data, pass it as `bodyPartPlacement` so it is merged only into L2.

## Usage in code

- **Text-to-image:** `buildTextToImagePrompt(improvedPrompt, { outputType, aspectRatio, styleDescription, bodyPartPlacement })`.
- **Image edit:** `buildImageEditPrompt(prompt, { isSubstitutionRequest, outputType, improvePrompt })`.
- **Combine two images:** `buildCombineTwoImagesPrompt({ colorOption, customInstructions, aspectRatio })`.

When adding new presets or selects, assign them to one layer from the table above and add the option to the corresponding builder.
