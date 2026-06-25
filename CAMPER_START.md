# Camper Start Guide

Welcome to Bashcrawl. This is a terminal adventure game that teaches you how to move around, read files, and use basic shell commands.

You do not need to know the terminal before you start. Read carefully, try commands one at a time, and ask for help when something looks confusing.

## What You Need

- A computer with a terminal app, or access to the online Binder version.
- The Bashcrawl folder from your instructor, camp leader, or the project download.
- About 30 to 60 minutes for your first run.

## Set Up on a Linux Host

Use these steps when you are working on a Linux computer, a camp lab machine, a cloud server, or a Linux host you connect to with SSH.

1. Open a terminal.

   If you are connecting to a remote Linux host, your instructor may give you an SSH command like this:

   ```sh
   ssh camper@server-name
   ```

   Use the username and server name your instructor gives you.

2. Check whether Git is installed:

   ```sh
   git --version
   ```

   If you see a version number, Git is ready.

3. If Git is not installed, install it with the command for your Linux system.

   Debian or Ubuntu:

   ```sh
   sudo apt update
   sudo apt install -y git
   ```

   Fedora:

   ```sh
   sudo dnf install -y git
   ```

   RHEL, CentOS, Rocky Linux, or AlmaLinux:

   ```sh
   sudo yum install -y git
   ```

   If you do not have `sudo` access, ask your instructor or system administrator to install Git.

4. Create a camp workspace:

   ```sh
   mkdir -p ~/camp
   cd ~/camp
   ```

5. Pull down the Bashcrawl repo from GitHub:

   ```sh
   git clone https://github.com/McFlyATCC/bashcrawl.git
   ```

6. Move into the game entrance:

   ```sh
   cd bashcrawl/entrance
   ```

7. Start the game:

   ```sh
   cat scroll
   ```

8. Read the scroll and follow its clues.

### Update the Game Later

If your instructor says the game has been updated, go back to the repo folder and pull the latest version:

```sh
cd ~/camp/bashcrawl
git pull
cd entrance
cat scroll
```

### Fresh Start on Linux

If you want to restart from a clean copy, remove the old folder and clone it again:

```sh
cd ~/camp
rm -rf bashcrawl
git clone https://github.com/McFlyATCC/bashcrawl.git
cd bashcrawl/entrance
cat scroll
```

## Start on Your Computer

1. Open your terminal app.
   - macOS: open `Terminal`.
   - Linux: open your usual terminal app.
   - Windows: use Git Bash, WSL, or the terminal your instructor recommends.

2. Type `cd ` with a space after it, but do not press Return yet.

3. Drag the `entrance` folder into your terminal window.

4. Your terminal should now show something like this:

   ```sh
   cd /path/to/bashcrawl/entrance
   ```

   The path will be different on your computer. That is normal.

5. Press Return.

6. Start the game:

   ```sh
   cat scroll
   ```

7. Read what appears in the terminal. The scroll tells you what to do next.

## Start Online with Binder

If your instructor is using Binder:

1. Open the Binder link for Bashcrawl:
   <https://mybinder.org/v2/gl/slackermedia%2Fbashcrawl/HEAD>

2. Wait for the page to finish loading. It can take a minute.

3. Click the Terminal icon.

4. Move into the game entrance:

   ```sh
   cd entrance
   ```

5. Start the game:

   ```sh
   cat scroll
   ```

Binder sessions are temporary. If the page closes or restarts, your progress may be reset.

## Commands You Will Use

These commands are part of the game. Type them exactly, then press Return.

| Command | What it does |
| --- | --- |
| `pwd` | Shows where you are. |
| `ls` | Lists what is in the current room or folder. |
| `ls -a` | Lists everything, including hidden things. |
| `cd name` | Moves into a folder named `name`. |
| `cd ..` | Moves back one folder. |
| `cat file` | Reads a file named `file`. |

Example:

```sh
ls
cat scroll
cd cellar
```

## How to Play

- Treat each folder like a room.
- Treat each file like an object you can inspect.
- Read every scroll carefully.
- Use `ls` often to see what is nearby.
- Use `cat` to read files.
- Use `cd` to move between rooms.
- If a command does not work, check spelling, spaces, and whether you are in the right folder.

## If You Get Stuck

Try these before asking for the answer:

1. Run `pwd` to check where you are.
2. Run `ls` to see what is around you.
3. Run `ls -a` to look for hidden paths.
4. Re-read the last scroll with `cat scroll`.
5. Ask a neighbor or instructor for a hint, not the full solution.

Getting stuck is part of learning the terminal. Slow down and read the clues.

## Restart the Game

To restart from the beginning on your computer, delete the Bashcrawl folder and unpack a fresh copy.

If you are using Binder, close the session and open the Binder link again.

## Camper Checklist

Before you begin, make sure you can answer yes to each item:

- I opened a terminal.
- I moved into the `entrance` folder.
- I ran `cat scroll`.
- I know how to use `ls`, `cd`, and `cat`.
- I know to ask for hints instead of solutions.

When all of those are true, you are ready to crawl.
