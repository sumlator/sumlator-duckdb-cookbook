#!/usr/bin/env python3
"""
Execute every .sql recipe in queries/ live against Sumlator's CC BY 4.0
Parquet datasets over HTTPS via DuckDB httpfs and verify non-empty output.

Usage:
    python scripts/run_all.py
"""
import glob
import os
import sys
import time
import duckdb


def split_statements(sql_text: str) -> list[str]:
    stmts = []
    cur = []
    for line in sql_text.splitlines():
        stripped = line.strip()
        if not stripped or stripped.startswith("--"):
            continue
        cur.append(line)
        if stripped.endswith(";"):
            stmts.append("\n".join(cur).strip())
            cur = []
    if cur:
        tail = "\n".join(cur).strip()
        if tail:
            stmts.append(tail)
    return stmts


def main() -> int:
    root = os.path.dirname(os.path.dirname(os.path.abspath(__file__)))
    sql_files = sorted(glob.glob(os.path.join(root, "queries", "*.sql")))
    if not sql_files:
        print("ERROR: No .sql files found in queries/", file=sys.stderr)
        return 1

    con = duckdb.connect()
    total_selects = 0
    failed = 0

    for path in sql_files:
        name = os.path.basename(path)
        t0 = time.perf_counter()
        with open(path, encoding="utf-8") as f:
            stmts = split_statements(f.read())
        select_idx = 0
        print(f"\n=== {name} ===")
        for stmt in stmts:
            upper = stmt.lstrip().upper()
            if upper.startswith(("INSTALL ", "LOAD ")):
                con.execute(stmt)
                continue
            select_idx += 1
            total_selects += 1
            try:
                rel = con.execute(stmt)
                cols = [d[0] for d in rel.description]
                rows = rel.fetchall()
                print(f"  [Q{select_idx}] OK — {len(rows)} rows | cols={cols[:6]}")
                if len(rows) == 0:
                    print(f"  [Q{select_idx}] FAIL — returned 0 rows!", file=sys.stderr)
                    failed += 1
                else:
                    for sample in rows[:3]:
                        print(f"       {sample}")
            except Exception as exc:
                print(f"  [Q{select_idx}] ERROR: {exc}", file=sys.stderr)
                failed += 1
        dt = time.perf_counter() - t0
        print(f"  Completed {name} in {dt:.2f}s")

    print(f"\nSUMMARY: {len(sql_files)} files, {total_selects} SELECT queries, {failed} failures.")
    return 1 if failed else 0


if __name__ == "__main__":
    sys.exit(main())
