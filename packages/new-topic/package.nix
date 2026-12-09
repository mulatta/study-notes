{
  writeShellApplication,
  git,
}:
writeShellApplication {
  name = "new-topic";
  runtimeInputs = [ git ];
  text = ''
    if [ "$#" -ne 1 ]; then
      echo "usage: new-topic <topic>" >&2
      exit 2
    fi
    topic=$1
    if ! [[ $topic =~ ^[a-z0-9]+(-[a-z0-9]+)*$ ]]; then
      echo "new-topic: '$topic' is not kebab-case" >&2
      exit 2
    fi
    if [ "$topic" = default ]; then
      echo "new-topic: 'default' is reserved for the root devShell" >&2
      exit 2
    fi

    root=$(git rev-parse --show-toplevel)
    dir=$root/notes/$topic
    if [ -e "$dir" ]; then
      echo "new-topic: notes/$topic already exists" >&2
      exit 1
    fi

    mkdir -p "$dir"
    cp -R "$root/templates/note/." "$dir/"
    git -C "$root" add "notes/$topic"
    echo "Created notes/$topic. To enter its shell, run: cd notes/$topic && direnv allow"
  '';
}
