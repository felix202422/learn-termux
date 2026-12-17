# 3. Installing Termux

## Before you begin

- Use an Android phone with enough free storage.
- Back up important files before experimenting with scripts or storage permissions.
- Download Termux only from a trusted, official project source.

## Recommended sources

The official Termux project lists its supported distribution channels. Common choices are:

1. [F-Droid](https://f-droid.org/packages/com.termux/)
2. [Official GitHub releases](https://github.com/termux/termux-app/releases)

You normally do **not** need to install the F-Droid application first; use the official Termux page and follow its download instructions.

## Important: do not mix sources

Install the main Termux application and its add-ons from the same source. Android package signatures differ between sources, so mixing F-Droid, GitHub, and other builds can prevent installation or updates. Avoid unofficial APK websites.

## Installation steps

1. Open the official F-Droid page or Termux GitHub releases page.
2. Download the current Android package for your device.
3. If Android asks for permission to install from that source, review the permission carefully and enable it only for the source you trust.
4. Install Termux.
5. Open the app and continue with [First-time setup](02-first-setup.md).

## Android version and device differences

Android vendors may restrict background processes or battery usage. If a long-running command stops unexpectedly, review the phone's battery-optimization settings for Termux. Do not disable security protections broadly; change only the setting needed for your own use.

---

[Back to contents](../README.md) | [Next guide →](../04-initial-configuration/README.md)
