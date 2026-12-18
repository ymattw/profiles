#!/bin/bash

if type nvim >& /dev/null; then
    difftool="nvim -d"
    editor="nvim"
else
    difftool="vimdiff"
    editor="vim"
fi

git config --global alias.st status
git config --global alias.ci commit
git config --global alias.info "remote -v show -n"
git config --global alias.vi \
    "difftool -y -x '$difftool -M \"+wincmd l\" \"+set modifiable write\"'"
git config --global alias.mt "mergetool -y --tool vi"
git config --global alias.br "branch --sort=-committerdate"
git config --global alias.co checkout
ssh_verify='!cd -- "${GIT_PREFIX:-.}" && git -c gpg.ssh.program=ssh-keygen'
git config --global alias.ls \
    "$ssh_verify log --name-status --pretty=format:'%C(yellow)%h %C(green)[%G?]%C(red)%d%Creset %s %C(blue)- %an, %ar%Creset'"
git config --global alias.hist \
    "$ssh_verify log --graph --pretty=format:'%C(yellow)%h %C(green)[%G?]%C(red)%d%Creset %s %C(blue)- %an, %ar%Creset'"
git config --global alias.tail \
    "$ssh_verify log --graph -10 --pretty=tformat:'%C(auto)%h %C(green)[%G?]%C(auto)%d%C(reset) %s'"
git config --global alias.sig "$ssh_verify log --show-signature"
git config --global alias.loggrep "log --decorate --all-match -i --grep"
git config --global alias.pick cherry-pick
git config --global alias.ff "merge --ff-only"
git config --global alias.noff "merge --no-ff"
git config --global alias.tr "branch --set-upstream-to"

# Use https://github.com/ymattw/ydiff
git config --global alias.d '!ydiff -sw0'

git config --global alias.rb \
        '!fn() { git stash && git rebase "$@" && git stash pop; }; fn'

git config --global core.editor $editor
git config --global color.ui true
git config --global log.abbrevcommit true
git config --global log.decorate short
git config --global --unset log.showsignature 2>/dev/null || true
git config --global format.pretty \
    'format:%C(yellow)commit %h%C(auto)%d%C(reset) [%G?]%nAuthor: %an <%ae>%nDate:   %ad%n%n%w(0,4,4)%B'
git config --global diff.noprefix true

# The layout (REMOTE has patches to apply to BASE version):
#
#   LOCAL | BASE | REMOTE
#   ---------------------
#   MERGED
#
# Note we need to handle filename contains spaces, also note vim '+' command
# treats double quotes as comments so we use single ('\'' denotes a single
# quote in shell)
#
git config --global mergetool.vi.cmd \
    "$difftool"' -M "$LOCAL" "$BASE" "$REMOTE" '\''+botright diffsplit '\''"$MERGED" "+set modifiable write"'

git config --global push.default current

# Leave user.name as per repo setting
# Leave user.email as per repo setting
