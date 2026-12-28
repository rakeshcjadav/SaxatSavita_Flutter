#!/usr/bin/env python3
"""Build one calendar month of fill-in-the-blank daily quiz packs.

Each day is five questions, one from each book part. The prompt is a
sentence from that kiran with one blank marked ______. Four options can
fill the blank; only the kiran wording is marked correct. Distractors
keep the same grammatical shape as the marked answer.

  python3 scripts/build_daily_quiz_blanks.py --month 2027-01
  python3 scripts/build_daily_quiz_blanks.py --month 2027-01 --force

Does nothing when that month folder already has every day, unless --force.
"""

from __future__ import annotations

import argparse
import calendar
import hashlib
import json
import re
import sys
from pathlib import Path

SCRIPTS = Path(__file__).resolve().parent
if str(SCRIPTS) not in sys.path:
    sys.path.insert(0, str(SCRIPTS))

from kiran_quiz_bank import iter_kirans, kiran_meta, strip_html  # noqa: E402
from local_kiran_quiz import _clean  # noqa: E402
from quiz_option_distinctness import (  # noqa: E402
    option_set_is_distinct,
    options_too_similar,
)

QUIZ_DIR = SCRIPTS / "daily_quizzes"
BLANK = "______"
PROMPT_MIN = 16
PROMPT_MAX = 88
ANSWER_MIN = 5
ANSWER_MAX = 36
EXPLAIN_MAX = 230
PARTICLES = {
    "અને", "પણ", "કે", "તો", "ને", "એટલે", "માટે", "વિના", "થી", "અથવા",
    "તથા", "તેમજ", "છે", "છો", "છું", "એ", "આ", "તે", "જ", "ઈ", "એમ",
    "તેમ", "પછી", "જે", "જેમ", "હોય", "થાય", "કરે", "કરી", "કરવું",
    "નહીં", "નથી", "ન", "એક", "બે", "એને", "એના", "એની", "એનું",
}
COMMON = {
    "ભગવાન", "સ્વરૂપ", "ભક્ત", "કલ્યાણ", "જ્ઞાન", "માયા", "ધર્મ", "સત્સંગ",
    "આત્મા", "મન", "વાત", "સુખ",
}
SKIP_SENT = re.compile(
    r"(વિરાજમાન|પધાર્યા|સભા બેઠી|સભા ભરાઈ|સંવત્|તા\.|વાંચ્યું|વાંચતા|"
    r"બોલ્યા|સ્વામીએ|પ્રશ્ન|\||॥|\(|\)|[0-9૦-૯]|"
    r"ક્યું|કોણ|શું|કેમ|કેવી|કેવો|કેવું|કઈ|કયાં|કેટલ)"
)
TEACH = re.compile(r"(છે|કહેવાય|ગણાય|કરવું|કરવો|કરવી|જોઈએ|જોઇએ|થાય|રાખવો|રાખવા)")
VERB_END = (
    "કહેવાય", "ગણાય", "થાય", "કરે", "જાય", "પડે", "રહે", "આવે", "થાયે",
    "કરે છે", "થાય છે", "જાય છે", "રહે છે", "આવે છે", "પડે છે",
)
INF_END = ("વું", "વો", "વી", "વા", "વાં")
GEN_END = ("નો", "ની", "નું", "ના", "ને")
CONSONANTS = {
    "ક": "k", "ખ": "kh", "ગ": "g", "ઘ": "gh", "ઙ": "n",
    "ચ": "ch", "છ": "chh", "જ": "j", "ઝ": "jh", "ઞ": "n",
    "ટ": "t", "ઠ": "th", "ડ": "d", "ઢ": "dh", "ણ": "n",
    "ત": "t", "થ": "th", "દ": "d", "ધ": "dh", "ન": "n",
    "પ": "p", "ફ": "ph", "બ": "b", "ભ": "bh", "મ": "m",
    "ય": "y", "ર": "r", "લ": "l", "વ": "v", "ળ": "l",
    "શ": "sh", "ષ": "sh", "સ": "s", "હ": "h",
}


def _parse_month(value: str) -> tuple[int, int]:
    parts = value.split("-")
    if len(parts) != 2:
        raise argparse.ArgumentTypeError("expected YYYY-MM")
    year, month = int(parts[0]), int(parts[1])
    if year < 1 or not 1 <= month <= 12:
        raise argparse.ArgumentTypeError("expected YYYY-MM")
    return year, month


