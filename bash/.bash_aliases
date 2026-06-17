for f in ~/.config/bash/aliases/*;
do
    source $f
done

[ -d ~/.config/secret_bash/aliases ] &&
for f in ~/.config/secret_bash/aliases/*; do
    source "$f"
done

