# Chase Family Reunion iOS App Design

## Product vision

The app is a private, year-by-year family reunion hub for the Chase family. It should feel like a living scrapbook before, during, and after each reunion: useful enough for planning the next gathering, warm enough for sharing photos and memories, and structured enough to preserve family history over generations.

The core promise:

- Every attendee can see who came, which years they attended, and how they connect to the family.
- Every reunion becomes an archived scrapbook with photos, videos, notable events, host details, and memories.
- The current host has simple tools to plan the next reunion without starting from scratch.
- The matriarch/admin retains continuity and stewardship across years.

## Visual direction

Inspired by the Chase family plate/crest conversation, the interface should use a heritage palette that feels warm, archival, and celebratory.

| Token | Color | Hex | Usage |
| --- | --- | --- | --- |
| Crimson | Deep family red | `#9E1B32` | Primary actions, selected tabs, important badges |
| Gold | Antique gold | `#D6A84F` | Highlights, year markers, host badges, dividers |
| Navy | Crest navy | `#14213D` | Headers, navigation, high-emphasis text |
| Porcelain | Warm white | `#F8F4EC` | App background, cards, scrapbook pages |
| Ink | Soft black | `#24211E` | Body copy and iconography |
| Mist | Pale blue-gray | `#E7ECF1` | Secondary backgrounds and empty media states |
| Rose | Light crimson wash | `#F3DDE2` | Alerts, RSVP status chips, subtle fills |

### Style principles

- Heritage, not old-fashioned: use modern iOS patterns with subtle scrapbook details.
- Photo-first: the family archive should feel alive through imagery.
- Clear host controls: planning tools should be visible to the right people without cluttering the attendee view.
- Accessible by default: Dynamic Type, high contrast text, video captions, and simple tap targets.

### Typography

- Navigation and titles: iOS system rounded or New York for a heritage editorial feel.
- Body: San Francisco for readability.
- Year numbers and archive labels: large serif treatment or bold rounded system font with gold accents.

## Roles and permissions

| Role | Who | Capabilities |
| --- | --- | --- |
| Matriarch/Admin | Ruth or long-term steward | Permanent access to all reunions, family tree, moderation, host transfer, archive corrections |
| Host of the Year | Current planner(s) | Edit current reunion, send invites, manage RSVP, schedule, polls, lodging, announcements, and archive handoff |
| Family Member | Adults and approved relatives | RSVP, upload media, comment/add memories, view tree, join polls, manage own profile |
| Parent/Guardian | Adult managing children | Create and manage child profiles, RSVP for minors, approve photos if needed |
| Guest | Invited temporary attendee | Limited access to current reunion details and upload/share permissions as configured |

Permissions should be scoped per reunion year so a past host keeps credit but does not keep unlimited editing powers after handoff.

## Reunion lifecycle

Each reunion moves through three app states. The state changes the home screen emphasis while keeping the app familiar.

### 1. Planning

Default state from the previous archive until the reunion begins.

Primary needs:

- Countdown to the next reunion.
- RSVP collection.
- Location, lodging, packing notes, and schedule.
- Polls and sign-up sheets.
- Invite QR/link sharing.
- Host dashboard access.

### 2. Live

Active during reunion weekend.

Primary needs:

- Today schedule.
- Announcements.
- Photo/video upload.
- Attendee list.
- Quick polls or sign-ups.
- Emergency/contact details.

Recommended behavior: during the live window, reorder the main tabs to prioritize Home, Schedule, Album, Announcements, and Family. Show an unobtrusive banner explaining "Live reunion mode is on."

### 3. Archive

After the reunion ends, the host can review the year and publish it to History.

Primary needs:

- Select cover photo.
- Confirm final attendee list.
- Curate notable moments.
- Add family memories.
- Lock most year details into a read-only scrapbook.
- Start the "+ New Reunion" wizard.

## Information architecture

Use a five-tab iOS structure with role-aware host controls.

1. **Home**
   - Current reunion hero.
   - Countdown or live status.
   - RSVP summary.
   - Next key action.
   - Recent memories/photos.
   - Host card.

2. **Schedule**
   - Day-by-day itinerary.
   - Location cards and maps.
   - Packing notes.
   - Cabin/lodging information.
   - Optional "Add to Calendar."

