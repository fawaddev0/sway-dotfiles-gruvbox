"""Use the terminal's Gruvbox ANSI palette."""
from ranger.colorschemes.default import Default
from ranger.gui.color import black, yellow, cyan, green, magenta, bold, normal, BRIGHT


class Scheme(Default):
    progress_bar_color = cyan

    def use(self, context):
        fg, bg, attr = super().use(context)
        if context.reset:
            return fg, bg, attr
        if context.in_browser:
            if context.selected:
                return black, (green if context.marked else yellow) + BRIGHT, bold
            if context.directory and not context.link:
                fg = cyan + BRIGHT
            elif context.media:
                fg = magenta + BRIGHT
            if context.border:
                fg, attr = black + BRIGHT, normal
        if context.in_titlebar and context.directory:
            fg = yellow + BRIGHT
        return fg, bg, attr
