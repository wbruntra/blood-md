---
title: Tour
tags: [markdown, sample]
---

# A tour of the formatting

This paragraph has **bold**, *italic*, ***both***, ~~struck~~ and `inline code`, plus a [web link](https://example.com), a [section link](#tables) and a [link to another file](other.md#second-part). It is long enough to wrap over a few lines, so the line spacing and the page width can be judged.  
This line follows a hard break. Accents and symbols: é ü ñ → ∑ 日本語 🎉

## Lists

- First
- Second, with a nested list
  - Nested one
  - Nested two
    1. Deep one
    2. Deep two
- Third

1. One
2. Two

- [x] Done
- [ ] Not done, with `code`

## Quotes and notes

> A quote with **bold** text.
>
> > And one inside it.

> [!WARNING]
> This is a warning, as on GitHub.

## Code

```python
def greet(name: str) -> str:
    # A comment
    return f"Hello, {name}!" if name else "Hello, a very long line that goes on and on until it has to wrap somewhere"
```

    Indented code

## Tables

| Name | Amount | What it is for |
|:-----|-------:|:--------------:|
| Apples | 12 | Eating |
| `code` | 1,300 | A **longer** cell with enough words in it that the column has to be made narrower than it would like |

---

### Pictures and HTML

![A generated gradient](gradient.png)

<p align="center">Some <b>HTML</b> text<br>on two lines</p>

![Not on this disk](https://example.com/a.png)

日本語の長い文章はスペースがなくても、行の終わりで正しく折り返されなければなりません。これは二つ目の文です。そして三つ目の文もここにあります。 Русский, Ελληνικά, 한국어, ไทย, हिन्दी.

✅ Done 🚀 fast ❤️ 👩‍💻 `code 🎉 日本`