def _used_kirans(skip_month: str | None = None) -> dict[tuple[int, int], str]:
    used: dict[tuple[int, int], str] = {}
    for path in sorted(QUIZ_DIR.glob("20*/*.json")):
        month = path.parent.name
        if skip_month and month == skip_month:
            continue
        payload = json.loads(path.read_text(encoding="utf-8"))
        for question in payload.get("questions") or []:
            part = question.get("part")
            index = question.get("kiranIndex")
            if isinstance(part, int) and isinstance(index, int):
                used.setdefault((part, index), month)
    return used


def _used_answers(skip_month: str | None = None) -> dict[tuple[int, int], list[str]]:
    answers: dict[tuple[int, int], list[str]] = {}
    for path in sorted(QUIZ_DIR.glob("20*/*.json")):
        if skip_month and path.parent.name == skip_month:
            continue
        payload = json.loads(path.read_text(encoding="utf-8"))
        for question in payload.get("questions") or []:
            part = question.get("part")
            index = question.get("kiranIndex")
            options = question.get("options") or []
            correct = question.get("correctIndex")
            if (
                isinstance(part, int)
                and isinstance(index, int)
                and isinstance(correct, int)
                and 0 <= correct < len(options)
            ):
                answers.setdefault((part, index), []).append(str(options[correct]))
    return answers


def _used_prompts(skip_month: str | None = None) -> set[str]:
    prompts: set[str] = set()
    for path in QUIZ_DIR.glob("20*/*.json"):
        if skip_month and path.parent.name == skip_month:
            continue
        payload = json.loads(path.read_text(encoding="utf-8"))
        for question in payload.get("questions") or []:
            prompt = str(question.get("prompt") or "").strip()
            if prompt:
                prompts.add(prompt)
    return prompts


def _tokens(text: str) -> set[str]:
    words = set()
    for raw in re.sub(r"[^\u0A80-\u0AFF]+", " ", text).split():
        word = re.sub(r"(નું|નો|ની|ના|ને|માં|થી|એ)$", "", raw)
        if len(word) >= 3 and word not in PARTICLES:
            words.add(word)
    return words


def _slug(text: str) -> str:
    parts: list[str] = []
    for word in text.split():
        letters: list[str] = []
        for char in word:
            mapped = CONSONANTS.get(char)
            if mapped:
                letters.append(mapped)
        if letters:
            parts.append("".join(letters))
        if len(parts) == 4:
            break
    slug = "-".join(parts)
    slug = re.sub(r"[^a-z0-9-]", "", slug)[:40].strip("-")
    return slug or "kiran"


def _shape(answer: str) -> str:
    last = answer.split()[-1]
    if last == "છે" or any(last.endswith(item) or last == item for item in VERB_END):
        return "verb"
    if any(last.endswith(item) for item in INF_END):
        return "infinitive"
    if any(last.endswith(item) for item in GEN_END):
        return "genitive"
    return "phrase"


def _contentful(answer: str) -> bool:
    words = answer.split()
    if not words or len(answer) < ANSWER_MIN or len(answer) > ANSWER_MAX:
        return False
    if any(mark in answer for mark in "()[]0123456789૦૧૨૩૪૫૬૭૮૯,|"):
        return False
    if words[0] in {"અને", "પણ", "કે", "તો", "ને", "છે", "પછી"}:
        return False
    if words[-1] in {"અને", "પણ", "કે", "તો", "ને"}:
        return False
    if all(word in PARTICLES or word in COMMON for word in words):
        return False
    return True


def _clean_prompt(prompt: str) -> bool:
    if prompt.count(BLANK) != 1:
        return False
    if not (PROMPT_MIN <= len(prompt) <= PROMPT_MAX):
        return False
    if SKIP_SENT.search(prompt.replace(BLANK, " ")):
        return False
    if f"છે {BLANK} છે" in prompt or prompt.startswith(("ને ", "અને ", "પછી ")):
        return False
    if prompt.endswith(" કે") or "?" in prompt:
        return False
    return True


