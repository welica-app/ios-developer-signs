// THE MORNING THE HANDS STOPPED   One file of plain Swift, in five sections.
import Foundation

// ===== 1. THE SERVER. It sends each lesson to the phones. You may change this section. =====

struct Films: Codable {
    var normal: String   // the name of the film
    var slow: String     // the name of the same film, played slowly
}

// A lesson, as Luis writes it down.
struct Lesson {
    var id: String
    var title: String
    var minutes: Int?
    var films: Films
}

// What the server sends for one lesson.
struct Answer: Encodable {
    var id: String
    var title: String
    var minutes: Int?
    var films: Films
}

func answer(for lesson: Lesson) -> Answer {
    return Answer(
        id: lesson.id,
        title: lesson.title,
        minutes: lesson.minutes,
        films: lesson.films
    )
}

// ===== 2. THE APPS. Each version reads an answer and gives back what stands on the screen. =====

// VERSION 7 came out in the spring. It is on people's phones, so nobody can change it.
struct Lesson7: Decodable {
    let id: String
    let title: String
    let film: String
    let minutes: Int
}

func screen7(_ data: Data) -> String {
    do {
        let lesson = try JSONDecoder().decode(Lesson7.self, from: data)
        return "\(lesson.title), \(lesson.minutes) minutes, plays \(lesson.film)"
    } catch {
        return "(empty)"
    }
}

// VERSION 8 came out on Tuesday at nine. It is on people's phones, so nobody can change it.
struct Lesson8: Decodable {
    let id: String
    let title: String
    let films: Films
    let minutes: Int
}

func screen8(_ data: Data) -> String {
    do {
        let lesson = try JSONDecoder().decode(Lesson8.self, from: data)
        return "\(lesson.title), \(lesson.minutes) minutes, plays \(lesson.films.normal) or \(lesson.films.slow)"
    } catch {
        return "(empty)"
    }
}

// VERSION 9 is not on any phone yet. You may change it. Today it is a copy of version 8.
struct Lesson9: Decodable {
    let id: String
    let title: String
    let films: Films
    let minutes: Int
}

func screen9(_ data: Data) -> String {
    do {
        let lesson = try JSONDecoder().decode(Lesson9.self, from: data)
        return "\(lesson.title), \(lesson.minutes) minutes, plays \(lesson.films.normal) or \(lesson.films.slow)"
    } catch {
        return "(empty)"
    }
}
// The end of version 9.

// ===== 3. YOUR PLACE TO LOOK. Change it as often as you like. =====
// complaints                   the 60 complaints. Each has a time, a version and a text
// breakfast                    the lesson of today, lesson 12
// mondaySent(breakfast)        the answer for this lesson, as the server sent it on Monday
// serverSends(breakfast)       the answer for this lesson, as section 1 makes it now
// text(...)                    turns an answer into text that you can print

func look() {
    for complaint in complaints.prefix(3) {
        print(complaint.time, "version", complaint.version, complaint.text)
    }
}

// ===== 4. YOUR TESTS. The first one is an example. =====

func runTests() {
    check("version 7 opens the lesson of Monday",
          got: screen7(mondaySent(breakfast)),
          expected: "Breakfast, 4 minutes, plays film_12.mp4")
}

// ===== 5. THE TEST BENCH. You may read it. Do not change it. =====

let breakfast = Lesson(id: "L12", title: "Breakfast", minutes: 4,
                       films: Films(normal: "film_12.mp4", slow: "film_12_slow.mp4"))

// A lesson that is not finished. Nobody has written down the minutes yet.
let unfinished = Lesson(id: "L16", title: "At the market", minutes: nil,
                        films: Films(normal: "film_16.mp4", slow: "film_16_slow.mp4"))

func json<T: Encodable>(_ thing: T) -> Data {
    let encoder = JSONEncoder()
    encoder.outputFormatting = [.sortedKeys]
    return try! encoder.encode(thing)
}
func text(_ data: Data) -> String { String(decoding: data, as: UTF8.self) }
func serverSends(_ lesson: Lesson) -> Data { json(answer(for: lesson)) }

struct MondayAnswer: Encodable { var id: String; var title: String; var film: String; var minutes: Int? }
func mondaySent(_ lesson: Lesson) -> Data {
    json(MondayAnswer(id: lesson.id, title: lesson.title, film: lesson.films.normal, minutes: lesson.minutes))
}

// Compares two results. If they differ, it says so, and the program goes on.
var tests = 0, passed = 0
func check(_ name: String, got: String, expected: String) {
    tests += 1
    if got == expected { passed += 1; print("passed  " + name); return }
    print("FAILED  " + name)
    print("  expected: " + expected)
    print("  got:      " + got)
}

