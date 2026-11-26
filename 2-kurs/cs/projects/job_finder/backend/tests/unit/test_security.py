import pytest

from app.core.exceptions import UnauthorizedError
from app.core.security import (
    create_access_token,
    decode_access_token,
    hash_password,
    verify_password,
)


def test_hash_is_not_plaintext_and_verifies():
    hashed = hash_password("secret1")
    assert hashed != "secret1"
    assert verify_password("secret1", hashed)


def test_wrong_password_rejected():
    assert not verify_password("nope", hash_password("secret1"))


def test_invalid_hash_returns_false():
    assert not verify_password("x", "not-a-hash")


def test_token_roundtrip():
    payload = decode_access_token(create_access_token(7, "candidate"))
    assert payload["sub"] == "7"
    assert payload["role"] == "candidate"


def test_garbage_token_raises():
    with pytest.raises(UnauthorizedError):
        decode_access_token("garbage")
