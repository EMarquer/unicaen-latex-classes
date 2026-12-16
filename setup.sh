# Create the local texmf structure if it doesn't exist
mkdir -p ~/texmf/tex/latex

# Create a symlink to your package folder
ln -Ts $(realpath .) ~/texmf/tex/latex/mqr-unicaen

# Link for pandoc
ln -s $(realpath mqr-marquer.beamer) /usr/share/pandoc/data/templates/

# Update the TeX database
texhash ~/texmf
# or
mktexlsr ~/texmf