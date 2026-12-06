"""Build the final salary comparisons from the pinned source and M2 cleaning.

Run from any directory: python scripts/analyze_salaries.py
Outputs describe this compiled dataset, not a representative labor-market survey.
"""
from pathlib import Path
import hashlib
import json
import subprocess
import sys

import matplotlib
matplotlib.use("Agg")
import matplotlib.pyplot as plt
from matplotlib.ticker import FuncFormatter
import numpy as np
import pandas as pd

ROOT = Path(__file__).resolve().parents[1]
EXPECTED_SHA = "6ae7bc7bf724250cd8c977f86b620128318070a23cb0b17340e58d2321f7864e"


def summarize(frame, keys):
    result = frame.groupby(keys, dropna=False)["annual_salary_usd"].agg(
        n="size", median_salary_usd="median", mean_salary_usd="mean",
        p25_salary_usd=lambda x: x.quantile(.25),
        p75_salary_usd=lambda x: x.quantile(.75),
    ).reset_index()
    for col in result.select_dtypes(include="number").columns:
        if col != "n":
            result[col] = result[col].round(2)
    return result.sort_values(["median_salary_usd", keys[-1]], ascending=[False, True]).reset_index(drop=True)


def chart(frame, label, filename, highlight, height):
    # The axis starts at zero so the length of each bar has the same meaning.
    plt.rcParams.update({"font.family": "DejaVu Sans", "font.size": 11,
                         "axes.spines.top": False, "axes.spines.right": False,
                         "axes.spines.left": False})
    fig, ax = plt.subplots(figsize=(11, height))
    y = np.arange(len(frame))
    values = frame.median_salary_usd / 1000
    shades = ["#BC5360" if x == highlight else "#A1ABB7" for x in frame[label]]
    ax.barh(y, values, height=.64, color=shades)
    ax.set_yticks(y, [f"{r[label]}  (n={int(r['n'])})" for _, r in frame.iterrows()])
    ax.invert_yaxis()
    ax.set_xlim(0, max(values) * 1.19)
    ax.xaxis.set_major_formatter(FuncFormatter(lambda x, _: f"${x:,.0f}k"))
    ax.xaxis.grid(True, color="#E8EBEF", linewidth=.7)
    ax.set_axisbelow(True)
    ax.tick_params(axis="y", length=0, pad=9)
    ax.tick_params(axis="x", colors="#596575")
    ax.spines["bottom"].set_color("#CCD3DA")
    ax.set_xlabel("Median annual salary in USD", labelpad=9)
    for i, value in enumerate(values):
        ax.text(value + max(values) * .018, i, f"${value:,.1f}k".replace(".0k", "k"),
                va="center", fontsize=11, color="#1B293C")
    fig.tight_layout(pad=.9)
    for suffix in ["png", "svg", "pdf"]:
        fig.savefig(ROOT / "charts" / f"{filename}.{suffix}", dpi=220, bbox_inches="tight")
    plt.close(fig)


def main():
    source = ROOT / "raw/ai_jobs_market_2025_2026.csv"
    assert hashlib.sha256(source.read_bytes()).hexdigest() == EXPECTED_SHA, "Source version changed"
    # Re-run the submitted cleaning, rather than trusting an edited export.
    subprocess.run([sys.executable, str(ROOT / "scripts/clean_and_profile.py")], check=True,
                   stdout=subprocess.DEVNULL)
    clean = pd.read_csv(ROOT / "cleaned/ai_jobs_market_cleaned.csv")
    assert len(clean) == 1500 and clean.job_id.is_unique
    salary = clean.loc[clean.salary_range_consistent].copy()
    country = salary.loc[salary.country_is_specific].copy()
    us = country.loc[country.country_iso2.eq("US")].copy()
    assert (len(salary), len(country), len(us)) == (1212, 1155, 319)
    assert country.annual_salary_usd.between(country.salary_min_usd, country.salary_max_usd).all()
    assert not country.country_name.eq("Global").any()
    assert us.city.nunique() == 7 and country.country_iso2.nunique() == 13
    countries = summarize(country, ["country_iso2", "country_name"])
    cities = summarize(us, ["city"])
    analysis = ROOT / "analysis"
    analysis.mkdir(exist_ok=True)
    (ROOT / "charts").mkdir(exist_ok=True)
    country.to_csv(analysis / "salary_records_country_eligible.csv", index=False)
    countries.to_csv(analysis / "country_salary_summary.csv", index=False)
    cities.to_csv(analysis / "us_city_salary_summary.csv", index=False)
    all_country = clean.loc[clean.country_is_specific]
    all_us = all_country.loc[all_country.country_iso2.eq("US")]
    for base, filtered, keys, name in [
        (all_country, countries, ["country_iso2", "country_name"], "country_sensitivity"),
        (all_us, cities, ["city"], "us_city_sensitivity"),
    ]:
        full = summarize(base, keys)
        joined = full[keys + ["n", "median_salary_usd"]].merge(
            filtered[keys + ["n", "median_salary_usd"]], on=keys,
            suffixes=("_all", "_range_consistent"), validate="one_to_one")
        joined["excluded_n"] = joined.n_all - joined.n_range_consistent
        joined["excluded_pct"] = (100 * joined.excluded_n / joined.n_all).round(2)
        joined.to_csv(analysis / f"{name}.csv", index=False)
    country.groupby(["country_name", "job_title"]).size().reset_index(name="n").to_csv(
        analysis / "country_role_mix.csv", index=False)
    us.groupby(["city", "job_title"]).size().reset_index(name="n").to_csv(
        analysis / "us_city_role_mix.csv", index=False)
    summary = {
        "raw_rows": 1500, "cleaned_rows": len(clean), "salary_range_conflicts": 288,
        "salary_consistent_rows": len(salary), "physical_country_salary_rows": len(country),
        "global_excluded_after_salary_filter": len(salary) - len(country),
        "us_salary_rows": len(us), "country_count": 13, "us_city_count": 7,
        "source_period": "January 2025-March 2026", "currency": "USD per year",
        "country_top": countries.iloc[0].to_dict(), "city_top": cities.iloc[0].to_dict(),
        "city_bottom": cities.iloc[-1].to_dict(),
        "city_median_gap_usd": float(cities.iloc[0].median_salary_usd - cities.iloc[-1].median_salary_usd),
        "city_median_gap_pct_of_bottom": round(float(100 * (cities.iloc[0].median_salary_usd /
                                                          cities.iloc[-1].median_salary_usd - 1)), 2),
        "source_sha256": EXPECTED_SHA,
        "interpretation": "Descriptive, unadjusted comparisons of a compiled sample. No causal or representative market claim.",
        "database_execution": "See evidence/m3_postgresql_validation.json. Python itself does not connect to AWS."
    }
    (analysis / "analysis_summary.json").write_text(json.dumps(summary, indent=2), encoding="utf-8")
    chart(countries, "country_name", "01_country_salary_medians", "United States", 6.4)
    chart(cities, "city", "02_us_city_salary_medians", "New York", 4.3)
    print(countries.to_string(index=False))
    print(cities.to_string(index=False))
    print(json.dumps(summary, indent=2))


if __name__ == "__main__":
    main()
