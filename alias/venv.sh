# Actyivate environment with inputs
venv() {
  local delete=false
  local list=false
  local new=false
  local python_version=python3
  local env=none

  while getopts ":ld:n:p:" opt; do
    case $opt in
    d)
      # pass an enviromnent to delete
      delete=true
      echo "Removing environment $OPTARG if present in parent folder"
      rm -rf "$HOME/.virtualenv/$OPTARG"
      echo "Deletion successful!"
      return 0
      ;;
    l)
      # list all enviromnents
      echo "Available enviromnents:"
      ls -1 "$HOME/.virtualenv"
      return 0
      ;;
    n)
      # tag to go through creation of a new env
      new=true
      env="$OPTARG"
      ;;
    p)
      # optional tag to create env with specific python version
      python_version="$OPTARG"
      ;;
    *)
      echo "Invlid option"
      return 1
      ;;
    esac
  done

  #shift back to get actual argument passed
  shift $((OPTIND - 1))

  if [[ "$new" == true ]]; then
    echo -n "Creating new enviromnent name '$env' with "
    "$python_version" --version
    "$python_version" -m venv "$HOME/.virtualenv/$env"
    echo "Creation successful"
    return 0
  fi

  if [[ "$1" == "local" ]]; then
    echo "Activating local directory environment"
    source .venv/bin/activate
  else
    echo "activating environment $1"
    source "$HOME/.virtualenv/$1/bin/activate"
  fi
}
