import Foundation

enum MockData {
    static let ruth = Person(
        id: "ruth",
        preferredName: "Ruth Chase",
        branch: "Matriarch",
        relationshipHint: "Family steward",
        attendanceYears: [2018, 2019, 2021, 2022, 2023, 2024, 2025, 2026],
        avatarTone: .crimson,
        isChild: false
    )

    static let bill = Person(
        id: "bill",
        preferredName: "Bill Chase",
        branch: "Ruth's line",
        relationshipHint: "Ruth's son",
        attendanceYears: [2019, 2022, 2024, 2025, 2026],
        avatarTone: .navy,
        isChild: false
    )

    static let linda = Person(
        id: "linda",
        preferredName: "Linda Moore",
        branch: "Moore branch",
        relationshipHint: "Ruth's daughter",
        attendanceYears: [2018, 2019, 2021, 2022, 2023, 2026],
        avatarTone: .gold,
        isChild: false
    )

    static let maya = Person(
        id: "maya",
        preferredName: "Maya Chase",
        branch: "Bill's line",
        relationshipHint: "Bill's daughter",
        attendanceYears: [2023, 2024, 2025, 2026],
        avatarTone: .rose,
        isChild: false
    )

    static let theo = Person(
        id: "theo",
        preferredName: "Theo Chase",
        branch: "Bill's line",
        relationshipHint: "Bill's grandson",
        attendanceYears: [2024, 2025, 2026],
        avatarTone: .mist,
        isChild: true
    )

    static let gloria = Person(
        id: "gloria",
        preferredName: "Gloria Chase",
        branch: "Elder stories",
        relationshipHint: "Great-aunt",
        attendanceYears: [2018, 2019, 2021, 2022],
        avatarTone: .crimson,
        isChild: false
    )

    static let nora = Person(
        id: "nora",
        preferredName: "Nora Bennett",
        branch: "Moore branch",
        relationshipHint: "Linda's granddaughter",
        attendanceYears: [2022, 2023, 2025, 2026],
        avatarTone: .rose,
        isChild: true,
        homeBase: "Columbus, OH",
        demoBio: "Usually first in line for lake games and craft table duty."
    )

    static let james = Person(
        id: "james",
        preferredName: "James Moore",
        branch: "Moore branch",
        relationshipHint: "Linda's son",
        attendanceYears: [2018, 2021, 2022, 2023, 2026],
        avatarTone: .navy,
        isChild: false,
        homeBase: "Detroit, MI",
        demoBio: "Keeps the family playlist and helps coordinate airport carpools."
    )

    static let camille = Person(
        id: "camille",
        preferredName: "Camille Rivera",
        branch: "Bill's line",
        relationshipHint: "Maya's cousin",
        attendanceYears: [2019, 2024, 2025, 2026],
        avatarTone: .gold,
        isChild: false,
        homeBase: "Atlanta, GA",
        demoBio: "Loves collecting recipes and recording oral histories."
    )

    static let eli = Person(
        id: "eli",
        preferredName: "Eli Chase",
        branch: "Bill's line",
        relationshipHint: "Theo's cousin",
        attendanceYears: [2024, 2025, 2026],
        avatarTone: .mist,
        isChild: true,
        homeBase: "Grand Rapids, MI",
        demoBio: "Known for fishing, s'mores, and never missing the talent show."
    )

    static let people = [ruth, bill, linda, maya, theo, gloria, nora, james, camille, eli]

    static let media = [
        MediaItem(
            id: "lake-photo",
            title: "Lake day cousins",
            caption: "The cousins recreated the 1998 dock photo.",
            type: "Photo",
            eventTag: "Lake day",
            uploadedBy: "Maya",
            tone: .navy,
            tags: ["Cousins", "Lakeview", "Then and now"],
            reactions: 24
        ),
        MediaItem(
            id: "talent-video",
            title: "Talent show finale",
            caption: "Three generations sang the old camp song together.",
            type: "Video",
            eventTag: "Talent show",
            uploadedBy: "Linda",
            tone: .crimson,
            tags: ["Video", "Music", "Saturday night"],
            reactions: 31
        ),
        MediaItem(
            id: "brunch-photo",
            title: "Sunday brunch",
            caption: "Pancakes, family stories, and goodbye hugs.",
            type: "Photo",
            eventTag: "Sunday brunch",
            uploadedBy: "Bill",
            tone: .gold,
            tags: ["Food", "Sunday", "Goodbyes"],
            reactions: 18
        ),
        MediaItem(
            id: "plate-scan",
            title: "Chase family plate",
            caption: "The crest colors that inspired the app palette.",
            type: "Keepsake",
            eventTag: "History table",
            uploadedBy: "Ruth",
            tone: .rose,
            tags: ["Keepsake", "Crest", "Archive"],
            reactions: 42
        ),
        MediaItem(
            id: "recipe-cards",
            title: "Recipe card table",
            caption: "Camille photographed recipe cards before they went into the scrapbook.",
            type: "Photo",
            eventTag: "History table",
            uploadedBy: "Camille",
            tone: .gold,
            tags: ["Recipes", "Archive", "Food"],
            reactions: 16
        ),
        MediaItem(
            id: "kids-canoe",
            title: "First canoe crew",
            caption: "The kids made it halfway across the cove before asking for snacks.",
            type: "Photo",
            eventTag: "Lake day",
            uploadedBy: "James",
            tone: .mist,
            tags: ["Kids", "Lake", "Saturday"],
            reactions: 21
        )
    ]

