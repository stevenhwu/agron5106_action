# pytest test_a5_q1_basic.py
import pytest

import a5_q1


def test_f_to_c_1():
    actual = a5_q1.convert_f_to_c(32)
    expected = 0
    assert actual == expected


def test_f_to_c_2():
    actual = a5_q1.convert_f_to_others("C", 32)
    expected = 0
    assert actual == expected


def test_f_to_c_3():
    actual = a5_q1.a5_q1("F", "C", 32)
    expected = 0
    assert actual == expected


# def test_template():
#     actual = a5_q1.a5_q1(None, None, None)
#     expected = 0
#     assert actual == expected
