import json
from pathlib import Path


def parse_file(file: str) -> dict | list | None:

    path = Path(__file__).parent / file

    try:
        with open(path, "r", encoding="utf-8") as f:
            text = f.read()
    except FileNotFoundError:
        print("File not found")
        return

    if not text.strip():
        print("Empty file")
        return

    try:
        return json.loads(text)
    except json.JSONDecodeError:
        print("Incorrected input")
        return


def merge_by_year(data: dict) -> None:

    try:
        list1 = data["list1"]
        list2 = data["list2"]

        i = j = 0

        merged = {"list0": []}

        while i < len(list1) and j < len(list2):
            if list1[i]["year"] <= list2[j]["year"]:
                merged["list0"].append(list1[i])
                i += 1
            else:
                merged["list0"].append(list2[j])
                j += 1
        merged["list0"].extend(list1[i:])
        merged["list0"].extend(list2[j:])
        print(json.dumps(merged, indent=2))
    except (KeyError, TypeError):
        print("Incorrected input")
        return


def main():
    data = parse_file("input.txt")
    if data is not None:
        merge_by_year(data)


if __name__ == "__main__":
    main()
