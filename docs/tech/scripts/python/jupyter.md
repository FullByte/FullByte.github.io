---
date: 2023-12-28
modified: 2026-12-10
description: Install Jupyter Notebook and create notebooks programmatically, including a notebook that generates another notebook.
tags:
- Tech
- Scripting
---

# Jupyter Notebooks

[Jupyter Notebooks](https://jupyter.org/install) combine code, output and Markdown in `.ipynb` files, useful for teaching Python and demonstrating examples. View notebooks online with [nbviewer](https://nbviewer.org/) or open them in VS Code with its [Jupyter extension](https://marketplace.visualstudio.com/items?itemName=ms-toolsai.jupyter).

``` txt
                                 +%%%+
                                $$$$$$$
  +%+                           $$$$$$$
 $$$$$           ******          *%%%*
  *%*       ****************
        ************************
     ********              ********
   ***                            ***
  *                       _          *
  _  _   _  _ __   _   _ | |_  ___  _ _
 | || | | || '_ \ | | | || __|/ _ \| '_|
 | || |_| || |_) || |_| || |_ | __/| |
 | | \__,_|| .__/  \__, | \__|\___||_|
/_/        |_|     |___/
  *                                  *
   ***                            ***
     ********              ********
        ************************
            ****************
    +%%%+        ******
   $$$$$$$
   $$$$$$$
    *%%%*
```

## Install and Launch

``` sh
python -m pip install notebook
python -m notebook
```

`jupyter notebook` is another launch command when the environment's executable directory is on `PATH`. Select a kernel belonging to the environment with the packages your notebook uses; the server and kernel can run in different environments.

## Create a Notebook with Python

The [nbformat API](https://nbformat.readthedocs.io/en/latest/api.html) creates notebook files without starting a server. It is installed with Notebook, or separately with `python -m pip install nbformat`. This example follows the idea in [Fernando Perez's notebook-generation example](https://gist.github.com/fperez/9716279):

``` py
import nbformat as nbf

text = """# My first automatic Jupyter Notebook"""
code = """print("hello world")"""
nb = nbf.v4.new_notebook(cells=[
    nbf.v4.new_markdown_cell(text),
    nbf.v4.new_code_cell(code),
])
with open("helloworld.ipynb", "w", encoding="utf-8") as output:
    nbf.write(nb, output)
```

Writing a notebook does not execute its cells. Open it and run the code cell to print `hello world`.

## Create a Notebook That Generates Another Notebook

This script writes `AutomaticallyCreateAJupyterNotebook.ipynb`. Its code cell creates `Combinations.ipynb`, which demonstrates [`itertools.combinations`](https://docs.python.org/3/library/itertools.html#itertools.combinations):

``` py
import nbformat as nbf

inner_code = """from itertools import combinations
print([' '.join(pair) for pair in combinations("0xfab1", 2)])
"""
generator_code = f"""\
import nbformat as nbf

nb = nbf.v4.new_notebook(cells=[
    nbf.v4.new_markdown_cell("## Two-character combinations"),
    nbf.v4.new_code_cell({inner_code!r}),
])
with open("Combinations.ipynb", "w", encoding="utf-8") as output:
    nbf.write(nb, output)
"""

nb = nbf.v4.new_notebook(cells=[
    nbf.v4.new_markdown_cell(
        "# My first automatic Jupyter Notebook\n"
        "Run the next cell to create Combinations.ipynb."
    ),
    nbf.v4.new_code_cell(generator_code),
])
with open("AutomaticallyCreateAJupyterNotebook.ipynb", "w", encoding="utf-8") as output:
    nbf.write(nb, output)
```

`{inner_code!r}` inserts a properly quoted Python string, including its newlines, into the generated code. Run the outer notebook's code cell to create the inner notebook, then run the inner notebook's cell to print the 15 two-character combinations. This computes combinations, not factorials.
