# Layered prompts — Nano Banana Pro (AI tattoo generator)

All prompts in this app are built for **AI tattoo generation only**. Every output is tattoo-related: standalone tattoo design, tattoo on skin/body, or tattoo edit (removal, cover-up, enhancement). There is no generic image mode.

---

## Structure (L0 → L5)

Prompts follow a **layered format** compatible with the Nano Banana Pro validator:

- Layers are separated by **double newlines** (`\n\n`).
- Each layer starts with a header: **`[LAYER N — TITLE]`**.
- Within each layer, **FORBIDDEN** always comes **before** **REQUIRED**.
- Content is **natural language (prose)** only — no CSV, no tag lists.

| Layer | Title | Purpose |
|-------|--------|--------|
| **L0** | Base / Persona | Tattoo generator persona; global FORBIDDEN (no frames/borders, no non-tattoo, no multiple images); REQUIRED (single image, tattoo-only). |
| **L1** | Composition / Frame | FORBIDDEN/REQUIRED for single-shot composition, no letterboxing, natural FOV. |
| **L2** | Subject / Content | FORBIDDEN/REQUIRED for one coherent tattoo subject; **user prompt or task description goes here**. |
| **L3** | Detail | Optional; detail-level constraints when needed. |
| **L4** | Lighting / Atmosphere | FORBIDDEN/REQUIRED for realistic skin and tattoo lighting. |
| **L5** | Style | **Style instructions, color option, custom instructions** (and user style when applicable). |

---

## What gets sent where

| Flow | L0–L4 | L2 content | L5 content |
|------|--------|------------|------------|
| **Text-to-image** | Fixed base (persona, composition, lighting) | User prompt (tattoo description) | Same description + “realistic tattoo presentation” |
| **Image edit** | Same base | User request + preserve/substitute context | “Preserve or adapt style per request” |
| **Combine two images** | Same base | Fixed: extract tattoo, apply to body, blend, match lighting | Color option (B&W vs color) + optional custom instructions |

---

## Files in this folder

| File | Role |
|------|------|
| **`constants.ts`** | Layer titles (`LAYER_HEADERS`), separator (`LAYER_SEPARATOR`), and all fixed L0–L5 text (persona, FORBIDDEN/REQUIRED blocks). Tattoo-scoped only. |
| **`build-layered-prompt.ts`** | Core builder: takes an array of `{ id, content }` segments, sorts by id, prepends `[LAYER N — TITLE]`, joins with `\n\n`. |
| **`build-text-to-image.ts`** | `buildTextToImagePrompt(userPrompt)` — full layered prompt for text-to-image. User text goes in L2 and L5. |
| **`build-image-edit.ts`** | `buildImageEditPrompt(userPrompt, options)` — layered prompt for image editing. Options: `isSubstitutionRequest`, `improvePrompt`. When `improvePrompt` is false, returns raw user prompt. |
| **`build-combine-two-images.ts`** | `buildCombineTwoImagesPrompt(options)` — layered prompt for “tattoo from one image onto body from another”. Options: `colorOption` (`"blackwhite"` \| `"color"`), `customInstructions`. |
| **`types.ts`** | `LayerId`, `PromptMode`, `CombineTwoImagesOptions`, `ImageEditOptions`. |
| **`index.ts`** | Re-exports builders, types, and constants. |

---

## Usage

### Server (API)

- **Text-to-image:** `server-utils/generation-utils.ts` → `enhancePromptForTextToImage(prompt)` calls `buildTextToImagePrompt(prompt)`.
- **Image edit (text + image):** `enhancePromptForImageEditing(prompt, improvePrompt)` calls `buildImageEditPrompt(prompt, { isSubstitutionRequest, improvePrompt })`.

API routes (`src/app/api/nano/text-to-image+api.ts`, `text-and-image-to-image+api.ts`) keep using these `enhancePrompt*` functions; no route changes needed.

### Client

- **Combine two images (Playground):** Import `promptToCombineTwoImages` from `@/lib/featured-tattoos`. It is `buildCombineTwoImagesPrompt()` with default options (color, no custom instructions).
- **Combine two images (TattooCreation flow):** Import `buildCombineTwoImagesPrompt` from `@/lib/prompts` and call it with `{ colorOption, customInstructions }` (e.g. in `TattooGenerationResult.tsx`).

### Example (combine two images with options)

```ts
import { buildCombineTwoImagesPrompt } from "@/lib/prompts";

const prompt = buildCombineTwoImagesPrompt({
  colorOption: "blackwhite",
  customInstructions: "Keep the linework bold",
});
```

### Example (text-to-image — server only)

```ts
import { buildTextToImagePrompt } from "@/lib/prompts";

const fullPrompt = buildTextToImagePrompt(improvedUserPrompt);
// Send fullPrompt to Nano Banana Pro
```

---

## Golden rule

**Everything is tattoo-scoped.** Personas, layers, FORBIDDEN/REQUIRED, and options (Design Only, Person Shot, color, custom instructions) must always produce or constrain **tattoo-related output** only. There is no generic image path.

---

## Related docs

- **Improvement plan (audit protocol):** `docs/NANO_BANANA_PROMPT_IMPROVEMENT_PLAN.md` — full criteria (Structural Integrity, Semantic Quality, Negative Constraint Logic, Business Logic) and implementation phases.
- **Main README:** project root `README.md` — getting started, deployment, and link to this prompt system.
