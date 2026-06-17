for f in ~/.config/bash/aliases/*;
do
    source $f
done

[ -d ~/.config/secret_bash/aliases ] &&
for f in ~/.config/bash/secret-aliases/*; do
    source "$f"
done

