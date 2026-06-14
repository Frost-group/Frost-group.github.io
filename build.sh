for i #in contact.md group.md index.md publications.md teaching.md blog/2022-05-27-archer2-carbon-cost.md  blog/index.md #*.md
do
    echo "Pandoc'ing ${i}..."
    pandoc ${i} -o ${i%.md}.html --standalone --css style.css \
      --include-before-body=./scripts/header.html \
      --include-after-body=./scripts/footer.html
done