    static let schedule = [
        ScheduleItem(
            id: "arrival",
            day: "Friday",
            time: "4:00 PM",
            title: "Arrival and cabin check-in",
            location: "Lakeview Lodge",
            note: "Host table has keys, name tags, and the printed weekend map.",
            detail: "Maya and Bill will be at the pavilion entrance with welcome packets, cabin keys, and printed QR cards for anyone who has not joined the app yet.",
            packingNote: "Have your household name, lodging request, and emergency contact ready."
        ),
        ScheduleItem(
            id: "photo",
            day: "Saturday",
            time: "10:30 AM",
            title: "Group photo",
            location: "Oak tree by the dock",
            note: "Wear reunion shirts if you have one.",
            detail: "The host team will take one formal portrait, one goofy photo, and one branch-by-branch set for the scrapbook archive.",
            packingNote: "Wear reunion shirts, bring sunglasses, and arrive five minutes early."
        ),
        ScheduleItem(
            id: "picnic",
            day: "Saturday",
            time: "12:00 PM",
            title: "Main picnic and potluck",
            location: "Pavilion",
            note: "Check the sign-up sheet for open sides and drinks.",
            detail: "The app sign-up list will stay open through Friday night so late arrivals can still claim drinks, desserts, or setup shifts.",
            packingNote: "Bring serving spoons, labels for allergens, and a cooler if needed."
        ),
        ScheduleItem(
            id: "stories",
            day: "Saturday",
            time: "7:30 PM",
            title: "Story circle and talent show",
            location: "Fire ring",
            note: "Bring one favorite family story or old photo.",
            detail: "Ruth will open with the plate story, then families can share a memory, song, skit, or scanned photo from the archive table.",
            packingNote: "Bring a printed photo, instrument, flashlight, or a short story to share."
        ),
        ScheduleItem(
            id: "brunch",
            day: "Sunday",
            time: "9:30 AM",
            title: "Sunday brunch and goodbye",
            location: "Dining hall",
            note: "Archive helpers will collect final photos before checkout.",
            detail: "The archive team will confirm attendees, collect final memories, and choose a first draft cover photo for the year page.",
            packingNote: "Upload favorite photos before checkout and return cabin keys to the host table."
        )
    ]

    static let polls = [
        Poll(
            id: "dinner",
            question: "What should Saturday dinner be?",
            deadline: "Closes June 18",
            options: ["BBQ picnic", "Taco bar", "Fish fry"],
            leadingOption: "BBQ picnic",
            results: ["BBQ picnic": 18, "Taco bar": 11, "Fish fry": 7]
        ),
        Poll(
            id: "talent",
            question: "Talent show, story circle, or both?",
            deadline: "Closes June 25",
            options: ["Talent show", "Story circle", "Both"],
            leadingOption: "Both",
            results: ["Talent show": 6, "Story circle": 9, "Both": 21]
        )
    ]

    static let announcements = [
        Announcement(
            id: "chairs",
            title: "Bring lawn chairs",
            body: "The pavilion has tables, but extra lawn chairs will help for story circle.",
            isPinned: true,
            postedBy: "Maya Chase",
            postedDate: "May 12",
            audience: "All attendees"
        ),
        Announcement(
            id: "scan",
            title: "Photo scanning table",
            body: "Ruth is bringing the old albums. Add your name to help scan and tag photos.",
            isPinned: false,
            postedBy: "Ruth Chase",
            postedDate: "May 8",
            audience: "Archive helpers"
        ),
        Announcement(
            id: "shirts",
            title: "Reunion shirts close Friday",
            body: "Last call for shirt sizes. The final order goes in Friday afternoon.",
            isPinned: false,
            postedBy: "Bill Chase",
            postedDate: "May 4",
            audience: "All households"
        )
    ]

    static let signUps = [
        SignUp(id: "potluck", title: "Potluck sides", claimed: 8, needed: 12, note: "Four more sides or salads needed.", participants: ["Linda", "Camille", "James"]),
        SignUp(id: "carpool", title: "Airport carpools", claimed: 3, needed: 5, note: "Two more drivers for Friday afternoon.", participants: ["Bill", "Maya"]),
        SignUp(id: "kids", title: "Kids activity helpers", claimed: 2, needed: 4, note: "Saturday craft table and lake games.", participants: ["Nora", "Eli"]),
        SignUp(id: "archive", title: "Archive scanning table", claimed: 4, needed: 6, note: "Help scan photos and tag names after lunch.", participants: ["Ruth", "Gloria", "Camille"])
    ]

