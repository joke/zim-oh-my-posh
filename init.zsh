((${+commands[oh-my-posh]})) && () {

  local command=${commands[oh-my-posh]}

  # generating init file
  local initfile=$1/oh-my-posh-init.zsh
  if [[ ! -e $initfile || $initfile -ot $command ]]; then
    $command init zsh >|$initfile
    zcompile -UR $initfile
  fi

  source $initfile
} ${0:h}