3. **Album**
   - Current year photos and videos.
   - Shared uploads.
   - People/year filters.
   - Featured "photo of the week."
   - Upload and caption flow.

4. **Family**
   - Member directory.
   - Family tree.
   - Profiles and child profiles.
   - Attendance history per person.

5. **History**
   - Year timeline.
   - Archived scrapbook pages.
   - Notable events.
   - Hosts, locations, attendee grids, media, and memories.

Host-only tools should appear as a button on Home called **Host Dashboard**, not as a permanent tab for everyone.

## Core screen designs

### Onboarding and join

Entry points:

- Invite QR code.
- Invite link.
- Manual family code from an admin.

Flow:

1. Welcome screen with crest-inspired plate motif and "Join the Chase Family Reunion."
2. Verify invite or family code.
3. Create profile:
   - Preferred name.
   - Pronouns optional.
   - Profile photo.
   - Contact info.
   - Family line/branch.
   - Relationship to known family member.
4. Add child profiles if applicable.
5. Notification preferences.
6. Land on current reunion Home.

Important copy:

- "Your profile helps cousins recognize each other and keeps the family tree accurate."
- "Parents can manage profiles for kids until they are ready for their own account."

### Home

Planning state layout:

- Hero card:
  - "Chase Family Reunion 2027"
  - Location and date.
  - Countdown.
  - Host badge with host photo.
- Primary action:
  - RSVP status button.
  - If host: "Open Host Dashboard."
- Planning cards:
  - Poll needing response.
  - Lodging/cabin note.
  - Potluck sign-up.
  - Latest announcement.
- Memory strip:
  - Three photos from past years.
  - Link to History.

Live state layout:

- "Today at the reunion" timeline.
- Upload photo/video button.
- Pinned announcement.
- Attendee check-in count.
- Quick contacts and venue details.

Archive state layout:

- "Thanks for coming" recap.
- Prompt to add memories/photos.
- Host-only "Publish to History" checklist.
- Matriarch/outgoing host "+ New Reunion" entry.

### RSVP

Statuses:

- Going.
- Maybe.
- Can't make it.

Fields:

- Number in household attending.
- Arrival/departure.
- Dietary needs.
- Accessibility needs.
- Lodging/cabin preference.
- Volunteer interests.
- Notes to host.

Family support:

- Adults can RSVP for child profiles.
- Household-level summary keeps the host view manageable.

Host view:

- Attendance totals.
- Dietary and accessibility exports.
- Cabin/lodging breakdown.
- People who have not responded.
- Send reminder.

### Album

Main sections:

- Featured memories.
- Recent uploads.
- People in this year.
- Videos.
- Albums by event: picnic, talent show, Sunday brunch, lake day.

Upload flow:

1. Choose photos/videos.
2. Pick reunion year and event.
3. Add caption.
4. Tag people.
5. Confirm visibility:
   - Family only.
   - Current year attendees.
   - Private to host/admin for review.

Moderation:

- Admin/host can hide media.
- Report option for sensitive images.
- Captions on videos should be encouraged.

### Family directory

Directory card:

- Profile photo/avatar.
- Preferred name.
- Family branch.
- Years attended.
- Relationship hints: "Ruth's grandson," "Bill's daughter."

Profile page:

- Bio and location.
- Contact preferences.
- Attendance history.
- Photos they are tagged in.
- Immediate family.
- "Add memory about this person" with moderation.

Privacy:

- Allow each person to hide contact details.
- Child profiles should expose limited information by default.

### Family tree

View modes:

- Tree view for lineage.
- List view for accessibility and search.
- Branch filter.

Interactions:

- Tap a person to open profile.
- Show spouse/partner links.
- Show children.
- Show attended years as small gold year chips.

Admin tools:

- Suggest correction.
- Approve correction.
- Merge duplicate profiles.
- Add historical relatives who never used the app.

### History

The History tab should behave like a year-by-year archive, not a dropdown.

Timeline list:

- Large year cards.
- Cover photo.
- Location.
- Host(s).
- Attendance count.
- Notable moment preview.

Year scrapbook page:

- Back arrow to History.
- 240px cover photo header.
- Year, location, and date range.
- Host card.
- Numbered notable moments.
- "Who came" avatar grid.
- Photo/video grid.
- Family memories.
- Documents/keepsakes, such as scans of programs or recipes.

