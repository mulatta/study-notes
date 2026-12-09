{
  runCommand,
  git,
  new-topic,
}:
runCommand "new-topic-test"
  {
    nativeBuildInputs = [
      git
      new-topic
    ];
  }
  ''
    export HOME=$TMPDIR
    repo=$TMPDIR/repo
    mkdir -p $repo/templates
    cp -R ${../../templates/note} $repo/templates/note
    chmod -R u+w $repo
    cd $repo
    git init -q
    git add -A

    new-topic logic-bio
    for f in .envrc shell.nix CONTEXT.md plan.md sources.md; do
      test -f notes/logic-bio/$f
      git ls-files --error-unmatch notes/logic-bio/$f >/dev/null
    done

    cd notes/logic-bio
    new-topic set-theory
    test -f $repo/notes/set-theory/CONTEXT.md
    cd $repo

    for bad in default Logic logic_bio -logic logic- "logic bio" logic-bio ""; do
      if new-topic "$bad" 2>/dev/null; then
        echo "accepted '$bad'" >&2
        exit 1
      fi
    done
    if new-topic 2>/dev/null; then
      echo "accepted no argument" >&2
      exit 1
    fi

    touch $out
  ''
