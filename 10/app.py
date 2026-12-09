from pathlib import Path
from shutil import copyfile

destination = Path("/home/otherfiledir/text.txt")
copyfile("/home/filedir/text.txt", destination)
print("Saved:", destination)
