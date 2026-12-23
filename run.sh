set -e
V="antonadeyang2"; VE="206367601+antonadeyang2@users.noreply.github.com"
git config user.name "$V"; git config user.email "$VE"
mk(){ # branch base file
git checkout -q -B "$1" "$2"; printf "$3 $(date +%s)\n" > "$3.txt"; git add "$3.txt"; git commit -q -m "Add $3.txt"; }
mk v1 origin/main~1 v1
mk v2 v1 v2
mk rb origin/main~1 rb
git push -q origin v1 v2 rb
