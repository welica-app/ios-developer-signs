# The morning the hands stopped

## Set up

1. On the repository page, choose Code, then Download ZIP. Unpack it into a folder of its own. On Windows, right click it and choose Extract All. On a Mac, double click it. Keep the ZIP.
2. Open `signs.swift` with a plain text editor: Notepad on Windows, TextEdit on a Mac. Select everything and copy it (Ctrl+A, Ctrl+C. On a Mac: Command).
3. Go to https://swiftfiddle.com in a browser. Click into the code there, select everything, and paste.
4. Press Run. It takes a few seconds. You are ready when the result ends with "TESTS: 1 of 1 passed".

## Work with it

- Change the code on the page and press Run. The newest result stands at the bottom.
- After a reload, your changes are gone. So when something works, copy the whole code back into `signs.swift` on your computer and save it.
- Never press Share, and type nothing private there.

`Logbook.docx` opens in Word, or in LibreOffice, which is free: https://www.libreoffice.org/download/

## The second way

If you have the Swift compiler, type `swiftc signs.swift -o signs`, then `./signs`. This was tried with Swift 6.2 on Linux, and the page with Swift 6.4.4. Xcode was not tried.

Leave `week.swift` and the files that begin with `Open_in_part` closed until those parts. The app, the numbers and the people are made up.
