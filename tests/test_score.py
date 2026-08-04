from risk.score import score, Txn


def test_large_amount_scores_high():
    assert score(Txn(amount=200_000, country="US")) >= 50


def test_low_risk_is_low():
    assert score(Txn(amount=10, country="US")) < 20
