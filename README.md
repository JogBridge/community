<p align="center">
  <img src="assets/jogbridge.png" alt="" width="72">
</p>
<h1 align="center">JogBridge Community</h1>
<p align="center"><strong>English</strong> · <a href="README.ja.md">日本語</a> · <a href="README.ko.md">한국어</a> · <a href="README.zh-CN.md">简体中文</a> · <a href="README.zh-TW.md">繁體中文</a></p>
<p align="center">Get help with a setup or help us bring another controller to JogBridge.</p>
<p align="center">
  <a href="https://github.com/JogBridge/community/issues/new?template=01-controller.yml">Request a controller</a> ·
  <a href="https://github.com/JogBridge/community/issues/new?template=02-bug.yml">Report a bug</a> ·
  <a href="https://github.com/JogBridge/community/issues/new?template=03-hardware-test.yml">Share a hardware test</a> ·
  <a href="https://github.com/JogBridge/community/discussions">Discussions</a>
</p>

## What would you like to do?

| If you want to… | Start here |
| --- | --- |
| See which controllers are available | [Search all 105 bundled layouts](https://jogbridge.riyo.me/?lang=en#controllers) |
| Add a missing controller or revision | [Search existing requests](https://github.com/JogBridge/community/issues?q=is%3Aissue+label%3A%22controller+request%22) or [open a request](https://github.com/JogBridge/community/issues/new?template=01-controller.yml) |
| Report a mapping, lighting or display problem | [File a bug](https://github.com/JogBridge/community/issues/new?template=02-bug.yml) with the smallest steps that reproduce it |
| Confirm that a particular control works on a physical unit | [Send a hardware report](https://github.com/JogBridge/community/issues/new?template=03-hardware-test.yml) |
| Ask for setup help or share a workflow | [Start a discussion](https://github.com/JogBridge/community/discussions) |

English, Japanese, Korean and Chinese are welcome. A model name and revision are enough to start a request. If someone has already requested your model, add your findings to that issue.

## Collect a useful example

1. Choose the controller under **Input**. Leave desktop routing stopped while checking input.
2. Open **Input monitor**, clear the history and operate just one control. For a jog wheel, try a short turn in each direction.
3. Note the control name, direction and values. For example, a pad might send `MIDI ch1 note 36` with `127` on press and `0` on release.
4. For a layout request, a straight overhead photo of your controller and its width and depth in millimetres help us position the controls. A link to a manufacturer drawing works too.

> [!IMPORTANT]
> Issues and attachments are public. Remove serial numbers, USB paths, usernames, faces and personal mappings. Share only the relevant input lines. Keep your workspace file, full device dumps and profiles on your computer.

## Common questions

**Can I map a controller while I wait for a pack?**

Yes. Choose the input, move a control and select the detected row. **Arrange controls** makes a grid you can edit and save.

**Why are my LEDs dark after I click Start?**

**Start** enables desktop mappings. **Lighting → Live** controls physical lighting. Confirm the device and output destination first. For MIDI, check the output port. If only the on-screen deck lights up, include the status shown below **Live** in your report.

**Where can I download the Windows app?**

Check [official releases](https://github.com/JogBridge/releases/releases) for published builds.