Interaction requirement:

- Use a tap on each year card to open the full scrapbook page. Avoid hidden dropdowns.
- If a "double click" interaction is desired for desktop/web parity, on iOS express it as a single tap plus an optional long-press preview. Double tap should not be the only way to navigate because it is less discoverable on iPhone.

## Host Dashboard

Visible only to Matriarch/Admin and current Host of the Year.

Sections:

1. **Overview**
   - Reunion state.
   - Completion checklist.
   - RSVP totals.
   - Open tasks.

2. **Invites**
   - QR code.
   - Share link.
   - Pending invite list.
   - Family code.

3. **Planning**
   - Date, location, venue notes.
   - Schedule.
   - Lodging.
   - Packing list.
   - Budget notes if desired.

4. **Participation**
   - RSVP management.
   - Polls.
   - Sign-up sheets.
   - Volunteer roles.

5. **Communication**
   - Announcements.
   - Scheduled reminders.
   - Notification digest.

6. **Archive**
   - Cover photo.
   - Attendee confirmation.
   - Notable moments.
   - Publish scrapbook page.
   - Start next reunion.

## "+ New Reunion" wizard

Recommendation: build this as a guided wizard launched from the Host Dashboard/Archive state, not as a permanent tab. The wizard is an infrequent but important action, and a guided flow reduces mistakes.

Visible to:

- Matriarch/Admin.
- Outgoing host.
- Newly assigned host once selected.

Wizard steps:

### Step 1: Pick year and host

Fields:

- Reunion year.
- Host(s).
- Co-hosts.
- Host handoff note.

Defaults:

- Next calendar year after the most recent reunion.
- Outgoing host can nominate the next host, but Matriarch/Admin can override.

### Step 2: Date

Fields:

- Start date.
- End date.
- Arrival window.
- Sunday brunch/end event.

Defaults:

- Second Saturday of July as the anchor.
- Copy duration from previous reunion.

### Step 3: Location

Fields:

- City/state.
- Venue name.
- Address.
- Map link.
- Venue notes.
- Accessibility notes.

Optional:

- Save as repeat venue.

### Step 4: Theme

Fields:

- Theme name.
- Theme colors or accent.
- Description.
- Optional cover image.

Examples:

- "Back to the Lake."
- "Chase Camp Weekend."
- "Golden Roots."

### Step 5: Schedule template

Options:

- Copy last year's schedule.
- Start from standard reunion template.
- Start blank.

Standard template:

- Friday arrival/check-in.
- Saturday breakfast.
- Group photo.
- Main picnic.
- Kids activity.
- Talent show/story circle.
- Sunday brunch and goodbye.

### Step 6: Lodging and logistics

Fields:

- Cabin/room blocks.
- Camping/RV options.
- Hotel links.
- Parking notes.
- What to bring.
- Dietary collection toggle.

### Step 7: Invite and launch

Outputs:

- QR code.
- Share link.
- Draft announcement.
- RSVP due date.
- Initial poll prompts.

Final action:

- "Create Reunion" changes the next reunion to Planning state and gives the new host editing access.

Confirmation screen:

- "2027 is ready for planning."
- "Share the invite QR."
- "Open Host Dashboard."

## Polls

Polls should be a first-class planning feature because they create lightweight engagement before the event.

Poll types:

- Single choice: dinner vote.
- Multiple choice: what to bring.
- Date/time preference.
- Ranked choice: talent-show format.
- Open text: memory prompts.

Poll card fields:

- Question.
- Deadline.
- Who can vote.
- Results visibility.
- Host decision marker.

Suggested initial polls:

- "What should Saturday dinner be?"
- "Who can bring coolers, chairs, or yard games?"
- "Talent show, story circle, or both?"
- "Which old family photos should we scan this year?"

## Announcements

Announcements are host-authored, quiet, and reliable. They should be separate from the album feed.

Features:

- Pinned announcement.
- Read receipts for host.
- Push notification toggle.
- Scheduled reminders.
- Daily digest during live reunion.
- Attach image, map, or document.

Examples:

- "Group photo at 3:00 by the oak tree."
- "Bring lawn chairs for Saturday dinner."
- "Sunday brunch moved indoors."

