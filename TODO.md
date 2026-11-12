
Clean up when a recipe is closed: wipe its hidden embedded buffers, stop
language servers left with no buffers and forget its recorded docs. Today they
live until neovim exits.

---

Fix bash-language-server hover text like vscode-bitbake does
(client/src/language/middlewareHover.ts:69-94): resolve relative .bbclass
paths and correct "defined on line N" to the recipe's line numbers.

---

Go to definition of python functions searches inherited classes and the
classes-global of bblayers.conf layers: also search require/include files.

---

python diagnostics don't show up

---

Maybe extending this plugin to support running explicit bitbake commands with:

```vim
:Bitbake
:Bitbake scan runs the scan
:Bitbake -e runs bitbake -e
:Bitbake -e <recipe> runs bitbake -e <recipe>
```

---

Support neovim as a terminal provider upstream so that you don't need to use
tmux for devshells

---

how to record videos at a compressed rate to above post processing to show
small snippets of features instead of a long demo

---

investigate feasibility of reusing vscode-bitbake source code via
`remote-plugin`

---

Replace all descibe blocks with the function names they test to clarify



----

how can I make them all show their filepath:linenumber in a grey fg and a clear
bg

---

Tests may be no longer than 3s without a test failing catching that.
This makes it so that this test needs to be changed to enforce approval to
increase that 3s limit

---

Give a kind notification if the build/conf/bblayers.conf does not exist so that
if its not working the users at least have a clue

---

vscode-bitbake's activate function does...

1. installs depenedent extensions

2. loads settings



---

neovim concept of lining up mutliple language servers
If one language server fails just quietly try the next

while waiting for the language server we see ghost text of which language
server its currently trying while you are blocked

---

lint python through your language server, zubanls is so good
bash-language-server already does that with shellcheck and I think shfmt too

Think about formatting in language servers
