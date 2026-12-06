# Guess Me If You Can — party photo guessing game

A just-for-fun party game for one phone mirrored to the TV. Before the party, guests send secret photos from their own phones through a link or QR code, with no app and no account. At the party, the host taps through each photo on the big screen while everyone shouts guesses.

## Host setup: 3 steps

1. **How it works**: a short explanation of the game.
2. **Rounds**: tap round cards to add them. A gold ✓ marks the rounds in the game, and you can pick as many as you like. **＋ Create your own round** makes a custom round: type a title (e.g. "Guess the Shoes"), pick an icon, and choose how photos appear on the TV: **Normal**, **Blurry** or **Zoom in**. Guests' instructions are written for you.

Christmas look with falling snow by default. The ⚙️ Settings button turns sound and snow on or off and switches the colour theme (Christmas, Midnight, Blush, Ocean); it is saved on the host phone.

Every host screen fits a phone held upright or sideways, and keeps clear of the notch and Dynamic Island. The invite screen fits on one page with no scrolling.

3. **Invite & play**: QR code, party code, iMessage and copy-link buttons, and a live list of who has sent photos for each round. Then **Start the game**.

## The built-in rounds

| Round | Guests send | On the TV |
|---|---|---|
| ⏳ **Guess the Throwback** | An old photo of themselves: baby, kid or teen | "Who's this?" |
| 🎃 **Guess the Costume** | A past Halloween costume | "Who's in the costume?" |
| 🎉 **Guess the Occasion** | A photo from an event, plus the secret answer | Starts blurry: "What's the occasion?" |
| 🔍 **Guess the Close-Up** | A photo of themselves, zoomed in on one detail (eyes, hands, smile, a tattoo) by pinching on their phone | Starts on the close-up: "Who's this up close?" Reveal! zooms out to the whole photo |
| 🎒 **Guess Whose Item** | Something they have with them right now | "Whose is this?" |

Every photo can have an optional **hint**, such as "I was 7, at Disneyland".

There are no points and no timer. The host taps:
- **🔍 Clearer**: blurry rounds only. Photos start a little blurred; one tap makes them sharp
- **💡 Show hint**: the hint appears beside the photo
- **Reveal!**: a small card beside the photo shows the guest's selfie and "It's Sarah!", or for rounds with a secret answer, the answer and whose photo it is
- **Next ▸** and **◂ Back**

## Files

| File | What it is |
|---|---|
| `index.html` | The whole app: host setup, guest upload page, TV game |
| `logo.jpg`, `icon-180.png`, `favicon.png` | The logo, made with Higgsfield |
| `config.js` | Your Supabase address and publishable key (already filled in) |
| `setup.sql` | Creates the photo table, party rounds and storage in Supabase (already run) |

## Backend: done

Supabase project **whos-that-baby** in the organization **Party Games** (Free plan) is set up and tested. The rounds for each party are saved there too, so the invite link is just `?room=CODE`. If you change the rounds after inviting, guests see the new rounds when they open the same link. To start over in a new project, run `setup.sql` in its SQL Editor and update `config.js`.

## Playing

**Before the party (host):** open the game link on your phone, follow the 3 steps, and share the invite. Names appear live under each round as photos arrive. Photos stay hidden. The host can add their own photo under **📷 Host: add your own photo too**. Stop AirPlay or screen mirroring first.

**Guests:** open the link, type a name, take a selfie, and send one photo per round. The selfie pops up beside the photo at the reveal: "It's Mike!". A guest can change a photo any time before the party.

**At the party:** mirror the phone to the TV (AirPlay, Chromecast or Screen Mirroring), turn it sideways, switch on Do Not Disturb, and tap **Start the game**. On a laptop, the arrow keys and space bar work too.

**After:** the last screen shows a gallery of everyone's photos. Tap **Delete this party's photos** to remove all of that party's photos, names and rounds from Supabase.

## Privacy

- Photos are stored in your Supabase project.
- A photo's web address contains a long random id and is never listed. Without the party code, nobody can browse or see the photos.
- Anyone with the party code can see the names and rounds and could remove photos, so only share it with your guests.
- Delete each party's photos afterwards.
