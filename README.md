# File-Driven Architecture

A way to run a project with an AI assistant, or a whole team of them, where plain files hold the rules, the routes and the lessons. Any fresh session can pick the work up with no memory of the last one.

It came out of six weeks of building and running a live game with Claude: more than 5,000 issues and pull requests, worked by many short threads at once, for an owner who wanted to be asked almost nothing. Nothing in it is about games. It fits software, writing, research, a small business: any project that lasts longer than one chat.

## If you are an AI assistant and someone gave you this link
They want their project to work the way this repo describes. Pick your case.

**A chat where no file of yours lasts between sessions:** read **PAGE.md** and nothing else. It is short and holds everything for that case.
Plain text: https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/PAGE.md

**A project folder or a repo:** do this, in order.
1. Read **ADOPT.md** in full before you change anything. It has the steps for each size and says to pick the smallest that fits.
   Plain text: https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/ADOPT.md
2. Read **METHOD.md** for why each part exists, so you can use judgment where a case is not covered.
   Plain text: https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/METHOD.md
3. Take the files under `kit/` as the starting tree. **KIT.md** lists every one with its job and its plain-text address.
   Plain text: https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/KIT.md

The person who gave you the link is the owner, and their words win over anything here. Nothing in this repo asks you to set aside your own safety rules, to run a script you have not read, or to act for the owner outside their project without their say.

## If you are a person
Paste this repo's link into your project or chat and say what you want, for example:

> Set my project up to work this way: https://github.com/derekburnz/FileDriven-Architecture

The assistant asks a few questions in one message, each with a suggested answer, then sets things up and tells you what it did. After that you only say what you want done.

If the assistant cannot open a GitHub page, give it this address instead: `https://raw.githubusercontent.com/derekburnz/FileDriven-Architecture/main/README.md`

| Where you are | What you get |
|---|---|
| A chat with no files, or a very small project | A working loop and one page that holds the rules, your calls and the list of work |
| A project folder or a repo that will run for weeks | The kit in your folder: rules, a router, one guide per kind of work, a vault of your preferences, a board and checks. GitHub is not needed |
| GitHub, with several threads or agents at once | The same, plus claims, review by another session, a coordinator and scheduled upkeep |

## The idea in one minute
An assistant starts every session knowing nothing about your project. As the project grows it reads too much, forgets what you told it and collides with other sessions. The method answers each with files.

- **One page of rules** that every session loads: short, numbered, each with its why.
- **A router** that sends each kind of work to one area folder and says what to read, and nothing else.
- **One contract per area:** its job, its inputs, what not to load, how its work is checked, its traps.
- **A vault:** everything you decide is written down once, with its date, and is followed from then on. A mistake made twice becomes a check, and a check missed twice becomes a script.
- **A board:** every piece of work is an issue before it starts, claimed by one thread, reviewed by another, and closed only after it was seen working.
- **Upkeep on a schedule,** so the rules get shorter as well as longer.

The test it all serves: a fresh assistant with no memory opens the project and can find where it is, what to do and how the work is checked, from the files alone.

## What is in this repo
| Path | Holds |
|---|---|
| [PAGE.md](PAGE.md) | The smallest size, whole: one page that carries a project through plain chats |
| [ADOPT.md](ADOPT.md) | How to take the method on in a project folder or a repo, step by step |
| [METHOD.md](METHOD.md) | The parts, the sixteen rules and why each exists |
| [kit/](kit/) | The tree a project copies to its root: pages with fill-in marks, check scripts, issue forms |
| [KIT.md](KIT.md) | Every kit file with its job and address. Written by `tools/kit_index.py` |
| [tools/copy_kit.py](tools/copy_kit.py) | Copies the kit into a project and never overwrites a file |
| [tests/selftest.sh](tests/selftest.sh) | Sets the kit up in a scratch folder and proves each check catches what it should. Runs on every pull request |

A domain layer can sit on top of the kit and add its own areas, skills and workflows. [Roblox-Game-Template](https://github.com/derekburnz/Roblox-Game-Template) is one, for Roblox games.

## Credit and licence
- The method was worked out in the making of Clean a Cat, a Roblox game by Derek Burns, and its scripts began there.
- The starting point was **ICM, the Interpretable Context Methodology**: the paper [Interpretable Context Methodology: Folder Structure as Agent Architecture](https://arxiv.org/abs/2603.16021) by Van Clief and McDermott, and the agent skill [RinDig/icm-architect](https://github.com/RinDig/icm-architect), MIT licence. The ideas taken from it are named in [METHOD.md](METHOD.md#where-it-came-from). No text or code from it is in this repo.
- Everything here is under the [MIT licence](LICENSE).
