# Who's This? — party photo guessing game

A just-for-fun party game for one phone mirrored to the TV. Before the party, guests send secret photos from their own phones through a link or QR code, with no app and no account. At the party, the host taps through each photo on the big screen while everyone shouts guesses.

## The rounds

The host picks one or more:

| Round | Guests send | On the TV |
|---|---|---|
| ⏳ **Throwback** | An old photo of themselves: baby, kid or teen | "Who's this?" |
| 🎃 **Costume** | A past Halloween costume | "Who's in the costume?" |
| 🎉 **Occasion** | A photo from an event, plus the secret answer | Starts blurry: "What's the occasion?" |
| 🎒 **Whose Item?** | Something they have with them right now | "Whose is this?" |

Every photo can have an optional **hint**, such as "I was 7, at Disneyland".

There are no points and no timer. The host taps:
- **Clearer**: Occasion only, makes the photo less blurry, up to 3 times
- **💡 Show hint**
- **Reveal!**: shows "It's Sarah!", or for Occasion, the answer and whose photo it is
- **Next ▸** and **◂ Back**

## Files

| File | What it is |
|---|---|
| `index.html` | The whole app: host lobby, guest upload page, TV game |
| `config.js` | Your Supabase address and publishable key (already filled in) |
| `setup.sql` | Creates the photo table and storage in Supabase (already run) |

## Backend: done

Supabase project **whos-that-baby** in the organization **Party Games** (Free plan) is set up and tested. To start over in a new project, run `setup.sql` in its SQL Editor and update `config.js`.

## Playing

**Before the party (host):**
1. Open the game link on your phone.
2. Pick the rounds.
3. Share the invite by QR code, WhatsApp or copied link. If you change the rounds later, send the updated link.
4. Names appear live under each round as photos arrive. Photos stay hidden.

**Guests:** open the link, type a name, and send one photo per round. A guest can change a photo any time before the party.

**At the party:** mirror the phone to the TV (AirPlay, Chromecast or Screen Mirroring), turn it sideways, switch on Do Not Disturb, and tap **Start the game**. On a laptop, the arrow keys and space bar work too.

**After:** the last screen shows a gallery of everyone's photos. Tap **Delete this party's photos** to remove all of that party's photos and names from Supabase.

## Privacy

- Photos are stored in your Supabase project.
- A photo's web address contains a long random id and is never listed. Without the party code, nobody can browse or see the photos.
- Anyone with the party code can see the names and could remove photos, so only share it with your guests.
- Delete each party's photos afterwards.
