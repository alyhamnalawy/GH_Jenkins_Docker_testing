import unittest

from text_utils import count_words, reverse
#commnent for jenkins trigger

class TestTextUtils(unittest.TestCase):
    def test_count_words(self):
        self.assertEqual(count_words("learning jenkins step by step"), 5)

    def test_reverse(self):
        self.assertEqual(reverse("abc"), "cba")


if __name__ == "__main__":
    unittest.main()
