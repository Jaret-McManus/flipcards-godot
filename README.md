# flipcards

## Todo:

### Project
- Style check for scripts
- Theme update
- Switch to more perfomant storage + retrieval (sql database likely)

### DeckSelect
- Sort decks by date created
- Remove Deck

### DeckHome
- Refactor popup
- Sort cards by date created
- Practice Settings:
	- Set current running programs practice settings
	- Set settings as default and save for next startup
	- Reset settings to default
- Add/Edit Card:
	- Dropdown of popular tags
- Show some deck stats

### DeckPractice
- End Practice
	- Show More Practice stats
	- Change footer to have "Proceed to Home" button

### Deck
- Record all card tags used in hash map with count
- Load cards separately

### Card
- Add a form of moving average, possibly only remembering past n submissions

### Further out goals
- some sort of app section for making connections such as:
	- plural/singular
	- verb conjugations
	- components of a compound word

- Article parser: grab each word in an article and check if it can be added to deck
	- Discard word: in case not applicable or too niche (like a company name)
	- Edit word: in case of formatting issues or attached punctuation
	- Add word: input side b and add to deck
	- Connect word: for related words like conjugations or plurals
