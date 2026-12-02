"""Quick data quality and descriptive summary — Northgate Research.

Usage: python clean_and_describe.py data.xlsx [--id respondent_id]
Writes <name>_quality.xlsx next to the input file.
"""
import argparse
import re
from pathlib import Path

import pandas as pd


def clean_names(df: pd.DataFrame) -> pd.DataFrame:
    df.columns = [re.sub(r"[^0-9a-z]+", "_", str(c).strip().lower()).strip("_") for c in df.columns]
    return df


def load(path: Path) -> pd.DataFrame:
    ext = path.suffix.lower()
    if ext == ".csv":
        return pd.read_csv(path)
    if ext in (".xlsx", ".xls"):
        return pd.read_excel(path)
    if ext == ".sav":
        return pd.read_spss(path)
    if ext == ".dta":
        return pd.read_stata(path)
    raise ValueError(f"Unsupported file type: {ext}")


def main() -> None:
    ap = argparse.ArgumentParser()
    ap.add_argument("path")
    ap.add_argument("--id", default=None)
    a = ap.parse_args()
    p = Path(a.path)
    df = clean_names(load(p))

    missing = (df.isna().mean() * 100).round(1).rename("pct_missing").sort_values(ascending=False)
    dups = df[a.id].duplicated().sum() if a.id else df.duplicated().sum()
    numeric = df.describe().T
    categorical = {c: df[c].value_counts(dropna=False) for c in df.select_dtypes("object").columns}

    out = p.with_name(p.stem + "_quality.xlsx")
    with pd.ExcelWriter(out) as w:
        pd.DataFrame({"rows": [len(df)], "columns": [df.shape[1]], "duplicates": [dups]}).to_excel(w, sheet_name="overview", index=False)
        missing.to_excel(w, sheet_name="missingness")
        numeric.to_excel(w, sheet_name="numeric")
        for c, vc in list(categorical.items())[:50]:
            vc.to_frame("n").to_excel(w, sheet_name=c[:31])
    print(f"Rows {len(df)}, cols {df.shape[1]}, duplicates {dups}. Report: {out}")


if __name__ == "__main__":
    main()