struct Complaint { var time: String; var version: Int; var text: String }
let complaints = [
    Complaint(time: "9:11", version: 7, text: "The lesson is empty."),
    Complaint(time: "9:11", version: 7, text: "My film is not there. Yesterday all was well."),
    Complaint(time: "9:11", version: 7, text: "Only a white page today."),
    Complaint(time: "9:12", version: 7, text: "Is something broken? I see no film."),
    Complaint(time: "9:12", version: 7, text: "Empty lesson, for the first time in a year."),
    Complaint(time: "9:13", version: 7, text: "I pressed the lesson five times. Nothing comes."),
    Complaint(time: "9:13", version: 7, text: "There is nothing in lesson 12."),
    Complaint(time: "9:14", version: 7, text: "Good morning! Where is my film?"),
    Complaint(time: "9:14", version: 7, text: "The page opens, and then it stays white."),
    Complaint(time: "9:15", version: 7, text: "No film today?"),
    Complaint(time: "9:15", version: 7, text: "I have waited ten minutes and there is still no film."),
    Complaint(time: "9:16", version: 7, text: "Empty."),
    Complaint(time: "9:16", version: 7, text: "Lesson 12 does not show me anything."),
    Complaint(time: "9:17", version: 7, text: "I turned the phone off and on again. The lesson is still empty."),
    Complaint(time: "9:17", version: 7, text: "My son and I both have an empty page."),
    Complaint(time: "9:18", version: 7, text: "Nothing to see here since breakfast."),
    Complaint(time: "9:18", version: 7, text: "Did I do something wrong? The film is gone."),
    Complaint(time: "9:19", version: 7, text: "It is blank."),
    Complaint(time: "9:19", version: 7, text: "The lesson has no film in it."),
    Complaint(time: "9:20", version: 8, text: "The new blue of the buttons is too pale for me."),
    Complaint(time: "9:20", version: 7, text: "I can go back, but the lesson itself is empty."),
    Complaint(time: "9:20", version: 7, text: "Please help, my lesson is white."),
    Complaint(time: "9:21", version: 7, text: "Today there is no film for me."),
    Complaint(time: "9:21", version: 7, text: "I have practised for 200 days, and today I cannot see a film."),
    Complaint(time: "9:22", version: 7, text: "Empty page, good internet."),
    Complaint(time: "9:22", version: 7, text: "All other apps work. Your lesson stays white."),
    Complaint(time: "9:23", version: 7, text: "The film does not appear."),
    Complaint(time: "9:23", version: 7, text: "I see the arrow at the top and nothing below it."),
    Complaint(time: "9:24", version: 7, text: "Is there no film on Tuesdays now?"),
    Complaint(time: "9:24", version: 7, text: "Lesson 12 is empty on my phone."),
    Complaint(time: "9:25", version: 7, text: "There should be a film here, I think."),
    Complaint(time: "9:25", version: 7, text: "White, white, white."),
    Complaint(time: "9:26", version: 7, text: "I deleted nothing, and the film is gone."),
    Complaint(time: "9:26", version: 7, text: "No picture, no film, no text."),
    Complaint(time: "9:27", version: 7, text: "The lesson opens without a film."),
    Complaint(time: "9:27", version: 7, text: "I am on the train and see an empty page. At home it was the same."),
    Complaint(time: "9:28", version: 7, text: "Empty here too."),
    Complaint(time: "9:28", version: 7, text: "My friend and I wanted to practise together. We both see nothing."),
    Complaint(time: "9:29", version: 7, text: "The film of today is missing."),
    Complaint(time: "9:29", version: 7, text: "Nothing loads in the lesson."),
    Complaint(time: "9:29", version: 7, text: "The page is blank, and I have tried three times."),
    Complaint(time: "9:30", version: 7, text: "My film is gone!"),
    Complaint(time: "9:30", version: 7, text: "Your app shows me an empty lesson."),
    Complaint(time: "9:31", version: 8, text: "Why are the buttons green in the dark? I liked the grey."),
    Complaint(time: "9:31", version: 7, text: "I cannot find the film."),
    Complaint(time: "9:32", version: 7, text: "Still empty at half past nine."),
    Complaint(time: "9:32", version: 7, text: "Is it my phone? The lesson has nothing in it."),
    Complaint(time: "9:33", version: 7, text: "The lesson is white from top to bottom."),
    Complaint(time: "9:33", version: 7, text: "Hello, the film is missing."),
    Complaint(time: "9:34", version: 7, text: "There is a hole where the film should be."),
    Complaint(time: "9:34", version: 7, text: "It was fine on Monday. Now the page is empty."),
    Complaint(time: "9:35", version: 7, text: "Not one film this morning."),
    Complaint(time: "9:35", version: 7, text: "I only see white."),
    Complaint(time: "9:36", version: 7, text: "Lesson 12: nothing."),
    Complaint(time: "9:36", version: 7, text: "I wanted to show my class the film. The page is empty."),
    Complaint(time: "9:37", version: 7, text: "The film has not come. I will try again at noon."),
    Complaint(time: "9:37", version: 7, text: "Blank page again."),
    Complaint(time: "9:38", version: 7, text: "My lesson is empty, and I have a test on Friday."),
    Complaint(time: "9:38", version: 7, text: "No film. Is it only me?"),
    Complaint(time: "9:39", version: 7, text: "Can you look at lesson 12? It is empty."),
]

look()
print("------")
runTests()
print("TESTS: \(passed) of \(tests) passed")
