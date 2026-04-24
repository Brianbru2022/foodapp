import re


STOP_WORDS = {
    "a",
    "an",
    "and",
    "the",
    "with",
    "of",
    "large",
    "small",
    "medium",
    "cup",
    "cups",
    "slice",
    "slices",
}


def normalise_text(text: str) -> str:
    value = text.strip().lower()
    value = value.replace("&", " and ")
    value = re.sub(r"[^a-z0-9\s]", " ", value)
    value = re.sub(r"\s+", " ", value).strip()
    return value


def tokenize(text: str) -> list[str]:
    return [token for token in normalise_text(text).split() if token and token not in STOP_WORDS]
