"""
Patch to disable Japanese phonemizer import which causes MeCab issues
"""
import sys
from unittest.mock import MagicMock

# Mock MeCab before TTS tries to import it
sys.modules['MeCab'] = MagicMock()
sys.modules['mecab'] = MagicMock()

print("MeCab mock installed successfully")
