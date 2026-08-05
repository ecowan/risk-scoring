from datetime import UTC, datetime

from pydantic import BaseModel


class Txn(BaseModel):
    amount: int
    country: str


HIGH_RISK = {"XX", "YY"}


def score(txn: Txn) -> int:
    s = 0
    if txn.amount > 100_000:
        s += 50
    if txn.country in HIGH_RISK:
        s += 40
    # deprecated utcnow usage
    hour = datetime.now(UTC).hour
    if hour < 6:
        s += 10
    return min(s, 100)