def _sentences(content: str) -> list[str]:
    at = content.find("વાત કરી")
    body = content[at:] if at >= 0 else content
    found: list[str] = []
    for raw in re.split(r"[.?!;।]+", body):
        sentence = _clean(raw)
        sentence = re.sub(r"^વાત કરી જે\s*", "", sentence).strip()
        sentence = re.sub(r"^\([^)]*\)\s*", "", sentence).strip()
        if not (24 <= len(sentence) <= 96):
            continue
        if SKIP_SENT.search(sentence) or "?" in sentence:
            continue
        if not TEACH.search(sentence):
            continue
        if sentence.count(" ") < 4:
            continue
        if sentence.endswith(" કે") or sentence.startswith(("ને ", "અને ")):
            continue
        found.append(sentence)
    return found


def _add_blank(
    found: list[tuple[int, str, str, str]],
    prompt: str,
    answer: str,
    sentence: str,
    rank: int,
    moral_tokens: set[str],
) -> None:
    prompt = re.sub(r"\s+", " ", prompt).strip()
    answer = answer.strip(" ,")
    if not _clean_prompt(prompt) or not _contentful(answer) or answer in prompt:
        return
    filled = prompt.replace(BLANK, answer)
    if filled not in sentence:
        return
    # Prefer a short, readable blank over a long trailing clause.
    length_bonus = 3 if len(answer.split()) <= 3 else 0
    overlap = len(_tokens(answer + " " + prompt) & moral_tokens)
    found.append((rank + overlap + length_bonus, prompt, answer, sentence))


def _blanks(sentence: str, moral_tokens: set[str]) -> list[tuple[int, str, str, str]]:
    words = sentence.split()
    found: list[tuple[int, str, str, str]] = []
    match = re.search(r"^(.*)\s+(છે|કહેવાય|ગણાય)$", sentence)
    if match:
        head = match.group(1).strip()
        tail = match.group(2)
        head_words = head.split()
        for count in (2, 3, 1, 4):
            if len(head_words) > count + 1:
                answer = " ".join(head_words[-count:])
                prompt = f"{' '.join(head_words[:-count])} {BLANK} {tail}"
                _add_blank(
                    found,
                    prompt,
                    answer,
                    sentence,
                    7 if count <= 3 else 4,
                    moral_tokens,
                )
    if " તો " in sentence:
        left, right = sentence.rsplit(" તો ", 1)
        right = right.strip()
        if 2 <= len(right.split()) <= 5 and len(left) >= 12:
            _add_blank(found, f"{left} તો {BLANK}", right, sentence, 5, moral_tokens)
    if " ત્યારે " in sentence:
        left, right = sentence.rsplit(" ત્યારે ", 1)
        right = right.strip()
        if 2 <= len(right.split()) <= 5 and len(left) >= 12:
            _add_blank(found, f"{left} ત્યારે {BLANK}", right, sentence, 5, moral_tokens)
    for count in (2, 3, 1):
        for start in range(1, len(words) - count):
            span = words[start : start + count]
            if any(word in PARTICLES for word in span):
                continue
            answer = " ".join(span)
            if not (_tokens(answer) & moral_tokens):
                continue
            prompt = " ".join(words[:start] + [BLANK] + words[start + count :])
            _add_blank(found, prompt, answer, sentence, 6 if count > 1 else 3, moral_tokens)
    found.sort(reverse=True)
    return found


def _load_sources() -> list[dict]:
    sources = []
    for part, index, path in iter_kirans():
        meta = kiran_meta(path)
        data = meta["data"]
        main = data.get("main") or {}
        extra = data.get("meta") or {}
        content = _clean(strip_html(main.get("content") or ""))
        moral = _clean(extra.get("moral") or "")
        summary = " ".join(_clean(item) for item in (extra.get("summary") or []))
        sources.append(
            {
                "part": part,
                "index": index,
                "title": _clean(main.get("title") or ""),
                "content": content,
                "moral": moral,
                "summary": summary,
                "moral_tokens": _tokens(f"{moral} {summary}"),
                "sentences": _sentences(content),
            }
        )
    return sources


def _repeats_old_answer(sentence: str, old_answers: list[str]) -> bool:
    compact = re.sub(r"\s+", "", sentence)
    for answer in old_answers:
        key = re.sub(r"\s+", "", answer)
        if len(key) >= 12 and key in compact:
            return True
    return False


