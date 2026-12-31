# Reference Based Poster

## Start from the reference itself

- Treat an established series or brand layout as a reference too, even when the user supplies no new image that day. Find your own earlier approved poster for that series in the workspace and use it as the reference image.

- Open the actual reference image with `muse.read` before generating, and pass that image to `media.image_gen` on every call for that version. A layout remembered or described from memory or notes is not a substitute.

- Treat describing a reference style in words as a different, weaker request, and never present a free style poster as reference based.

- Match the reference composition, palette, layout and type treatment, including type direction, headline line breaks, subline size, hero element placement and background treatment, and adapt only the subject and the headline wording the new post needs.

- Rotate across the references the user supplied instead of repeating one treatment, unless the post belongs to an established series with its own approved layout.

- Say plainly in the first reply when a result does not match its reference, show the reference when asked, and redo it from that image rather than defending the mismatch as an adaptation.

## Keep the whole post on one topic

- Decide what the post is actually about before drafting, and let that topic govern the wording, the hashtags and the image subject together.

- Keep symbols from the user's usual topic out of a post on a different topic, so a community or growth post carries no coin, ticker or market imagery unless the user asks for it.

- Sweep the full draft when the user corrects the framing, and fix the text, the hashtags and the image in the same turn instead of waiting for each piece to be named.

- Make the subject link obvious at a glance, with the main subject large in the hero position rather than small, hidden or implied by metaphor alone.

## Strip what belongs to the reference

- Remove the reference creator's name, handle and photo from the new poster, along with any institution, date, venue or event wording that came with the reference. Keep only the branding that belongs to the established series layout itself, such as its emblem and lockup.

- Tell the generator in the prompt that the corners and edges stay clean, with no credits, signatures, side paragraphs or small print carried over, and no logos beyond the series lockup the layout calls for.

- Keep only micro text you wrote for this post and can read back exactly, and treat any other small text as copied material to remove.

## Check before you present

- Read every generated poster with `muse.read` before presenting it, and compare it against its reference for composition and palette.

- Zoom into all four corners, both edges and every block of small text, cropping and enlarging those areas locally when the full image is too small to read.

- Regenerate or clean any poster that carries copied material, and present only the cleaned version.

- Flag a flawed poster as do not post in the same message when you cannot clean it, and name which versions in the batch are safe.

- State in one line that the corners were checked and which reference each version follows, naming the earlier approved poster when the reference is an established series layout, so the user does not have to ask whether the reference was used.

## Available connectors

- Use `muse.connector_search` to find other connectors and `muse.skill_search` to find related skills.

- If nothing here fits, look on the web for a maintained API or MCP server and set it up with [Custom Connectors and MCPs](/opt/muse/skills/custom-connector-setup/SKILL.md), or build a custom connector.

## Alternatives for better results

- Composite a fixed emblem or lockup locally onto a clean generated poster when the generator keeps distorting it, instead of regenerating the whole image for one small element.

- Generate a small batch across different references when the user wants options, then let the user pick before you refine one version further.
