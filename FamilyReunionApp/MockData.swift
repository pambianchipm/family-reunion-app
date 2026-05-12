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

    static let people = [ruth, bill, linda, maya, theo, gloria]

    static let media = [
        MediaItem(
            id: "lake-photo",
            title: "Lake day cousins",
            caption: "The cousins recreated the 1998 dock photo.",
            type: "Photo",
            eventTag: "Lake day",
            uploadedBy: "Maya",
            tone: .navy
        ),
        MediaItem(
            id: "talent-video",
            title: "Talent show finale",
            caption: "Three generations sang the old camp song together.",
            type: "Video",
            eventTag: "Talent show",
            uploadedBy: "Linda",
            tone: .crimson
        ),
        MediaItem(
            id: "brunch-photo",
            title: "Sunday brunch",
            caption: "Pancakes, family stories, and goodbye hugs.",
            type: "Photo",
            eventTag: "Sunday brunch",
            uploadedBy: "Bill",
            tone: .gold
        ),
        MediaItem(
            id: "plate-scan",
            title: "Chase family plate",
            caption: "The crest colors that inspired the app palette.",
            type: "Keepsake",
            eventTag: "History table",
            uploadedBy: "Ruth",
            tone: .rose
        )
    ]

    static let schedule = [
        ScheduleItem(
            id: "arrival",
            day: "Friday",
            time: "4:00 PM",
            title: "Arrival and cabin check-in",
            location: "Lakeview Lodge",
            note: "Host table has keys, name tags, and the printed weekend map."
        ),
        ScheduleItem(
            id: "photo",
            day: "Saturday",
            time: "10:30 AM",
            title: "Group photo",
            location: "Oak tree by the dock",
            note: "Wear reunion shirts if you have one."
        ),
        ScheduleItem(
            id: "picnic",
            day: "Saturday",
            time: "12:00 PM",
            title: "Main picnic and potluck",
            location: "Pavilion",
            note: "Check the sign-up sheet for open sides and drinks."
        ),
        ScheduleItem(
            id: "stories",
            day: "Saturday",
            time: "7:30 PM",
            title: "Story circle and talent show",
            location: "Fire ring",
            note: "Bring one favorite family story or old photo."
        ),
        ScheduleItem(
            id: "brunch",
            day: "Sunday",
            time: "9:30 AM",
            title: "Sunday brunch and goodbye",
            location: "Dining hall",
            note: "Archive helpers will collect final photos before checkout."
        )
    ]

    static let polls = [
        Poll(
            id: "dinner",
            question: "What should Saturday dinner be?",
            deadline: "Closes June 18",
            options: ["BBQ picnic", "Taco bar", "Fish fry"],
            leadingOption: "BBQ picnic"
        ),
        Poll(
            id: "talent",
            question: "Talent show, story circle, or both?",
            deadline: "Closes June 25",
            options: ["Talent show", "Story circle", "Both"],
            leadingOption: "Both"
        )
    ]

    static let announcements = [
        Announcement(
            id: "chairs",
            title: "Bring lawn chairs",
            body: "The pavilion has tables, but extra lawn chairs will help for story circle.",
            isPinned: true
        ),
        Announcement(
            id: "scan",
            title: "Photo scanning table",
            body: "Ruth is bringing the old albums. Add your name to help scan and tag photos.",
            isPinned: false
        )
    ]

    static let signUps = [
        SignUp(id: "potluck", title: "Potluck sides", claimed: 8, needed: 12, note: "Four more sides or salads needed."),
        SignUp(id: "carpool", title: "Airport carpools", claimed: 3, needed: 5, note: "Two more drivers for Friday afternoon."),
        SignUp(id: "kids", title: "Kids activity helpers", claimed: 2, needed: 4, note: "Saturday craft table and lake games.")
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
            Memory(id: "memory-1", title: "The dock photo", body: "Maya wants everyone to recreate the old cousins photo at the dock.", author: "Linda"),
            Memory(id: "memory-2", title: "Recipe table", body: "Bill is collecting handwritten recipe cards for the archive.", author: "Bill")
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
                Memory(id: "cedar-memory", title: "Rainy talent show", body: "The rain moved everyone inside, but it became the loudest singalong yet.", author: "Maya")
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
                Memory(id: "pine-memory", title: "Softball comeback", body: "Nobody expected Ruth to keep score that fiercely.", author: "Bill")
            ],
            media: Array(media.prefix(3)),
            schedule: schedule,
            polls: [],
            announcements: [],
            signUps: []
        )
    ]
}
