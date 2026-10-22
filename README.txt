AXIS / KAEL’ITH — PORTFOLIO (REBUILT EDITION)
=============================================

OPEN THE WEBSITE
- Extract the entire ZIP.
- Open index.html in a current Chrome, Firefox, Edge, or Safari browser.
- All required images, CSS, JavaScript, and local showcase videos are included in assets/.
- To put it online, publish the folder with index.html at the web root.

HOW REFERENCE MATCHING WORKS
- The approved 1536×1024 mockup is stored as assets/reference-desktop.png.
- On desktop in DARK mode at exactly 1536×1024, that image is displayed pixel-for-pixel at its original dimensions. Actual clickable accessible HTML controls overlay the links, navigation, and role modal. An independent PFP ring animation overlays the decoration.
- At different desktop widths the reference is scaled proportionately. A responsive native HTML/CSS version automatically takes over on tablets and phones (under 1101px) and in the optional light theme.
- About, skills, roles, video showcase and contact sections below the mockup use editable HTML.
- Pixel matching is therefore of the STATIC visual at the exact source resolution, NOT a claim that every rendered card and letter was recreated as editable DOM or that other viewport sizes match a non-existent mobile reference.

PROFILE ANIMATION
- Continuous animated halo, light dots and ring are CSS-based in the browser; the artwork itself is unchanged.
- The original Discord decoration source was not supplied, so the animated element is a custom reconstruction rather than its exact animation frames.
- Reduced-motion preference removes motion without affecting the reference image.

LUAU / ROBLOX STUDIO
- The included Axis_Portfolio_Native_Luau.client.lua is a separate ROBLOX ScreenGui version. It cannot be used as the HTML website.
- Put it as LocalScript into StarterPlayer > StarterPlayerScripts.
- Upload the five local art assets to Roblox and replace ASSETS numbers at the top. Roblox does not render local PNGs directly, and this file is not visually pixel-identical in Studio without imported assets and further Studio-side QA.

LINKS AND DATA
- Nations Roleplay, DYN-MIC, Medieval Strategy and SCP: Roleplay links retained.
- 17 former administration roles and four faction leadership records are included.
- There is no invented personal Discord address or email; contact section has a placeholder.

QUALITY ASSURANCE
- See QA_REPORT.txt for measured browser output and test constraints.

CONTINUED EDITION NOTES (22 OCTOBER 2026)
- More readable mobile layout and additional browser navigation checks.
- `Axis_Portfolio_Reference_Overlay.client.lua` offers a screenshot-backed Roblox UI.
  The design reference must first be uploaded to Roblox and REFERENCE_IMAGE_ID set.
  PROFILE_IMAGE_ID is used by the native mobile fallback in that script.
- Keep the two Luau scripts separate. They both create a ScreenGui; use ONE of them.
- See `QA_LATEST.txt` and `QA_BROWSER_VALIDATION.json` for honest verification limits.
