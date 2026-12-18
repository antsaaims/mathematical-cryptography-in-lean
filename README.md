# Mathematical Cryptography in Lean

[![Open in GitHub Codespaces](https://github.com/codespaces/badge.svg)](https://codespaces.new/antsaaims/mathematical-cryptography-in-lean)

Learn to write machine-checked proofs *and* a full semester of mathematical cryptography at the same time — no prior experience with either required. Play through guided, bite-sized levels that take you from your very first Lean tactic through classical ciphers, perfect secrecy, number theory, RSA and ElGamal, Shamir secret sharing, and matrix algebra, up to proving the correctness of a real post-quantum signature scheme (UOV) and the algebra behind MinRank, the problem at the heart of attacks on related multivariate schemes.

Built with [lean4game](https://github.com/leanprover-community/lean4game/), the same engine behind the [Natural Number Game](https://adam.math.hhu.de/).

## How to Play

**Play online, nothing to install:** <https://adam.math.hhu.de/g/antsaaims/mathematical-cryptography-in-lean>

Or run your own copy in a Codespace:

1. Launch a Codespace by clicking the badge above, or go to the repo green Code button, then Codespaces, then Create codespace on main.
2. Wait for setup. The container automatically installs Lean 4, the part of Mathlib the game uses, and the game server.
3. Open the game. Once the server starts, open the forwarded port 3000 (Ports tab in VS Code, globe icon) at `/g/local/mathematical-cryptography-in-lean`.
4. Start proving. The course is organized into five modules, each ending in a short cumulative "Exam" world:
   - **Module 1:** Tutorial → Classical Ciphers → Perfect Secrecy → Foundations Exam
   - **Module 2:** Modular Arithmetic → Groups and Orders → Number Theory Exam
   - **Modules 3–5** (in any order, except that UOV World also needs the Secret Sharing Exam): Public-Key Cryptography → Public-Key Exam · Secret Sharing → Secret Sharing Exam · Matrix Algebra → {UOV, MinRank}
   - Everything converges at the **Final Exam**, once Public-Key Exam, UOV, and MinRank are all complete.

   See [Game.lean](Game.lean) for the exact world list and dependency graph, and [docs/pedagogy.md](docs/pedagogy.md) for how each world's tools get reused and re-tested by later ones.

## For Developers

### Project Structure

- Game.lean - Game entry point, world list, and dependency graph
- Game/Levels/ - Individual levels, one folder per world (15 worlds — see Game.lean for the full list)
- Game/Doc/ - Centralized `TacticDoc`/`DefinitionDoc`/`TheoremDoc` inventory entries
- docs/pedagogy.md - The active-retrieval / spaced-practice design map: which level teaches a tool, which later level re-tests it, and which exam interleaves it
- .devcontainer/ - Codespace configuration (Dockerfile, setup scripts, server launcher)
- lakefile.lean - Lean package configuration with Mathlib dependency

### Running Locally (without Codespaces)

Prerequisites: Node.js 26, elan, and lake. The game server must be the version matching `lean-toolchain`.

    # Build the game
    lake update -R --keep-toolchain
    lake exe cache get Game
    lake build

    # Get and start the game server in a folder next to the game
    cd ..
    git clone --branch v4.37.0 https://github.com/leanprover-community/lean4game.git leangame
    cd leangame
    npm ci
    npm start

Then open http://localhost:3000/g/local/mathematical-cryptography-in-lean in your browser.

### Checking That Every Level Can Be Finished

    python3 scripts/check_playable.py

This plays each level under the game server's default rules, where only unlocked tactics and theorems may be used. GitHub runs it on every push, and a failure stops the build from being saved for publishing.

### Publishing an Update

1. Push to `main` and wait for the green check in the Actions tab. The built game is kept there for 90 days.
2. Open <https://adam.math.hhu.de/import>, enter `antsaaims` and `mathematical-cryptography-in-lean`, and start the import.

The server needs a game built with Lean 4.35.0 or newer.

### Adding New Levels

See the [lean4game documentation](https://github.com/leanprover-community/lean4game/blob/main/doc/game/create_game.md) for how to create new worlds and levels.

## Course Resources

This game's curriculum follows two free cryptography textbooks plus two
sources on multivariate/post-quantum cryptography. See
[RESOURCES.md](RESOURCES.md) for links, license notes, and which world each
one feeds — none of the source PDFs are stored in this repository.

## Documentation

- [Creating a new game](https://github.com/leanprover-community/lean4game/blob/main/doc/game/create_game.md)
- [Updating an existing game](https://github.com/leanprover-community/lean4game/blob/main/doc/game/update_game.md)
- [Running a game locally](https://github.com/leanprover-community/lean4game/blob/main/doc/game/running_locally.md)
