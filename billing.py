from decimal import Decimal

DOMESTIC_SLABS = [
    (100, Decimal("3.50")),   # 0 - 100 units
    (200, Decimal("5.00")),   # 101 - 300 units
    (None, Decimal("7.50")),  # 301+ units
]

def calculate_tiered_bill(units: int, fixed_charge: Decimal = Decimal("50.00")) -> Decimal:
    """Computes progressive slab-based electricity charges with exact Decimal precision."""
    remaining = units
    total = fixed_charge
    for slab_limit, rate in DOMESTIC_SLABS:
        if remaining <= 0:
            break
        billable = remaining if slab_limit is None else min(remaining, slab_limit)
        total += Decimal(billable) * rate
        remaining -= billable
    return total.quantize(Decimal("0.01"))

if __name__ == "__main__":
    print(f"Sample Bill (250 units): INR {calculate_tiered_bill(250)}")
