#!/bin/bash

# This script generates the remaining 18 prompt files with basic templates
# You can later expand these with more details

cd "$(dirname "$0")/../prompts"

# Create a simplified prompt file
create_prompt() {
    local filepath="$1"
    local title="$2"
    local description="$3"
    local prompt_text="$4"
    local tags="$5"
    local link="$6"

    cat > "$filepath" << EOF
# $title

## 📖 Description

$description

## 🎯 Use Case

This prompt is designed for image generation tasks that require $title.

## 🤖 Compatible AI Models

- [x] Gemini 2.5 Flash (Image)
- [x] Midjourney
- [x] DALL-E 3
- [ ] Stable Diffusion

## 💬 The Prompt

\`\`\`
$prompt_text
\`\`\`

## 🔧 Customization

Modify the prompt by:
- Adjusting specific details
- Changing style preferences
- Adding or removing requirements

## 💡 Tips & Best Practices

- Be specific about what you want
- Include technical details when needed
- Test different variations
- Iterate based on results

## 🔗 Related Resources

- [More examples on NanoPrompts.org]($link)
- [Getting Started Guide](https://nanoprompts.org/getting-started)

## 🏷️ Tags

\`$tags\`

---

## 📝 Metadata

- **Author:** NanoPrompts Team
- **Date Added:** 2025-01-21
- **Version:** 1.0
- **Tested With:** Gemini 2.5 Flash (Image)

---

💡 **Learn more:** [nanoprompts.org]($link)
EOF

    echo "✓ Created: $filepath"
}

# Product Design (2 more)
create_prompt "image-generation/product-design/lifestyle-visualization.md" \
"Product Lifestyle Visualization" \
"Place your product into realistic lifestyle scenarios for marketing and testing." \
"Place this [PRODUCT] in 3 lifestyle scenarios:
1. On a work desk, next to a laptop and coffee cup, clean modern style.
2. In a gym, worn by a person lifting dumbbells, dynamic and energetic.
3. In an outdoor park, natural morning light.

Style: realistic photography, professional quality." \
"product-design lifestyle-photography marketing realistic gemini" \
"https://nanoprompts.org/use-cases/product-design-visualization/lifestyle-visualization.html"

create_prompt "image-generation/product-design/exploded-view.md" \
"Product Exploded View Diagram" \
"Generate technical exploded view diagrams showing internal components." \
"Generate an exploded view of [PRODUCT], showing:
- Outer shell
- Internal components (list each)
- Assembly structure

Style: clean white background, labeled components, technical diagram quality." \
"product-design technical-diagram exploded-view documentation gemini" \
"https://nanoprompts.org/use-cases/product-design-visualization/exploded-view-storyboard.html"

# Image Editing (4 prompts)
create_prompt "image-generation/image-editing/photo-enhancement.md" \
"Photo Beautification & Enhancement" \
"Enhance smartphone photos to professional quality with AI-powered optimization." \
"Beautify this photo: enhance lighting and skin tone, smooth blemishes naturally, slightly boost contrast and saturation, keep overall look realistic and flattering." \
"photo-editing enhancement beautification portrait gemini beginner-friendly" \
"https://nanoprompts.org/use-cases/image-editing-retouching/photo-beautification.html"

create_prompt "image-generation/image-editing/object-removal.md" \
"Object & Person Removal" \
"Remove unwanted objects or people from photos seamlessly." \
"Remove [OBJECT/PERSON DESCRIPTION] from the image. Maintain natural background, seamless blending, realistic lighting." \
"photo-editing object-removal cleanup inpainting gemini" \
"https://nanoprompts.org/use-cases/image-editing-retouching/element-add-remove-replace.html"

create_prompt "image-generation/image-editing/background-replacement.md" \
"Background Scene Replacement" \
"Replace photo backgrounds while maintaining natural lighting and perspective." \
"Replace background with [NEW LOCATION], maintain person/object lighting consistency, natural shadows, realistic perspective." \
"photo-editing background-replacement scene-change realistic gemini" \
"https://nanoprompts.org/use-cases/image-editing-retouching/background-replacement.html"

create_prompt "image-generation/image-editing/photo-restoration.md" \
"Old Photo Restoration & Colorization" \
"Restore and colorize old, damaged, or faded photographs." \
"Restore and colorize this image so everything has color (coherently) but feels cinematic. Rich colors. Make it look like a high-quality photo taken today, shot on Leica." \
"photo-editing restoration colorization old-photos repair gemini" \
"https://nanoprompts.org/use-cases/image-editing-retouching/old-photo-restoration.html"

# Character Creative (4 prompts)
create_prompt "image-generation/character-creative/3d-figure-generation.md" \
"3D Figure/Collectible Generation" \
"Transform character artwork into realistic 3D figure/collectible visualizations." \
"Create a 1/7 scale commercialized figure of the character in the illustration, in a realistic style. Place the figure on a desk, using a circular transparent acrylic base. Professional product photography." \
"character-design 3d-figure collectible figure toys gemini" \
"https://nanoprompts.org/use-cases/character-creative-transformation/3d-figure-generation.html"

create_prompt "image-generation/character-creative/cosplay-transformation.md" \
"Cosplay Character Transformation" \
"Transform a person's photo to cosplay any character with accurate costume and makeup." \
"Make person from image 1 cosplay as character from image 2, matching costume, makeup, props, and pose." \
"character-transformation cosplay costume fashion gemini creative" \
"https://nanoprompts.org/use-cases/character-creative-transformation/cosplay-transformation.html"

create_prompt "image-generation/character-creative/manga-storyboard.md" \
"Manga Comic Panel Generation" \
"Generate multi-panel comic/manga storyboards from images or descriptions." \
"Based on this image, generate a 9-panel manga/comic telling a story through sequential scenes and camera angles." \
"manga comic-creation storyboard sequential-art narrative gemini" \
"https://nanoprompts.org/use-cases/character-creative-transformation/manga-storyboard.html"

create_prompt "image-generation/character-creative/professional-id-photo.md" \
"Professional ID Photo Generation" \
"Generate compliant ID/passport photos with customizable backgrounds and styles." \
"Generate professional ID photos for this person with [BACKGROUND COLOR] background. Clean, well-lit, centered composition, passport photo standards." \
"portrait id-photo passport-photo professional formal gemini beginner-friendly" \
"https://nanoprompts.org/use-cases/portrait-artistic-photography/id-photo-generation.html"

echo ""
echo "✅ Generated 12 image generation prompt files!"
echo ""
echo "Next: Run the text generation prompts script or create them manually."