def _candidates(
    source: dict,
    used_prompts: set[str],
    old_answers: list[str],
) -> list[tuple[int, str, str, str]]:
    ranked: list[tuple[int, str, str, str]] = []
    seen: set[str] = set()
    for sentence in source["sentences"]:
        if _repeats_old_answer(sentence, old_answers):
            continue
        overlap = len(_tokens(sentence) & source["moral_tokens"])
        if overlap < 2:
            continue
        for score, prompt, answer, source_sentence in _blanks(
            sentence, source["moral_tokens"]
        ):
            if prompt in used_prompts or prompt in seen:
                continue
            if source_sentence not in source["content"]:
                continue
            seen.add(prompt)
            ranked.append((overlap + score, prompt, answer, source_sentence))
    ranked.sort(reverse=True)
    return ranked


def _lexicon(sources: list[dict]) -> list[str]:
    words: set[str] = set()
    for source in sources:
        for token in _tokens(source["content"]):
            if len(token) >= 4 and token not in COMMON:
                words.add(token)
    return sorted(words)


def _swap_distractors(correct: str, lexicon: list[str], source_text: str) -> list[str]:
    words = correct.split()
    found: list[str] = []
    for index, word in enumerate(words):
        stem = re.sub(r"(નું|નો|ની|ના|ને|માં|થી|એ)$", "", word)
        if len(stem) < 4 or word in PARTICLES:
            continue
        for other in lexicon:
            if other == stem or other == word:
                continue
            if abs(len(other) - len(stem)) > 4:
                continue
            replacement = other + word[len(stem) :] if word.startswith(stem) else other
            candidate_words = list(words)
            candidate_words[index] = replacement
            candidate = " ".join(candidate_words)
            if candidate == correct or candidate in source_text:
                continue
            if _shape(candidate) != _shape(correct):
                continue
            if not _contentful(candidate):
                continue
            found.append(candidate)
            if len(found) >= 24:
                return found
    return found


def _pick_distractors(
    correct: str,
    prompt: str,
    source_text: str,
    pools: dict[str, list[str]],
    lexicon: list[str],
    salt: str,
) -> list[str]:
    want_shape = _shape(correct)
    want_words = len(correct.split())
    chosen: list[str] = []

    def accept(item: str) -> bool:
        if item == correct or item in chosen:
            return False
        if item in prompt or item in source_text:
            return False
        if not _contentful(item):
            return False
        if _shape(item) != want_shape:
            return False
        if abs(len(item.split()) - want_words) > 1:
            return False
        if abs(len(item) - len(correct)) > 18:
            return False
        if options_too_similar(item, correct):
            return False
        if any(options_too_similar(item, prev) for prev in chosen):
            return False
        filled = prompt.replace(BLANK, item)
        if filled in source_text:
            return False
        return True

    def take(pool: list[str]) -> None:
        if not pool or len(chosen) >= 3:
            return
        start = int(hashlib.sha1(salt.encode("utf-8")).hexdigest()[:8], 16)
        ordered = pool[start % len(pool) :] + pool[: start % len(pool)]
        ordered = sorted(ordered, key=lambda item: abs(len(item) - len(correct)))
        for item in ordered:
            if len(chosen) >= 3:
                return
            if accept(item):
                chosen.append(item)

    take(pools.get(want_shape) or [])
    take(_swap_distractors(correct, lexicon, source_text))
    take(pools.get("phrase") or [])
    return chosen


def _explanation(sentence: str, answer: str) -> str:
    text = _clean(sentence)
    if answer not in text:
        text = f"{answer}. {text}".strip()
    if len(text) <= EXPLAIN_MAX:
        return text
    at = text.find(answer)
    start = 0 if at < 0 else max(0, at - 40)
    return text[start : start + EXPLAIN_MAX].strip(" .") or answer


def _compose(
    source: dict,
    prompt: str,
    correct: str,
    sentence: str,
    pools: dict[str, list[str]],
    lexicon: list[str],
    date_id: str,
) -> dict | None:
    distractors = _pick_distractors(
        correct,
        prompt,
        source["content"],
        pools,
        lexicon,
        f"{date_id}-{source['part']}-{source['index']}",
    )
    if len(distractors) < 3:
        return None
    ordered = [correct, *distractors[:3]]
    shift = int(hashlib.sha1(f"{date_id}-{source['index']}".encode()).hexdigest()[:2], 16) % 4
    options = ordered[shift:] + ordered[:shift]
    if not option_set_is_distinct(options):
        return None
    if any(option in prompt for option in options):
        return None
    filled = prompt.replace(BLANK, correct)
    if filled not in source["content"] and sentence not in source["content"]:
        return None
    return {
        "id": f"dq-{date_id}-p{source['part']}-{source['index']}-{_slug(correct)}",
        "prompt": prompt,
        "options": options,
        "correctIndex": options.index(correct),
        "explanation": _explanation(sentence, correct),
        "part": source["part"],
        "kiranIndex": source["index"],
    }


