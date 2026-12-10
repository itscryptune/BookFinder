# BookFinder
## Devlog

**Each Quotes below represent the work for one commit.**

> Set up the workspace. initialized git and created gitignore and gitattribute files. 

> I added the CLI entry point, help, version and unknown command handling. I kept the main call separate so that the functions can be sourced in text. 

> I looked for the openlibrary api documentation.
> I explored the search response and made a small json fixture with missing fields. used jq to inspect the structure and compared raw query text with url encoding. <br>
> " I will be using `.scratch` folder for some experimenting and local reference. i will currently keep it in .gitignore and commit at last only relevant files and no temp folders. "

> I added the HTTP and JSON handling for search. The result formatter now joins author names, normalizes work ids and provided defaults for incomplete results. also added a separate empty-result message

> I connected the search command to the API helpers. Added title/author filters, paging and validation for query text and page numbers. Also updated the help. 

> I added work details using the work ID from search result. The renderer handles plain text and object description, missing subjects and missing descriptions. Edition IDs are rejected before fetching.

> I added a local reading list with save, list and remove. Duplicate IDs do not need another request, and removing a book writes a temporary file before replacing the saved list. Kept local data out of git. 

> I added offline regression checks for query arguments, missing data, bad JSON, HTTP failures and reading-list operations. The tests use synthetics fixtures and isolated data paths. I got a status 3 in the test for `main detials /works/OL1W` so fixed the bug in `show_help`.

> I build a local installer for `./local/bin`. Tested direct copy in a disposable folder and changed the installer to validate a staged file and refuse confilcts.

> I added the tagged remote download path and installer tests for fresh homes, paths with spaces, repeated installs, confilcts and invalid files. Remote installations still depend on publishing the tag.

> I am preparing the first release v0.1.0 on Github.

> I added the numbered menu and kept direct command working. Planning to make it into and interactive menu type. search results now have row numbers, and selecting a row opens its work details. Invalid selections stay on the same results page. 

> I added page navigation using result count and retained the previous response when a page request fails. I also added the scripted input tests for menu navigation, invalid selections and EOF.

> I added ISBN lookup and a separate edition renderer so publications details are not confused with work metadata. Linked the ISBN result to the iteractive menu and added author command alias.

> I added the reading list and a numbered local view with confimation before removing a book. also added offline check for invalid selection and cancellation.

> I changed the scrollable terminal style to a fix on for better looks. i changed the interactive screens to draw in a separate terminal buffer, added pauses and kept the current response when request fail. 

> I created the `README.md`

> I am preparing the new release v1.0.0 on Github.

> I decided to commit the .scratch/ folder and files i used for small experiments and other during development and kept it out of git till now. commiting them to github for reference.

> I noticed some bugs when stress tested it. I also noticed that some books had really long descriptions and too many subjects, making the details screen difficult to use. Limited the amount of information shown in the interactive screen while keeping the full details available through the CLI command. Another issue was that pressing the arrow keys moved the cursor around and messed up the terminal output so decided to restrict the arrow key use. <br> Since v1.0.0 was already released, I decided to release these fixes as v1.0.1 instead of changing the existing release.

> I am preparing the v1.0.1 patch release on Github.

> I updated the `README.md` to include screenshots.