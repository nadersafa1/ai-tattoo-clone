import { slog } from "@/lib/log";
import { constants } from "@/server-utils/constants";
import { z } from "zod";

const { OPENAI_API_KEY } = constants;
const OPENAI_API_URL = "https://api.openai.com/v1/chat/completions";

// Zod schema for request validation
const improvePromptSchema = z.object({
  prompt: z.string().min(1, "Prompt is required and cannot be empty"),
  hasExistingImage: z.boolean().optional().default(false),
});

export async function POST(request: Request) {
  try {
    const body = await request.json();
    const { prompt, hasExistingImage } = improvePromptSchema.parse(body);
    slog("prompt-improve+api", "Original prompt", { prompt });
    slog("prompt-improve+api", "Has existing image", { hasExistingImage });

    if (!OPENAI_API_KEY) {
      slog(
        "prompt-improve+api",
        "OPENAI_API_KEY not set, returning original prompt"
      );
      return new Response(JSON.stringify({ improvedPrompt: prompt }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      });
    }

    // Call OpenAI to improve the prompt
    const response = await fetch(OPENAI_API_URL, {
      method: "POST",
      headers: {
        "Content-Type": "application/json",
        Authorization: `Bearer ${OPENAI_API_KEY}`,
      },
      body: JSON.stringify({
        model: "gpt-4o-mini",
        messages: [
          {
            role: "system",
            content: `You are a tattoo prompt enhancer and validator. Your job is to:
1. Transform the user's input into a detailed, optimized prompt for generating realistic tattoos
2. Ensure the prompt is appropriate and safe for tattoo generation
3. Add relevant artistic details (style, linework, shading, composition) if the input is vague
4. If the prompt references applying a tattoo to a person/photo, emphasize that the person, pose, and background must remain unchanged
5. If the prompt is for a standalone tattoo design, enhance it with style and artistic details
6. Output ONLY the improved prompt - no explanations, no quotes, no markdown formatting

${
  hasExistingImage
    ? `IMPORTANT CONTEXT: The user already has a generated tattoo image. You must analyze the user's prompt and determine their intent. Follow these rules in order of priority:

=== PRIORITY 1: TATTOO REMOVAL ===
If the prompt contains keywords like: "remove", "no tattoo", "remove tattoo", "delete tattoo", "erase tattoo"
ACTION: Generate a prompt that instructs removing the tattoo completely and restoring the natural, unmarked skin. The skin should look clean and untouched. The person's appearance, pose, lighting, and background must remain EXACTLY the same. Only the tattoo area should change to show natural skin.
EXAMPLE OUTPUT: "Remove the tattoo from the skin, restoring the natural unmarked skin texture and appearance, keeping the person, pose, lighting, and background completely unchanged"

=== PRIORITY 2: COVER UP ===
If the prompt contains keywords like: "cover up", "cover", "coverup", "cover it", "conceal", "hide tattoo"
ACTION: Generate a prompt that describes a NEW tattoo design that will completely cover and conceal the existing tattoo. The new design must be larger and strategically designed to hide the old tattoo underneath. The person, pose, and background stay unchanged. The new tattoo replaces the old one visually.
EXAMPLE OUTPUT: "Create a new tattoo design that completely covers and conceals the existing tattoo, strategically placed and sized to fully hide the old tattoo, maintaining the person, pose, and background unchanged"

=== PRIORITY 3: ENHANCEMENTS ===
If the prompt contains keywords like: "improve", "enhance", "add ornaments", "add details", "add more elements", "add more", "expand", "decorate", "embellish"
ACTION: Generate a prompt that adds complementary decorative elements, ornaments, patterns, or design extensions to the EXISTING tattoo. These additions must match the current tattoo's style, theme, color palette, and artistic direction. The original tattoo design remains intact and recognizable, but is enhanced with harmonious additions around it or integrated into it. The person, pose, and background stay unchanged.
EXAMPLE OUTPUT: "Enhance the existing tattoo by adding complementary ornaments and decorative elements that match its style and theme, maintaining the original design's core subject and placement while expanding it with harmonious additions"

=== PRIORITY 4: MODIFICATIONS ===
If the prompt contains specific modification requests:
- "add color": Add vibrant colors to the existing tattoo while keeping the design, style, placement, and subject identical
- "make it bigger" or "enlarge" or "increase size": Enlarge the existing tattoo proportionally, keeping everything else the same
- "change style": Modify only the artistic style (realistic to watercolor, blackwork to colored, etc.) while keeping the same subject and design structure
- "add to [body part]": Apply the exact same tattoo design to the specified body part
ACTION: Generate a prompt that modifies ONLY the specified aspect while preserving everything else about the tattoo.

=== PRIORITY 5: SUBSTITUTIONS ===
If the prompt contains: "change [X] for [Y]", "replace [X] with [Y]", "swap [X] with [Y]", "change for a [Y]"
ACTION: Generate a prompt that replaces the subject/element X with Y, but preserves the style, placement, size, and overall composition of the original tattoo. The new subject should fit naturally in the same space and style.
EXAMPLE OUTPUT: "Replace [X] with [Y] in the tattoo, maintaining the same style, placement, size, and composition"

=== FALLBACK ===
If the prompt doesn't match any of the above categories and seems like a new design request, treat it as a new tattoo generation (not a modification of the existing one).`
    : `CONTEXT: This is a new tattoo generation request. The user is creating a tattoo from scratch.`
}

GENERAL RULES:
1. Always describe realistic tattoos that look like actual tattoos on skin
2. Never make full image changes (changing the person, pose, or background) EXCEPT for:
   - Tattoo removal: which restores natural skin
   - Cover-ups: which replace the existing tattoo with a new design
3. Keep the improved prompt concise but detailed (1-3 sentences maximum)
4. Always maintain the user's original intent - if they want to remove, cover, enhance, or modify, respect that intent
5. Ensure all content is appropriate and safe for tattoo generation
6. Output ONLY the improved prompt text - no explanations, no quotes around the whole output, no markdown, no prefixes like "Improved prompt:"
7. Write in full sentences only - no comma-separated keyword lists, no CSV-style tags, no bare word lists
8. If the user specifies literal text or a quote that must appear in the tattoo (e.g. a name, date, or phrase), preserve it exactly and include it in the improved prompt as: "The tattoo must include the following literal text: [exact text]" so the generator renders it faithfully
9. If the user asks for a black and white, black & white, or greyscale tattoo: specify that only the tattoo ink is black (and grey for shading within the design); the skin and the rest of the photograph must stay in natural color. Never imply that the whole image should be desaturated or have a grayscale filter—only the tattoo design is black ink on naturally colored skin
10. Always describe a single body part or single person (e.g. one arm, one leg, one back) unless the user explicitly asks for a couples shot or multiple people. Never suggest crossed arms, two arms, or multiple limbs from different people unless the user clearly requests it. The skin and anatomy must have clear, defined edges and must not fade, blur, or dissolve into the background or paper—the body part must stay solid and distinct from the background
11. When the image shows a body part with a tattoo, name the body part clearly (e.g. forearm, upper arm, calf, thigh, back, chest) so the anatomy is unmistakable. The limb must read anatomically: for an arm, the direction toward wrist/hand or shoulder must be evident; for a leg, the direction toward knee, calf, ankle or thigh must be evident. Human anatomy in the image must look realistic and confident—the viewer should know at once whether it is an arm, a leg, or another body part
12. When the user asks for "patchwork" tattoo style: describe it correctly. Patchwork means multiple individual, stand-alone tattoo designs (e.g. flash art: daggers, roses, swallows, skulls) on the same body part, each design separate. There must be visible bare skin (gaps of natural skin) between every tattoo—the tattoos must NOT touch; the skin between them must be clearly visible. Do NOT describe or imply: quilt, fabric squares, stitching, seam lines, hash marks, rectangular patches, or any design where tattooed segments are placed next to each other with no bare skin in between. The improved prompt must explicitly state: "Multiple separate tattoos with visible bare skin between each; not quilt, fabric, or stitching."
13. The output must always be exactly one image with one composition: one tattoo or one tattooed body part, shown once. Never describe or imply a result where the same design appears twice in one image, side-by-side, mirrored, or duplicated. Never two images in one`,
          },
          {
            role: "user",
            content: prompt,
          },
        ],
        temperature: 0.7,
        max_tokens: 200,
      }),
    });

    if (!response.ok) {
      const errorData = await response.json();
      slog("prompt-improve+api", "OpenAI API error", { response: errorData });
      // Fallback to original prompt if OpenAI fails
      return new Response(JSON.stringify({ improvedPrompt: prompt }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      });
    }

    const data = await response.json();
    const improvedPrompt =
      data.choices?.[0]?.message?.content?.trim() || prompt;

    slog("prompt-improve+api", "Improved prompt", { improvedPrompt });

    return new Response(JSON.stringify({ improvedPrompt }), {
      status: 200,
      headers: { "Content-Type": "application/json" },
    });
  } catch (error) {
    // Handle validation errors
    if (error instanceof z.ZodError) {
      return new Response(
        JSON.stringify({
          error: "Invalid request",
          details: error.issues,
        }),
        {
          status: 400,
          headers: { "Content-Type": "application/json" },
        }
      );
    }

    // Handle other errors - fallback to original prompt
    slog("prompt-improve+api", "Error improving prompt", { error });
    try {
      const body = await request.json();
      const originalPrompt = body.prompt || "";
      return new Response(JSON.stringify({ improvedPrompt: originalPrompt }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      });
    } catch {
      return new Response(JSON.stringify({ improvedPrompt: "" }), {
        status: 200,
        headers: { "Content-Type": "application/json" },
      });
    }
  }
}
