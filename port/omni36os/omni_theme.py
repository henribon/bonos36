"""Cores dos temas escuro e claro (compartilhadas com as janelas do omni_dialog).

BonOS36: as cores do Bonbloop. Fundo quase preto, texto lilás, cinza-lavanda para o
secundário e o lilás cheio como destaque (o item escolhido fica invertido: fundo lilás,
texto escuro), igual à tela do pedal.
"""

# Paleta do Bonbloop (web/editor e tela do firmware)
BON = {
    "bg": "09090c", "panel": "111117", "panel2": "16161f", "line": "21222f",
    "fg": "ececf6", "lilac": "d9daf4", "muted": "9a9bc4", "dim": "5b5c86",
    "peri": "6667ab", "peri2": "9c9dd8", "green": "3ba488", "violet": "8b5cf6", "red": "ff4d5e",
}

THEMES = {
    "escuro": {"BG_TOP": BON["bg"], "BG_BOT": BON["bg"], "TEXT": BON["fg"], "MUTED": BON["muted"],
               "FAINT": BON["dim"], "INK": BON["lilac"], "MODAL_A": BON["panel"], "MODAL_B": BON["panel"],
               "TOAST": BON["panel2"], "BLOB": 0},
    "claro": {"BG_TOP": "ececf6", "BG_BOT": "ececf6", "TEXT": "09090c", "MUTED": "3a3b5e", "FAINT": "6667ab",
              "INK": "09090c", "MODAL_A": "ffffff", "MODAL_B": "ffffff", "TOAST": "ffffff", "BLOB": 0},
}
