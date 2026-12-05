ln -sf ./i3/config ~/.config/i3/config
ln -sf ./i3status/config ~/.config/i3status/config
ln -sf ./nvim ~/.config/nvim
ln -sf ./kitty ~/.config/kitty
ln -sf ./tmux/.tmux.conf ~/.tmux.conf
ln -sf ./zsh/.zshrc ~/.zshrc
for d in karabiner ccstatusline television cava bat htop git opencode; do
  ln -sfn "$PWD/$d" ~/.config/$d
done