## Sign-up sheets

Sign-ups should be lightweight and reusable.

Types:

- Potluck.
- Carpool.
- Setup/cleanup.
- Kids activity helper.
- Photo scanning table.
- Story recording booth.

Each sign-up item:

- Task/item name.
- Slots needed.
- Notes.
- Claimed by.
- Reminder time.

## Notifications and digests

Notification categories:

- Host announcement.
- RSVP reminder.
- Poll deadline.
- New media from close family.
- Tagged in photo/video.
- Daily live digest.
- Archive published.

User preferences:

- All notifications.
- Important only.
- Daily digest.
- Off except urgent host updates.

## Data model

Key entities:

```text
Family
  id
  name
  crestImage
  palette

Person
  id
  familyId
  preferredName
  legalNameOptional
  pronounsOptional
  profilePhoto
  branchId
  parentIds
  partnerIds
  childIds
  contactPreferences
  managedByPersonId
  attendanceYears

Reunion
  id
  familyId
  year
  state: planning | live | archive
  startDate
  endDate
  location
  venueNotes
  theme
  hostPersonIds
  coverMediaId
  scheduleTemplateSource

Attendance
  id
  reunionId
  personId
  status: going | maybe | cannotMakeIt
  householdId
  arrivalDate
  departureDate
  dietaryNeeds
  accessibilityNeeds
  lodgingPreference

Media
  id
  reunionId
  uploaderPersonId
  type: photo | video | document
  url
  thumbnailUrl
  caption
  taggedPersonIds
  eventTag
  visibility
  moderationStatus

Memory
  id
  reunionId
  authorPersonId
  relatedPersonIds
  title
  body
  mediaIds
  moderationStatus

Poll
  id
  reunionId
  question
  type
  options
  deadline
  visibility
  votes

Announcement
  id
  reunionId
  authorPersonId
  title
  body
  pinned
  publishAt
  attachmentIds
```

## MVP recommendation

Build the first release around the features that make the reunion successful and create the archive automatically afterward.

MVP screens:

1. Join/onboarding.
2. Home.
3. RSVP.
4. Schedule.
5. Album upload and browsing.
6. Family directory.
7. History timeline and year scrapbook page.
8. Host Dashboard.
9. "+ New Reunion" wizard.

Defer:

- Advanced family tree editing.
- Rich video editing.
- Budget collection/payments.
- Public web sharing.
- Complex genealogy import.

## Suggested iOS navigation pattern

- `TabView` for the five main sections.
- `NavigationStack` inside each tab.
- Host Dashboard presented from Home as a pushed screen.
- "+ New Reunion" wizard presented as a modal sheet with step progress.
- Year scrapbook pages pushed from History.
- Media viewer presented full-screen.

## Sample screen copy

### Welcome

"Welcome to the Chase Family Reunion"

"See who's coming, share photos, preserve memories, and keep every reunion connected to the next."

Primary button: "Join with invite"

### RSVP card

"Are you coming this year?"

"Help the host plan food, lodging, and activities for everyone."

Buttons: "Going", "Maybe", "Can't make it"

### Archive prompt

"Turn this reunion into a memory page"

"Choose the cover photo, confirm who came, and add the moments everyone will want to remember."

Primary button: "Review scrapbook"

### New reunion launch

"Start the next Chase reunion"

"Choose the next host, copy what worked from last year, and send the family an invite."

Primary button: "Create new reunion"

## Key design decisions

1. The "+ New Reunion" experience should be a wizard inside host tools, not a normal attendee tab.
2. The History year detail should be its own page, matching the Facebook-group-like mental model described in the conversation.
3. The app should automatically enter Live mode during the reunion window, with the ability for hosts to manually override it.
4. RSVP, Polls, and the New Reunion wizard are the highest-impact missing pieces to design next.
5. The family tree should support living app users and historical relatives, because the archive is bigger than current attendees.

## Open product questions

- Should the Chase family app support only one family group, or should it eventually support many families?
- Should guests see the full family tree or only the current reunion details?
- Who can download full-resolution media?
- Should children's photos require guardian approval before appearing in shared albums?
- Should archived reunion pages be editable by hosts after publishing, or only by admins?
- Is there a preferred default reunion date beyond "second Saturday of July"?

