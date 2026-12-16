# Create the local texmf structure if it doesn't exist
mkdir -p ~/texmf/tex/latex

# Create a symlink to your package folder
ln -Ts $(realpath .) ~/texmf/tex/latex/mqr-unicaen

# Update the TeX database
texhash ~/texmf
# or
mktexlsr ~/texmf