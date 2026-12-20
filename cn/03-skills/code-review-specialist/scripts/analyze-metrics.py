#!/usr/bin/env python3
import re
import sys


def analyze_code_metrics(code):
    """Analyze code for common metrics. — 分析代码的常用指标。"""

    # Count functions — 统计函数数量
    functions = len(re.findall(r"^def\s+\w+", code, re.MULTILINE))

    # Count classes — 统计类的数量
    classes = len(re.findall(r"^class\s+\w+", code, re.MULTILINE))

    # Average line length — 平均行长
    lines = code.split("\n")
    avg_length = sum(len(l) for l in lines) / len(lines) if lines else 0

    # Estimate complexity — 估算复杂度
    complexity = len(re.findall(r"\b(if|elif|else|for|while|and|or)\b", code))

    return {
        "functions": functions,
        "classes": classes,
        "avg_line_length": avg_length,
        "complexity_score": complexity,
    }


if __name__ == "__main__":
    with open(sys.argv[1]) as f:
        code = f.read()
    metrics = analyze_code_metrics(code)
    for key, value in metrics.items():
        print(f"{key}: {value:.2f}")
