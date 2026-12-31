
// ===== 6. THE WEEK. Paste this under the last line of signs.swift. =====
// 10,000 people open one lesson a day, for seven days. Day 1 is Tuesday, day 7 is Monday.
// The week starts when your plan begins to work. The lessons of this morning are not in it.

enum Server { case mine, tuesday, monday }

// Leave out the settings that you do not need, and keep the others in this order.
struct Plan {
    var server = Server.mine         // .mine is your section 1. .tuesday is the server of this morning,
                                     // before your mend. .monday sends the answer of last Monday again
    var stopVersion8 = false         // true: nobody else gets version 8. Who has it keeps it
    var everybodyMustUpdate = false  // true: version 7 shows only the words "Please update"
    var sendVersion9On = 0           // the day on which you send version 9 to the store. 0 is never
    var removeFilmOn = 0             // the day from which your server leaves out "film". 0 is never
}

func myPlans() {
    play("Do nothing at all", Plan(server: .tuesday))
    // play("Two settings", Plan(stopVersion8: true, sendVersion9On: 3))
}

// ----- The rest plays the week. You may read it. Do not change it. -----

let days = ["Tue", "Wed", "Thu", "Fri", "Sat", "Sun", "Mon"]
let haveNewVersion = [300, 600, 1200, 2000, 3500, 5800, 8000]  // people, 1 to 7 days after a version comes out
let canUpdate = 9600                                           // the other 400 phones are too old
let daysInTheStore = 2

// How many people have version 7, 8 and 9 on this day.
func people(_ plan: Plan, _ day: Int) -> [Int: Int] {
    let day9 = plan.sendVersion9On == 0 ? 99 : plan.sendVersion9On + daysInTheStore
    let nine = day >= day9 ? haveNewVersion[day - day9] : 0
    var new = plan.stopVersion8 ? 300 : haveNewVersion[min(day, day9 - 1) - 1]  // when 9 comes out, 8 stops spreading
    if plan.everybodyMustUpdate { new = canUpdate }
    new = max(new, nine)
    return [7: 10000 - new, 8: new - nine, 9: nine]
}

struct TuesdayAnswer: Encodable { var id: String; var title: String; var minutes: Int?; var films: Films }

func sent(_ plan: Plan, _ day: Int, _ request: Int) -> Data {
    var lesson = Lesson(id: "L\(11 + day)", title: "Lesson \(11 + day)", minutes: 4,
                        films: Films(normal: "film_\(11 + day).mp4", slow: "film_\(11 + day)_slow.mp4"))
    if request == 2 && day == 5 { lesson.minutes = nil }
    let server = request == 1 && day == 6 ? .monday : plan.server
    var data = serverSends(lesson)
    if server == .monday { data = mondaySent(lesson) }
    if server == .tuesday { data = json(TuesdayAnswer(id: lesson.id, title: lesson.title, minutes: lesson.minutes, films: lesson.films)) }
    var fields = try! JSONSerialization.jsonObject(with: data) as! [String: Any]
    if server == .mine && plan.removeFilmOn > 0 && day >= plan.removeFilmOn { fields["film"] = nil }
    if request == 3 && day >= 4 { fields["teacher"] = "Luis" }
    return try! JSONSerialization.data(withJSONObject: fields)
}

func play(_ name: String, _ plan: Plan, request: Int = 0) {
    let screens = [7: screen7, 8: screen8, 9: screen9]
    var empty: [Int] = [], slow = 0, look = ""
    for day in 1...7 {
        let data = sent(plan, day, request)
        empty.append(0); slow = 0
        for (version, count) in people(plan, day) {
            let screen = version == 7 && plan.everybodyMustUpdate ? "(empty)" : screens[version]!(data)
            if !screen.contains(".mp4") {   // no name of a film on the screen
                empty[day - 1] += count
                if version == 9 && count > 0 && screen != "(empty)" { look = screen }
            }
            if screen.contains("_slow") { slow += count }
        }
    }
    print("PLAN: " + name + (request > 0 ? ", request \(request)" : ""))
    print("  lessons that stayed empty: \(empty.reduce(0, +)) of 70000")
    print("  day by day: " + zip(days, empty).map { "\($0) \($1)" }.joined(separator: ", "))
    print("  people who had to do something: \(plan.everybodyMustUpdate ? canUpdate - 300 : 0)")
    print("  people who have slow films on the last day: \(slow)")
    if look != "" { print("  look: this screen of version 9 counts as empty, because no film name with .mp4 is in it: \(look)") }
}

print("------")
myPlans()
