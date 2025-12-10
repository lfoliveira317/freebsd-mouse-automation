# FreeBSD Mouse Automation

This repository contains a collection of shell scripts for automating mouse movements in a FreeBSD environment. These scripts are designed to simulate user activity, prevent screen locking, and automate repetitive GUI tasks.

## Features

- **Simulate User Activity**: Prevent your system from becoming idle or locking the screen.
- **Two Modes of Operation**:
    - `mouse_jiggler.sh`: Moves the mouse at a fixed interval (e.g., every 60 seconds).
    - `smart_mouse_jiggler.sh`: Moves the mouse only when the system has been idle for a specified period (e.g., 20 seconds).
- **Lightweight and Efficient**: Written in pure shell script with minimal dependencies.
- **Customizable**: Easily adjust idle time thresholds and movement intervals.
- **Easy to Schedule**: Can be run as a background process or scheduled with `cron`.

## Prerequisites

These scripts rely on two external tools:

- **`xdotool`**: A command-line tool for X11 automation.
- **`xprintidle`**: A utility to get the user's idle time from the X server.

## Installation

1.  **Install Dependencies**: Open a terminal and install `xdotool` and `xprintidle` using the `pkg` package manager:

    ```sh
    sudo pkg install xdotool xprintidle
    ```

2.  **Clone the Repository**: Clone this repository to your local machine:

    ```sh
    git clone https://github.com/your-username/freebsd-mouse-automation.git
    cd freebsd-mouse-automation
    ```

3.  **Make Scripts Executable**: Make the scripts executable:

    ```sh
    chmod +x mouse_jiggler.sh smart_mouse_jiggler.sh
    ```

## Usage

You can choose between two scripts depending on your needs.

### `mouse_jiggler.sh` - Fixed Interval Movement

This script moves the mouse to a random location on the screen every 60 seconds. This is a simple way to keep the system active.

**To run in the foreground**:

```sh
./mouse_jiggler.sh
```

**To run in the background**:

```sh
./mouse_jiggler.sh &
```

### `smart_mouse_jiggler.sh` - Idle-Based Movement

This script is more intelligent and only moves the mouse if the system has been idle for more than 20 seconds. This is more efficient as it doesn't move the mouse unnecessarily.

**To run in the foreground**:

```sh
./smart_mouse_jiggler.sh
```

**To run in the background**:

```sh
./smart_mouse_jiggler.sh &
```

## Scheduling with Cron

To run the scripts automatically at startup, you can add them to your crontab.

1.  Open your crontab for editing:

    ```sh
    crontab -e
    ```

2.  Add one of the following lines to run the desired script at reboot:

    **For `smart_mouse_jiggler.sh` (recommended):**

    ```cron
    @reboot /path/to/your/script/smart_mouse_jiggler.sh &
    ```

    **For `mouse_jiggler.sh`:**

    ```cron
    @reboot /path/to/your/script/mouse_jiggler.sh &
    ```

    **Note**: Make sure to replace `/path/to/your/script/` with the absolute path to the script on your system.

## Customization

You can easily customize the scripts to fit your needs:

-   **`mouse_jiggler.sh`**: Change the `sleep 60` line to your desired interval in seconds.
-   **`smart_mouse_jiggler.sh`**: Change the `IDLE_TIME_THRESHOLD` variable to your desired idle time in milliseconds (e.g., `30000` for 30 seconds).

## License

This project is licensed under the MIT License. See the [LICENSE](LICENSE) file for details.

## Contributing

Contributions are welcome! Please feel free to submit a pull request or open an issue if you have any suggestions or find any bugs.
