# RPA Challenge Robot Bot

This project automates the [RPA Challenge](https://rpachallenge.com/) using Robot Framework and `rpaframework`.

The bot:

- downloads the challenge spreadsheet
- opens the challenge website in Chrome
- reads each row from the Excel file
- fills and submits the web form for every record
- captures a final screenshot of the success message

## Project Goals

The main goal of this project is to show a clean end-to-end Robot Framework automation flow:

1. Fetch input data from a remote source
2. Process structured Excel data
3. Drive a browser to complete a repetitive task
4. Save execution artifacts for verification

## Tech Stack

- Robot Framework
- `rpaframework`
- `RPA.Browser.Selenium`
- `RPA.HTTP`
- `RPA.Excel.Files`
- VS Code with RobotCode

## Files

- `redi_bot.robot`: Main Robot Framework task file
- `requirements.txt`: Python dependency list
- `robot.toml`: RobotCode project root hint for stable VS Code discovery
- `.vscode/launch.json`: RobotCode run/debug configuration for VS Code
- `.vscode/tasks.json`: Plain terminal task that runs `robot --rpa ${file}`
- `.vscode/settings.json`: Workspace settings for RobotCode and Python

## How It Works

### 1. Download input data

The bot downloads `challenge.xlsx` from the RPA Challenge website before starting the timed portion of the exercise.

### 2. Start the challenge

It opens the website in Chrome, waits for the `Start` button, and begins the challenge only after the spreadsheet is available locally.

### 3. Read the Excel rows

The Excel workbook is opened with `RPA.Excel.Files`, read as a table with headers, and then closed.

### 4. Fill the form

Each row is mapped to stable label-based XPath locators and submitted through the site form.

### 5. Save proof of completion

When the success panel appears, the bot captures a screenshot of the result area.

## Requirements

- Python 3.10+
- Google Chrome
- Robot Framework / `rpaframework`

## Installation

Install dependencies in your environment of choice:

```bash
pip install -r requirements.txt
```

## Running From Terminal

Run the bot directly:

```bash
robot --rpa redi_bot.robot
```

## Running From VS Code

### Terminal task

Use:

- `Terminal: Run Task`
- select `Run Current Robot File (RPA)`

This runs the current file in the terminal and avoids the Testing API path.

### RobotCode run/debug

This workspace also includes RobotCode settings and launch configuration. If VS Code test discovery gets stale, run:

- `RobotCode: Clear Cache and Restart Language Servers`

The included `robot.toml` keeps RobotCode discovery anchored to this project folder so it does not scan unrelated directories.

## Output Artifacts

Typical generated files include:

- `output.xml`
- `log.html`
- `report.html`
- `challenge.xlsx`
- `bot_result.png`

These are generated during runs and are ignored by Git.

## Why The Current Version Is More Stable

Compared to the original draft, this version:

- uses `Chrome` explicitly instead of relying on a default browser
- uses label-based locators instead of brittle Angular-specific attributes
- waits for critical UI elements before interacting with them
- closes the workbook after reading it
- captures the completion panel with a specific screenshot keyword
- adds VS Code support files for smoother local execution
- adds `robot.toml` so RobotCode discovers the project correctly

## Troubleshooting

### VS Code says "No tests found in this file"

This usually means RobotCode discovery has gone stale or failed. In this project, `robot.toml` fixes the root-discovery issue that caused RobotCode to scan outside the project.

If needed:

1. Reload VS Code
2. Run `RobotCode: Clear Cache and Restart Language Servers`
3. Retry the RobotCode run/debug action

### The bot works in terminal but not in VS Code

Use the provided task in `.vscode/tasks.json` as the fallback runner. It executes `robot --rpa ${file}` directly in the terminal.

### Chrome does not start

Make sure Chrome is installed and available on the machine where the bot runs.

## Notes

- The project uses Robot Framework `*** Tasks ***` because this is an RPA-style workflow.
- Generated output files are not intended to be version-controlled.
- The workspace has been tuned for local development in VS Code.
