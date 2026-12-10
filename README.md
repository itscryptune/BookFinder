# BookFinder
A simple OpenLibrary client that runs in terminal. Its written in bash and lets you search for books, view their details and manage a reading list through and interactive menu or CLI commands.

## Installation
You need Bash 4+, curl, jq and GNU command-line utilities. You can use linux, WSL or Git Bash for Windows. 

Download the repo from the github or clone it and open a terminal in the project folder and run:
```bash
bash install.sh --local bin/bookfinder
```

The installer puts BookFinder in `~/.local/bin`. If the command is not found, run:

```bash
export PATH="$HOME/.local/bin:$PATH"
```

Check the installation:
```bash
bookfinder --version
```

You can also run it directly from the project folder without installing:
```bash
bash bin/bookfinder --help
```

## Screenshots

### Interactive Menu
![BookFinder Interactive Menu](assets/screenshot-BookFinder.png)
### Book Search
![Book Search](assets/search-results.png)
### Reading List
![Reading List](assets/reading-list.png)

## Usage

open the interactive menu:
```bash
bookfinder
```
You can also use commands direclty without opening the menu.

Search for a book:
```bash
bookfinder search "The Hobbit"
```

Search by book title or author:
```bash
bookfinder search -t "Atomic Habits"
bookfinder search -a "James Clear"
bookfinder search author "James Clear'
```

Search for a book using its ISBN:
```bash
bookfinder isbn 9780747532699
```

Each search page displays up to 10 blocks. You can move between pages in the interactive menu or specific page directly:
```bash
bookfinder search -p 2 "Harry Potter"
```

### Book Details
You can select a book from the search results to view its description and other available infromation.

You can also view it directly using:
```bash
bookfinder details WORK_ID
```
replace `WORK_ID` with actual id of the book.

### Reading List
You can add books to your reading list from the book details menu and remove them from the reading list menu.
```bash
bookfinder save WORK_ID
bookfinder list
bookfinder remove WORK_ID
```

The reading list is stored locally. Searching and fetching book details need an internet connections. 

## Disclosure
I used AI for planning and brainstorming project ideas only without asking for code. The development process is recorded in my `devlog.md`