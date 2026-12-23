set -e
V="antonadeyang2"; VE="206367601+antonadeyang2@users.noreply.github.com"
git config user.name "$V"; git config user.email "$VE"
git checkout -q -b s1 origin/main
printf 'one\n' > s1.txt; git add s1.txt; git commit -q -m "Add s1.txt"
git checkout -q -b s2
printf 'two\n' > s2.txt; git add s2.txt; git commit -q -m "Add s2.txt"
git push -q origin s1 s2
git checkout -q -B main origin/main
printf 'k1\n' > k1.txt; git add k1.txt; git commit -q -m "Tidy k1" -m "Fixes antonadeyang2/r2-prs#8"
printf 'k2\n' > k2.txt; git add k2.txt; git commit -q -m "Tidy k2" -m "Fixes antonadeyang2/l2-priv#7"
git push -q origin main
git log --all --format='%H %an %ae %cn %G? %s' | head -20