    static let currentReunion = Reunion(
        id: "2027",
        year: 2027,
        state: .planning,
        title: "Chase Family Reunion 2027",
        dateRange: "July 9-11, 2027",
        location: "Lakeview Lodge, Michigan",
        venueNotes: "Cabins, pavilion, lake access, and indoor backup space.",
        theme: "Back to the Lake",
        hosts: [maya, bill],
        attendees: people,
        coverLabel: "Lakeview Lodge",
        notableMoments: [
            "First reunion planned directly from the app.",
            "Photo scanning table for old family albums.",
            "Story circle focused on Ruth's childhood summers."
        ],
        memories: [
            Memory(id: "memory-1", title: "The dock photo", body: "Maya wants everyone to recreate the old cousins photo at the dock.", author: "Linda", year: 2027),
            Memory(id: "memory-2", title: "Recipe table", body: "Bill is collecting handwritten recipe cards for the archive.", author: "Bill", year: 2027),
            Memory(id: "memory-3", title: "Canoe crew", body: "James promised to teach the younger cousins how to steer before Saturday lake time.", author: "Camille", year: 2027)
        ],
        media: media,
        schedule: schedule,
        polls: polls,
        announcements: announcements,
        signUps: signUps
    )

    static let history = [
        Reunion(
            id: "2026",
            year: 2026,
            state: .archive,
            title: "Chase Family Reunion 2026",
            dateRange: "July 10-12, 2026",
            location: "Cedar Grove Park, Ohio",
            venueNotes: "Pavilion weekend with a rainy-day indoor talent show.",
            theme: "Golden Roots",
            hosts: [linda],
            attendees: [ruth, bill, linda, maya, theo],
            coverLabel: "Cedar Grove Pavilion",
            notableMoments: [
                "Ruth told the story of the family plate.",
                "The kids won the three-legged race.",
                "Linda hosted the first photo scanning table."
            ],
            memories: [
                Memory(id: "cedar-memory", title: "Rainy talent show", body: "The rain moved everyone inside, but it became the loudest singalong yet.", author: "Maya", year: 2026),
                Memory(id: "cedar-plate", title: "The plate story", body: "Ruth explained why the family crest colors matter and asked everyone to keep sharing old keepsakes.", author: "Gloria", year: 2026)
            ],
            media: media,
            schedule: schedule,
            polls: [],
            announcements: [],
            signUps: []
        ),
        Reunion(
            id: "2025",
            year: 2025,
            state: .archive,
            title: "Chase Family Reunion 2025",
            dateRange: "July 11-13, 2025",
            location: "Pine Ridge Camp, Kentucky",
            venueNotes: "Camp cabins, softball field, and evening fires.",
            theme: "Camp Chase",
            hosts: [bill],
            attendees: [ruth, bill, maya, theo, gloria],
            coverLabel: "Pine Ridge Camp",
            notableMoments: [
                "Bill revived the softball game.",
                "Gloria shared the oldest printed reunion program.",
                "Theo caught his first fish."
            ],
            memories: [
                Memory(id: "pine-memory", title: "Softball comeback", body: "Nobody expected Ruth to keep score that fiercely.", author: "Bill", year: 2025),
                Memory(id: "pine-fish", title: "Theo's first fish", body: "The whole dock cheered when Theo reeled it in.", author: "Maya", year: 2025)
            ],
            media: Array(media.prefix(3)),
            schedule: schedule,
            polls: [],
            announcements: [],
            signUps: []
        ),
        Reunion(
            id: "2024",
            year: 2024,
            state: .archive,
            title: "Chase Family Reunion 2024",
            dateRange: "July 12-14, 2024",
            location: "Maple Shore Retreat, Wisconsin",
            venueNotes: "A lakeside retreat with cabins, canoe rentals, and a covered dining hall.",
            theme: "Shoreline Stories",
            hosts: [maya, james],
            attendees: [ruth, bill, linda, maya, theo, james, camille, eli],
            coverLabel: "Maple Shore",
            notableMoments: [
                "First full cousin canoe race.",
                "Camille started the recipe card archive.",
                "James built the shared reunion playlist."
            ],
            memories: [
                Memory(id: "maple-memory", title: "Recipe cards", body: "Everyone left with a scanned copy of Grandma Ruth's peach cobbler recipe.", author: "Camille", year: 2024)
            ],
            media: Array(media.suffix(4)),
            schedule: schedule,
            polls: [],
            announcements: [],
            signUps: []
        )
    ]
}
