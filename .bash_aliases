# some more ls aliases
alias ll='ls -alhF'
alias la='ls -A'
alias l='ls -CF'
alias leases='/usr/sbin/dhcp-lease-list --lease /var/lib/dhcp/dhcpd.leases'
alias filetree='ls -R | grep ":$" | sed -e "s/:$//" -e "s/[^-][^\/]*\//--/g" -e "s/^/ /" -e "s/-/|/"'
# node
alias npmg="npm ls -g --depth=0"
# ruby
alias be="bundle exec"
alias bi="bundle install --jobs=4"
alias ber="bundle exec rspec"
alias bet="bundle exec teaspoon"
# tmux
alias tmux="TERM=xterm-256color tmux"
# vagrant
alias vdu="vagrant destroy -f && git clean -xdf && vagrant up"
alias vdussh="vagrant destroy -f && git clean -xdf && vagrant up && vagrant ssh"
# multi-environment git
alias gitmain="mv ~/.gitconfig ~/.gitconfig-chrome && mv ~/.gitconfig-brave ~/.gitconfig"
alias gitcr="mv ~/.gitconfig ~/.gitconfig-brave && mv ~/.gitconfig-chrome ~/.gitconfig"
alias githc="git reflog expire --expire-unreachable=now --all && git gc --prune=now && git repack -a -d --depth=250 --window=250"
# brave
alias bctemplate="pnpm run build --target=brave/components/policy:pack_policy_templates"
alias androidbuild="pnpm run create_dist Release --channel=nightly --target_os=android --target_arch=arm64 --target_android_output_format=apk"
alias androidsync="pnpm run init Release --target_os=android --target_arch=arm64"
