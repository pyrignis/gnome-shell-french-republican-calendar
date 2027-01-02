# French Republican Calendar (pyrignis)

This is an independent fork of **French Republican Calendar** by **Jean-Christophe Dubacq**, using GNOME 45+ APIs and validated in real GNOME Shell on 45.10, 46.10, 47.10, 48.8, 49.10, 50.7 and 51.2 (strict runs 2027-01-01/02, issue #24). The original astronomical calculation method is retained.

- Fork and issue tracker: https://github.com/pyrignis/gnome-shell-french-republican-calendar
- Original source: https://github.com/jcdubacq/gnome-shell
- Original extension: https://extensions.gnome.org/extension/874/french-republican-calendar/
- UUID: `french-republican-calendar@pyrignis.github.io`

# French Revolutionary Calendar

<img align="right" src="french-republican-calendar@pyrignis.github.io/icon.png?raw=true" alt="French Revolutionary Calendar" />

This utility displays the current date of the [French Republican Calendar](http://en.wikipedia.org/wiki/French_Republican_Calendar) in the top panel using the [equinox rule](http://en.wikipedia.org/wiki/French_Republican_Calendar#Converting_from_the_Gregorian_Calendar).

It also displays (when clicked) details such as the name of the day and the aspect celebrated this day (often a plant or an instrument of labor).

![Screenshot of the original upstream extension (version 8)](french-republican-calendar@pyrignis.github.io/screenshot.png?raw=true "Screenshot of the original upstream extension (version 8)")

## Credits

The astronomical computation routines come from [fourmilab](https://www.fourmilab.ch/documents/calendar/) (public domain), as in the original extension by Jean-Christophe Dubacq.

Maintainers: development, testing and release documentation lives in the private parent workspace `pyrignis/gnome-shell-extensions` (`docs/DEVELOPMENT.md` and `docs/PUBLISHING.md`); this repository keeps only the user-facing documentation.