def _answer_pools(sources: list[dict]) -> dict[str, list[str]]:
    pools: dict[str, list[str]] = {
        "verb": [],
        "infinitive": [],
        "genitive": [],
        "phrase": [],
    }
    seen: set[str] = set()
    for source in sources:
        for sentence in source["sentences"]:
            for _score, _prompt, answer, _source in _blanks(sentence, source["moral_tokens"]):
                if answer in seen or not _contentful(answer):
                    continue
                seen.add(answer)
                pools[_shape(answer)].append(answer)
    return pools


def build_month(year: int, month: int, force: bool) -> int:
    days = calendar.monthrange(year, month)[1]
    folder = QUIZ_DIR / f"{year:04d}-{month:02d}"
    existing = list(folder.glob("*.json")) if folder.exists() else []
    if len(existing) >= days and not force:
        print(f"{folder.name} already has {len(existing)} day file(s); leaving them")
        return 0

    month_name = f"{year:04d}-{month:02d}"
    used = _used_kirans(month_name)
    used_answers = _used_answers(month_name)
    used_prompts = _used_prompts(month_name)
    sources = _load_sources()
    pools = _answer_pools(sources)
    lexicon = _lexicon(sources)

    by_part: dict[int, list[dict]] = {part: [] for part in range(1, 6)}
    for source in sources:
        by_part[source["part"]].append(source)

    chosen: dict[int, list[tuple[dict, str, str, str]]] = {}
    for part, group in by_part.items():
        def sort_key(item: dict, part: int = part) -> tuple:
            month_used = used.get((part, item["index"]))
            if month_used is None:
                rank = 0
            elif month_used < month_name:
                rank = 1
            else:
                rank = 2
            return (rank, item["index"])

        group = sorted(group, key=sort_key)
        built: list[tuple[dict, str, str, str]] = []
        fresh = 0
        for source in group:
            picked = None
            for _score, prompt, answer, sentence in _candidates(
                source,
                used_prompts,
                used_answers.get((part, source["index"]), []),
            ):
                question = _compose(
                    source, prompt, answer, sentence, pools, lexicon, "probe"
                )
                if question:
                    picked = (source, prompt, answer, sentence)
                    break
            if not picked:
                continue
            built.append(picked)
            used_prompts.add(picked[1])
            if used.get((part, source["index"])) is None:
                fresh += 1
            if len(built) == days:
                break
        print(f"  part {part}: {fresh} new kirans, {len(built) - fresh} earlier")
        if len(built) < days:
            print(
                f"part {part} produced {len(built)} questions, need {days}",
                file=sys.stderr,
            )
            return 1
        chosen[part] = built

    folder.mkdir(parents=True, exist_ok=True)
    for day in range(1, days + 1):
        date_id = f"{year:04d}-{month:02d}-{day:02d}"
        questions = []
        for part in range(1, 6):
            source, prompt, answer, sentence = chosen[part][day - 1]
            question = _compose(
                source, prompt, answer, sentence, pools, lexicon, date_id
            )
            if question is None:
                print(
                    f"failed {date_id} part {part} kiran {source['index']}",
                    file=sys.stderr,
                )
                return 1
            questions.append(question)
        payload = {"id": date_id, "questions": questions}
        path = folder / f"{day:02d}.json"
        path.write_text(
            json.dumps(payload, ensure_ascii=False, indent=2) + "\n",
            encoding="utf-8",
        )
    print(f"wrote {days} packs to {folder.relative_to(SCRIPTS.parent)}")
    return 0


def main() -> int:
    parser = argparse.ArgumentParser(
        description="Build a month of fill-in-the-blank daily quiz packs"
    )
    parser.add_argument("--month", type=_parse_month, required=True)
    parser.add_argument("--force", action="store_true")
    args = parser.parse_args()
    year, month = args.month
    return build_month(year, month, args.force)


if __name__ == "__main__":
    raise SystemExit(main())
