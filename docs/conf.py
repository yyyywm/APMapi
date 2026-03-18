# Configuration file for the Sphinx documentation builder.

import os
import sys

# -- Path setup --------------------------------------------------------------

sys.path.insert(0, os.path.abspath('.'))

# -- Project information -----------------------------------------------------

project = 'ArduPilot API Reference'
copyright = '2026, ArduPilot'
author = 'ArduPilot'

# -- General configuration ---------------------------------------------------

extensions = [
    'breathe',
    'sphinx.ext.autodoc',
    'sphinx.ext.viewcode',
]

exclude_patterns = ['_build', 'Thumbs.db', '.DS_Store']

# -- Options for HTML output -------------------------------------------------

html_theme = 'sphinxawesome_theme'
html_static_path = ['_static']
html_css_files = ['custom.css']

# sphinxawesome-theme options - configure for better navigation
html_theme_options = {
}

# Table of contents options
toc_options = {
    'maxdepth': 4,
    'titles_only': False,
}

# -- Breathe configuration ---------------------------------------------------

xml_path = os.path.join(os.path.dirname(__file__), '..', 'build', 'output-xml')

breathe_projects = {
    'ArduPilot': xml_path
}
breathe_default_project = 'ArduPilot'
breathe_default_domain = 'cpp'

# 更详细的输出
breathe_domain_by_extension = {
    'h': 'cpp',
    'cpp': 'cpp',
    'c': 'c',
}

# -- Autodoc configuration --------------------------------------------------

autodoc_default_options = {
    'members': True,
    'undoc-members': True,
    'show-inheritance': True,
}
