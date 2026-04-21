# Project Proposal

### Compass Go (Demo)
#### By Joshua de Ruiter (Amphy2k)
#### For DMIT2504 (w/ Tom Maurer)

---

### Purpose and Intent
This project is inspired by a game I used to play a LOT a few years back but sadly went under. It was a game called Cubieverse.

My reason for making this project is trying to recapture that games feel as best I can while keeping it simple in hopes to possibly gain enough skill to potentially join the others who are trying to revive the game. I used to be a major member of that game's community who worked on the Wiki for that game. Initially I planned to use the Wiki's very own API data to seed things in this project but sadly as with the game, the Wiki has now gone down too forcing me to use far more basic resources to create this project. Especially since I am NOT a designer at all. I have no artistic skill whatsoever. 

### Wireframes
Please see attached [Excalidraw](project-wireframe.excalidraw)

### Flow Diagram(s)
Please see attached Excalidraws
- [General Vault Flow](flow_diagrams/vault-flow.excalidraw)
- [Inventory & Printing Flows](flow_diagrams/inventory-printing-flow.excalidraw)
- [Stats Flow](flow_diagrams/stats-flow.excalidraw)

### Design Details
The design of the app is rather simple and meant to be rather crude as a starting point for visual devlopment later on or to exapnd if time is had just with the major things fully working for showcase and functionality. 

The starting point is a simple login screen with a logo at the top. The main page however is a map as the background showcasing the users current location, the center is the players icon which they can change and also rotates. There are icons for the structures which when tapped give you resources. Those would have their own UI and have some interactive elements on it as well as icons for what you get. Very responsive. 

The collection page is more complex UI where you can scroll between pages and shows all the items on the page for each category. It should be responsive and also have all the item icons visible. 

The profile pages are a more standard UI system with different options that lead to different areas that do different things. This part is far less devloped as it's not important for the project and can be expanded later with time. 

### Architecture
The architecture for the program is, to quote Tom, a "wheel and spoke" architecture. 

All app functions branch out from the AppState which controlls the games functions such as the inventory contents and state, the POI status, player location, and more. 

From there they branch off several ways, the File Manager being a core one that loads and saves to the file system using JSON. This is how data such as the (currently manually created) points of interest are stored, along with the inventory, and the game stats. 

The pages would directly communicate with the AppState and be sent down to the required widgets to determine looks and any updates, which would be then sent back up the chain. 

### Features
#### Integrated
- **Map Display**
- **File Management (JSON)**
- Page Navigation
- User Tracking

#### Future
- Login Page
- Dark Theme
- Proper Logos
- Custom Item Images
- Working Profile Options
- Login Screen/Security
- Custom Animations
- Audio & Sound Effects

### Timeline
- **Mar 30 - Mar 31**
    - Create and Finish Proposal.
    - Create Base Project Files and Structure
    - Install Dependencies
        - Geolocator
        - Path Provider
        - Flutter Map
- **Apr 1 - Apr 3**
    - Begin Base Work for Project
        - Setup working navigation for all pages.
        - Create template screens for the pages with basic looks.
        - Import needed functions to required pages such as icons and math.
- **Apr 6 - Apr 10**
    - Full Devlopment on Project Features
        - Implement veriety of icons for use in-game.
        - Complete map display and tracking.
        - Integrate GPS tracking with the shown icon.
        - Create the File Manager and have it succesfully import and export data.
        - Fully integrate the AppState management within all required pages.
- **Apr 13 - Apr 14**
    - Complete Full Development
    - Begin Bug Testing
- **Apr 15 - Apr 17**
    - Finish Bug Testing
    - Polish Finished Project
    - *If Extra Time*
        - Consider Future Features
    - **Submit Finished Project (Apr 17)**
- **Apr 18 - Apr 23**
    - Create Slideshow Video and Showcase of Project
    - Submit and Present Project on Designated Date

### Third Party Packages
- Geolocator
- Provider
- Path Provider
- Flutter Map
- Flutter Hive