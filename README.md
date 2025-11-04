# ccd

[![GitHub License](https://img.shields.io/github/license/benediktclaus/ccd?style=flat-square)](LICENSE)
[![GitHub Release](https://img.shields.io/github/v/release/benediktclaus/ccd?style=flat-square)](https://github.com/benediktclaus/ccd/releases)
[![GitHub last commit](https://img.shields.io/github/last-commit/benediktclaus/ccd?style=flat-square)](https://github.com/benediktclaus/ccd/commits/main)

A `typst` package to generate Cognitive Conceptualization Diagrams (CCDs) for Cognitive Behavior Therapy (CBT), based on the models by Judith S. Beck.

This package provides functions for both **problem-based** (`pb-ccd`) and **strengths-based** (`sb-ccd`) diagrams, which are essential tools for therapists, students, and supervisors in CBT.

## Preview

The package generates standardized, professional diagrams ready for clinical use.

| Problem-Based CCD (`pb-ccd`) | Strengths-Based CCD (`sb-ccd`) |
| :---: | :---: |
| <img src="img/img-1.png" alt="Preview of the Problem-Based Cognitive Conceptualization Diagram" width="400"/> | <img src="img/img-2.png" alt="Preview of the Strengths-Based Cognitive Conceptualization Diagram" width="400"/> |

## Features

* **Standardized Layouts:** Generates both problem-based (`pb-ccd`) and strengths-based (`sb-ccd`) diagrams, adhering to the standard CBT model.
* **Flexible Content:** All fields accept `content`, allowing for rich text formatting like lists, bolding, and italics within any box.
* **Simple API:** A single function call with clearly named parameters generates the entire diagram.
* **Professional Output:** Creates clean, print-ready PDF documents for clinical use (e.g., patient files, supervision, or academic assignments).

## Installation

### Step 1: Install Required Font

This template is designed to use the **Roboto** font for a clean, professional appearance. Please download and install it on your system from an official source, such as [Google Fonts](https://fonts.google.com/specimen/Roboto).

### Step 2: Install the Package

You can install this package manually or using the `typst-installer`.

#### Method 1: Manual Installation (Local Package)

1. **Download the Latest Release:** Go to the [Releases page](https://github.com/benediktclaus/ccd/releases) and download the source code ZIP file of the latest version.
2. **Find Your Local `typst` Package Directory:**
 * **Windows:** `%APPDATA%\typst\packages\local`
 * **macOS:** `~/Library/Application Support/typst/packages/`
 * **Linux:** `~/.local/share/typst/packages/`
3. **Move the Package Files:** Create the following folder structure inside your `packages` directory and move the extracted contents into it (e.g., for version `0.1.0`):
 `.../packages/local/ccd/0.1.0/`
 Inside this version folder, you should place the `typst.toml` and `lib.typ` files.

#### Method 2: Using `typst-installer`

Alternatively, you can use the [`typst-installer`](https://github.com/benediktclaus/typst-installer) tool to install the package directly from this repository.


## Usage

Create a file in your project folder and import the package. Use the functions `pb-ccd()` for the problem-based diagram or `sb-ccd()` for the strengths-based diagram.

### Import

```typst
// Import the package (adjust version as needed)
#import "@local/ccd:0.1.0": *
```

### Problem-Based CCD (`pb-ccd`)

This example uses the case of "Abe" from *Cognitive Behavior Therapy: Basics and Beyond*.

```typst
#show: pb-ccd(
  patient: [Abe (Chiffre)],
  lebensgeschichte: [
    Father leaves family when Abe is 11 years old. He never sees him again. Mom is overburdened, very critical when he can't meet her unrealistic expectations.
    Precipitants to current disorder: Abe struggles and then loses his job and undergoes divorce.
  ],
  grundannahmen: [
    "I'm incompetent/a failure."
  ],
  annahmen: [
    "It's important to be responsible, competent, reliable, and helpful."
    "It's important to work hard and be productive."
    During depression:
    (1) "If I avoid challenges, I'll be okay, but if I try to do hard things, I'll fail."
    (2) "If I avoid asking for help, my incompetence won't show, but if I do ask for help, people will see how incompetent I am."
  ],
  kompensationsstrategien: [
    Avoids asking for help and avoids challenges.
  ],
  sit-1: [Thinking about bills],
  ged-1: ["What if I run out of money?"],
  bed-1: ["I'm a failure."],
  gef-1: [Anxious],
  ver-1: [Continues to sit on couch; ruminates about his failures],
  sit-2: [Thinking of asking son for help in revising resume],
  ged-2: ["I should be able to do this on my own."],
  bed-2: ["I'm incompetent."],
  gef-2: [Sad],
  ver-2: [Avoids asking for help],
  sit-3: [Memory of being criticized by boss],
  ged-3: ["I should have tried harder."],
  bed-3: ["I'm a failure."],
  gef-3: [Sad],
  ver-3: [Ruminates about what a failure he was],
)
```

### Strengths-Based CCD (`sb-ccd`)

This example also uses the case of "Abe".

```typst
#show: sb-ccd(
  patient: [Abe (Chiffre)],
  lebensgeschichte: [
    People described Abe as "a good kid". Some positive interactions with family, maternal uncle, and coaches growing up. Took father's abandonment in stride. Tried hard when given age-inappropriate responsibilities at home at age 11. Good friends, average grades, above-average athlete, high school diploma. Likeable, a "good family man"; good relationships with children/grandchildren, a cousin, two male friends; made a reasonable living; always budgeted and saved money.
    Strengths/Assets: Strongly motivated, good sense of humor, liked by most people...
  ],
  grundannahmen: [
    "I'm responsible, considerate, competent, self-reliant, helpful, a good person, likeable, resourceful. Most people are neutral or benign. The world is potentially unpredictable but relatively safe and stable. I can cope (if bad things happen)."
  ],
  annahmen: [
    "Family, work, and community are important. It's important to work hard, be productive, self-reliant, responsible, and reliable, honor commitments, consider others' feelings, do the right thing... If I perform highly, it means I'm competent; I'm okay."
  ],
  kompensationsstrategien: [
    "Sets high standards for himself, works hard, tries to increase his competence, perseveres and solves problems himself; is kind and considerate to others, honors his commitments, does what he sees as 'the right thing,' helps others."
  ],
  sit-1: [Thinking about meeting buddies for breakfast],
  ged-1: ["I'm really tired, but I don't want to disappoint them."],
  bed-1: [],
  gef-1: [Neutral],
  ver-1: [Goes to breakfast],
  sit-2: [Fixing neighbor's car],
  ged-2: ["I don't know if I can get it to run."],
  bed-2: [],
  gef-2: [Neutral],
  ver-2: [Keeps trying],
  sit-3: [Surfing the Web],
  ged-3: ["I'd like a better TV, but I have to cover my bills."],
  bed-3: [],
  gef-3: [Mild disappointment],
  ver-3: [Doesn't order TV],
)
```

## Parameters

Both functions accept `content` for all arguments, meaning you can use any `typst` markup (like lists, bold text, etc.) inside them.

### `pb-ccd()`

| Parameter | Type | Description |
| :--- | :--- | :--- |
| `patient` | `content` | Patient identifier (e.g., name or code). |
| `lebensgeschichte` | `content` | Relevant life history and precipitating events that contributed to the dysfunctional beliefs. |
| `grundannahmen` | `content` | The client's most central dysfunctional beliefs about themselves, others, or the world. |
| `annahmen` | `content` | The client's conditional assumptions, rules, and attitudes used to cope with the core beliefs. |
| `kompensationsstrategien` | `content` | Characteristic dysfunctional behaviors used to cope with the core beliefs. |
| `sit-1` ... `sit-3` | `content` | Specific problematic situations where the belief system is activated. |
| `ged-1` ... `ged-3` | `content` | Automatic thoughts (words/images) that occurred in the situation. |
| `bed-1` ... `bed-3` | `content` | The personal meaning of the automatic thought, which links it to the core belief. |
| `gef-1` ... `gef-3` | `content` | Emotions associated with the automatic thought. |
| `ver-1` ... `ver-3` | `content` | The resulting dysfunctional behavior or reaction. |

---

### `sb-ccd()`

| Parameter | Type | Description |
| :--- | :--- | :--- |
| `patient` | `content` | Patient identifier (e.g., name or code). |
| `lebensgeschichte` | `content` | Relevant life history including accomplishments, strengths, personal qualities, and resources. |
| `grundannahmen` | `content` | The client's most central *adaptive* beliefs about themselves, others, or the world. |
| `annahmen` | `content` | The client's adaptive assumptions, rules, attitudes, and values. |
| `kompensationsstrategien` | `content` | Characteristic adaptive coping strategies and behaviors. |
| `sit-1` ... `sit-3` | `content` | Specific situations where adaptive beliefs and strategies were used. |
| `ged-1` ... `ged-3` | `content` | Adaptive automatic thoughts that occurred in the situation. |
| `bed-1` ... `bed-3` | `content` | (This field is typically left blank for the SB-CCD). |
| `gef-1` ... `gef-3` | `content` | Emotions associated with the adaptive thought. |
| `ver-1` ... `ver-3` | `content` | The resulting adaptive behavior or reaction. |

## Attribution & License

The structure of these diagrams is based on the "Cognitive Conceptualization Diagram" (CCD) and "Strengths-Based CCD" from the foundational work of Dr. Judith S. Beck, as presented in:

* Beck, J. S. (2021). *Cognitive behavior therapy: Basics and beyond* (3rd ed.). Guilford Press.

This package is an independent implementation for use with `typst` and is not officially endorsed by or affiliated with the Beck Institute.

---

This project is licensed under the **MIT License**. See the `LICENSE` file for details.