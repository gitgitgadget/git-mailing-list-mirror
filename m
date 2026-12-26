Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798318106;
	b=2gBWx2/++gqFuTFr0+d+XuFAxXgB+jpZbhXer9COUrn1UHS9HL+MzfT49N0nZlhP/dUq
	 bQany2SmhBmZy/JcJNn9v9zYuktUtih9MkuZ3hFrQL4ix2fwy+xDYOgdQypkKqmFnU/d5
	 jn0G3a7CuUDXaykWuhqoP9kjhvYrPYJpSvwlOYObrZ+nAcHSnKMnHgBSVnHmniWz/Mctx
	 ohbdqj6t8aclejMFYKHs1DYmL7sx+qW1nyRixhlQRVsSMFCvW3fZAhBqaCdYaywRE905P
	 Iix7Qn9Z6ZgQYjZpOlqKA8j5mk8VPfuGBCfwQjDTg3owJer6imkDSaLSWFsrWhrrhKQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798318106;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=B0hWa2RxqAjX+S0Sg8J8tLvH6wVM3Xu7OgaqhaSb0YA=;
	b=odF6f7monyb/8gKf64sTqipSxD9639KJ/Eu7kJaxVcBcr+JP3G3ePDeZMHoK3/OXFFI8
	 Gm5JRVBfNVDJ1oqYsxLrXd7RXI2hEohyQj3lGrKxvT9UIO77JqZUUou0Wwvr4D47Ct5Yd
	 AnPotRdhb5PAb3ymJ9gMnwm7qzQFm93gf4YzmDUsVDHkGwjXFGHuhsvFyVqksnlHmLHMI
	 /7MSWyGEhaD0VxVY1hEUaQmZD42B+divmiNJzms64CNkLpm6GWdY9WyXka4S9bJPJXvvD
	 L98wfAubJAQvrP1GltFZQp/X2nSn21roXhdRrvGi91bQy7sfe1QW6z+QpLYCHI+klAw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lg9w0iyD;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.160.172
Received: from mail-qt1-f172.google.com (mail-qt1-f172.google.com [209.85.160.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2727606A31A
	for <git@vger.kernel.org>; Sat, 26 Dec 2026 20:48:25 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2727606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=lg9w0iyD
Received: by mail-qt1-f172.google.com with SMTP id d75a77b69052e-5608e3fb864so49162581cf.3
        for <git@vger.kernel.org>; Sat, 26 Dec 2026 12:48:25 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798318105; cv=none;
        d=google.com; s=arc-20260327;
        b=XLDStaU3bbdQhbpqljCpwzt3tvXcS1ZXZtKgWtWMO/6c55ROBcwcSTjDOdVWYm0AbI
         Ma54LgIBRJE9ak6VMXoRsyzjXJ+2Pjgpkoku3WIY9xp9NLLOLySfefI5f1QZEz4eifXn
         FsPnmPujTJBn8Auh5IUGHFbescQIbTnWuW0eZA8m/ZGi/66WnxsgmfQDJwDr3boAJujF
         BTCk7Dr0Or4zaM+IAxPyj9ZU1n7Y4+pQ3ETp/MCWJctx4AOTQOnHcWap0kbhYRyTxyqr
         WmUjXCkPnPABz/ur7kN511fTX1LTyEmAMRY9XYrim6knpPZAqDL+zV8ysZIExAd1PvH4
         ZgtQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=B0hWa2RxqAjX+S0Sg8J8tLvH6wVM3Xu7OgaqhaSb0YA=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=XczfTNFvZ7396HSS7XWrq9FPL8czXnjQP7FZ9aMnPr8r8tMXA1JLVCCjEzOaZJdcaF
         JGmbS630BWSY12qYSC3+47hSnL6U2r/Z7KUWM0SZyaUHwoGWBj0+v6unrnPhypc4MLLB
         6i+2l4qI+dke3WZZNCobstHAEzuPbiv8Z1QtK11jzJen8d8x7jyPb0Dpxt9rm+YhFDSB
         wzgM69QdF5dlre+gcQt1BHEmFPoYsd1ZQbm5V0ggR9tYVH+7guQy6XvHVIkNuQmX1z5d
         qFCkfTKHDi8ndkvR1V9b5TdEmSMrI3vHdZqrL47V+O6JJtzk2hwoSxBuJwLpin4iK1ak
         Wpow==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798318105; x=1798922905; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=B0hWa2RxqAjX+S0Sg8J8tLvH6wVM3Xu7OgaqhaSb0YA=;
        b=lg9w0iyDayoQZ0L/niKJMJIwMoNVezlG3TbGNQUNj0U+BHYVvWi5w1eij/tZUCsW1a
         XBTyv+rN275gJ7Dzx+8qtylK6rOI01UMt5CcZl6ndIWS8q54op1SIY900hYxoE3JZ9FA
         BEbYPeJV10AYqPOjPsXJ4dvqdgMxzfNJ1UhbzFNQAY49ZPRtpX3X+KKSRFznkDmckHPS
         58nhzxUiMh6zRcWIhk/V/jGbyCqUrWinPY5ytJ/tE93KoJXq9UUsRQcLZWMJfJxuk2qk
         +sWz/mD8jyT1g5D1wOz8f3Mju1J7p+AMMlGthDB6WKeoBjpGugv8QV8atJmyyHlsn7r0
         GJkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798318105; x=1798922905;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=B0hWa2RxqAjX+S0Sg8J8tLvH6wVM3Xu7OgaqhaSb0YA=;
        b=WhDLyOW9oImGpAt5jdxTHSR+xLyjTw8uWwnHptuQBMmbqe+cLxQTDwNZwjTgSMDk/J
         zkLFyTIzyvCewUZI+bZjonj+h6p0kaqpejIELSkBIXqFngDGPn5CT8P+GZ7wpG/181gz
         Oequ3q/euVlIXZTSaui5FXEfw+xA07aNv+w0sJxgKbwM/LAwrO/6x3cRTKw8jUw1gw7f
         Np7a/sVeMauUpDMUj+xwjbFTrSOcEawhOik9FMGTeoRM47OVJYOrLiL9JvUXB3wxC50H
         H/RgJnctOY04wIPh5sC2We4yr49QLWSOLX7lwiHEPmec/W7f7EU02jkdLyKjSlnrmOev
         Q4Hg==
X-Gm-Message-State: AB4q+uHnO3/n4p5PUA6EWZtaOhLnxsnq8q79XooagLH/iivqL7kuLUL5
	E1VJ6VXofa/Yjyu1GpRY0tYxWjUDoJemp43xv31AiXG2vM3JBXBfRKrgFV2b384yH88AeMFxBu0
	ofhkKOooHiVFyXNuVjtpVs8Ih/ZIoG2NjUItgFlbOFPN9hMw=
X-Gm-Gg: AZFdTZeIUF364aeTee1RooYI5cJtvtl6MWpJpNWRoTka587bhvHdnqDe60OLHZltzv7
	sZr0YYA8/gTEpBmJeUD5XP/pbBC1PrgGdtz5+hrTC2W+ivW3j31JJeEsfwTtFYngE515QBvSGAq
	8/WAAblaq9a3hdgLn8a4EhQkyQxzCgfi85kcyaJt4xSpci5kiTibLa1QfF20xSYFclnQo9en72r
	OiCA1v7OghTvKr6F2RVoLGeNPYQTrfYBS/fpUA0qRHFKifD9V9sjuAGEzXa6bCPjiOctJ5Oe9AD
	LlnXt5Mi0WyKqEiwHZVYahS07+5BKlGuhoeAwSFHD1B5Ub2BZ/DRPrbP80SBLpjzlPkicYfPF7j
	Zoslpp4LXkb0NZ3JJff0R56azYc+3+u2TqrXNli+/xQhXq6a5PaOPNww6W+JrFkrObWZClVTW/E
	z6EgEKoOnV9VzdRCLEaKtpY9XQAlCBTK3PT+qynP21sRSC6POYr+n0CGXphIDO8iQK7Cogo2HWS
	SJdyJH9tnNHCxxrFhSQ2Bs=
X-Received: by 2002:a05:622a:489:b0:55e:af3a:ff58 with SMTP id
 d75a77b69052e-5608f48ed87mr238375611cf.51.1798318104657; Sat, 26 Dec 2026
 12:48:24 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Daniel Clark <djbclark@gmail.com>
Date: Sat, 26 Dec 2026 15:48:12 -0500
X-Gm-Features: Aa3M54r7glJyG56E3ca50IkhyarESwVRFfdmDxwMb-yemeXl2FvQ7Gd7kTcy__I
Message-ID: <CAL_n8HL9JnoJp4wAao5zns2gdg-VzQfGDw70SfSOixSv5ptZsw@mail.gmail.com>
Subject: [BUG] git status (and other commands) SIGSEGV on macOS when the index
 file is truncated
To: git@vger.kernel.org
Content-Type: multipart/mixed; boundary="000000000000d2cf6e06638f8f63"

--000000000000d2cf6e06638f8f63
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Thank you for filling out a Git bug report!
Please answer the following questions to help us understand your issue.

What did you do before the bug happened? (Steps to reproduce your issue)

Run the following in a shell (also attached as repro.sh). It builds a
fresh repository with dummy files and then cuts the index file in half:

git init repo && cd repo
i=3D1
while [ $i -le 300 ]; do
echo content > "file-$(printf '%03d' $i).txt"
i=3D$((i + 1))
done
git add .
git -c user.name=3Drepro -c user.email=3Drepro@example.com commit -qm init

size=3D$(wc -c < .git/index | tr -d ' ')
dd if=3D.git/index of=3Dtrunc bs=3D1 count=3D$((size / 2 + 7)) 2>/dev/null
cp trunc .git/index

git status

The truncated index keeps its original 12-byte header, so the header
still claims the original number of entries, while the entry data stops
in the middle of the list and the trailing checksum is gone.

The same crash happens with a real truncated index from a repository
whose index was damaged by an interrupted write: git status,
git status --short, git diff and git ls-files all crash.

What did you expect to happen? (Expected behavior)

git should notice that the index is corrupt and die with an error such
as "fatal: index file corrupt" or "fatal: unknown index entry format",
as it does for other kinds of index corruption, instead of crashing.

For comparison, "git fsck" checks the index checksum and reports the
corruption cleanly on every platform tested:

error: bad index file sha1 signature
fatal: index file corrupt

What happened instead? (Actual behavior)

On macOS, git dies with SIGSEGV ("Segmentation fault: 11"):

$ git status
Segmentation fault: 11
$ echo $?
139

On Linux x86_64 the same repro does not crash. There git happens to die
with an error, for example:

fatal: unknown index entry format 0x32300000

The exact message depends on whatever bytes follow the mapping.

Analysis

The crash is in index reading, not in any later step. The macOS crash
report and lldb both show:

load_cache_entry_block + 140 (reads the entry flags with ldrb)
do_read_index + 1216
read_index_from + 136
repo_read_index + 96
cmd_status + 392

Exception: EXC_BAD_ACCESS (SIGSEGV), KERN_INVALID_ADDRESS

do_read_index() loads istate->cache_nr entries from the header without
checking that each entry lies inside the mapped file (before the
trailing hash). Once the reader runs past the end of the file, it keeps
reading the zero-filled remainder of the last mapped page as empty
entries. When it crosses into the next page, what happens depends on
what is mapped there:

- On macOS (Apple Silicon, 16 KiB pages) the page right after the
index mapping is unreadable (protection "---"), so the read
faults and git crashes.

- On Linux x86_64 (4 KiB pages) the next mapping happened to be
readable (locale data), so git reads unrelated bytes, eventually
sees an invalid entry format and dies with an error.

So the out-of-bounds read appears to be present on Linux too; Linux
just does not always fault on it. A bounds check against the mapped
size while loading entries would make git report the corruption
reliably on every platform.

A zeroed .git/AUTO_MERGE file was present in the original damaged
worktree, but it is not needed to trigger the crash: the truncated
index alone crashes, with or without AUTO_MERGE (valid, zeroed, or
absent). With a healthy index, a zeroed AUTO_MERGE did not cause any
crash in testing.

Anything that reads the index can crash this way, for example
git status, git diff, git ls-files, and git add.

[System Info]
git version:
git version 2.56.1 (Homebrew)
git version 2.54.0 (Apple Git-157)
cpu: arm64
sizeof-long: 8
sizeof-size_t: 8
shell-path: /bin/sh
uname: Darwin 27.2.0 arm64
compiler info: Apple clang version 21.0.0 (clang-2100.3.34.2) libc info: n/=
a
$SHELL (typically, interactive shell): /bin/zsh

Also tested, no crash, error instead:
git version 2.47.3 (Debian), Linux 6.12.94+ x86_64
git version 2.52.0, 2.53.0, 2.54.0, 2.55.0, 2.56.1 and 2.98.0,
built from source, Linux 6.12.94+ x86_64

macOS version: macOS 27.2.1 (build 26B131), arm64

[Enabled Hooks]
not applicable

::::::::::::::::::::::::::::::::::::::::::::::::::::::::
| Daniel Joseph Barnhart Clark =E2=8E=84 djbclark@gmail.com
| Freedom Included: Effortless, Flexible Devices
| dub.sh/gnupg =E2=8E=84 djbclark@ on following: gnu.org
| fiefd.com =E2=8E=84 freedomincluded.org =E2=8E=84 github.com/frdminc
| github.com/djbclark =E2=8E=84 https://maynardchess.club
::::::::::::::::::::::::::::::::::::::::::::::::::::::::

--000000000000d2cf6e06638f8f63
Content-Type: text/x-sh; charset="US-ASCII"; name="repro.sh"
Content-Disposition: attachment; filename="repro.sh"
Content-Transfer-Encoding: base64
Content-ID: <f_my4w4i0q0>
X-Attachment-Id: f_my4w4i0q0

IyEvYmluL2Jhc2gKIyBNaW5pbWFsIHJlcHJvOiBnaXQgcmVhZHMgcGFzdCB0aGUgZW5kIG9mIGEg
dHJ1bmNhdGVkIGluZGV4IGZpbGUuCiMgbWFjT1MgKEhvbWVicmV3IGdpdCAyLjU2LjEsIEFwcGxl
IGdpdCAyLjU0LjApOiBTSUdTRUdWLgojIExpbnV4IChnaXQgMi40Ny4zIC4uIDIuOTguMCB0ZXN0
ZWQpOiB1c3VhbGx5IGEgY2xlYW4gZXJyb3IgaW5zdGVhZCwgYmVjYXVzZQojIHRoZSBieXRlcyBh
ZnRlciB0aGUgbWFwcGluZyBoYXBwZW4gdG8gYmUgcmVhZGFibGUgdGhlcmUuCnNldCAtdQpHSVQ9
JHtHSVQ6LWdpdH0KVE1QPSQobWt0ZW1wIC1kICIke1RNUERJUjotL3RtcH0vZ2l0LXRydW5jLWlu
ZGV4LlhYWFhYWCIpCnRyYXAgJ3JtIC1yZiAiJFRNUCInIEVYSVQKY2QgIiRUTVAiIHx8IGV4aXQg
MQoKZWNobyAiZ2l0OiAkKCIkR0lUIiAtLXZlcnNpb24pIgplY2hvICJvczogICQodW5hbWUgLXNy
bSkiCgoiJEdJVCIgaW5pdCAtcSByZXBvICYmIGNkIHJlcG8gfHwgZXhpdCAxCmk9MQp3aGlsZSBb
ICRpIC1sZSAzMDAgXTsgZG8KICBlY2hvIGNvbnRlbnQgPiAiZmlsZS0kKHByaW50ZiAnJTAzZCcg
JGkpLnR4dCIKICBpPSQoKGkgKyAxKSkKZG9uZQoiJEdJVCIgYWRkIC4KIiRHSVQiIC1jIHVzZXIu
bmFtZT1yZXBybyAtYyB1c2VyLmVtYWlsPXJlcHJvQGV4YW1wbGUuY29tIGNvbW1pdCAtcW0gaW5p
dAoiJEdJVCIgc3RhdHVzIC0tc2hvcnQgPi9kZXYvbnVsbCAmJiBlY2hvICJiYXNlbGluZSBzdGF0
dXM6IG9rIgoKIyBUcnVuY2F0ZSB0aGUgaW5kZXggaW4gdGhlIG1pZGRsZSBvZiB0aGUgZW50cnkg
bGlzdC4gVGhlIDEyLWJ5dGUgaGVhZGVyCiMgc3RpbGwgY2xhaW1zIHRoZSBvcmlnaW5hbCBudW1i
ZXIgb2YgZW50cmllcywgYW5kIHRoZSB0cmFpbGluZyBjaGVja3N1bQojIGlzIGdvbmUsIHNvIHRo
ZSBmaWxlIGlzIHBsYWlubHkgY29ycnVwdC4Kc2l6ZT0kKHdjIC1jIDwgLmdpdC9pbmRleCB8IHRy
IC1kICcgJykKa2VlcD0kKChzaXplIC8gMiArIDcpKQpkZCBpZj0uZ2l0L2luZGV4IG9mPSIkVE1Q
L3RydW5jIiBicz0xIGNvdW50PSIka2VlcCIgMj4vZGV2L251bGwKY3AgIiRUTVAvdHJ1bmMiIC5n
aXQvaW5kZXgKZWNobyAiaW5kZXggdHJ1bmNhdGVkIGZyb20gJHNpemUgdG8gJGtlZXAgYnl0ZXMi
CgoiJEdJVCIgc3RhdHVzID4iJFRNUC9vdXQiIDI+IiRUTVAvZXJyIgpyYz0kPwplY2hvICJnaXQg
c3RhdHVzIGV4aXQgY29kZTogJHJjIgpbIC1zICIkVE1QL2VyciIgXSAmJiB7IGVjaG8gInN0ZGVy
cjoiOyBzZWQgJ3MvXi8gIC8nICIkVE1QL2VyciI7IH0KaWYgWyAkcmMgLWVxIDEzOSBdOyB0aGVu
CiAgZWNobyAiUkVTVUxUOiBjcmFzaGVkIHdpdGggU0lHU0VHViAoYnVnKSIKZWxpZiBbICRyYyAt
ZXEgMTI4IF07IHRoZW4KICBlY2hvICJSRVNVTFQ6IGRpZWQgd2l0aCBhbiBlcnJvciAobm8gY3Jh
c2gpIgplbHNlCiAgZWNobyAiUkVTVUxUOiBleGl0ICRyYyIKZmkKCiMgRm9yIGNvbXBhcmlzb246
ICdnaXQgZnNjaycgdmVyaWZpZXMgdGhlIGluZGV4IGNoZWNrc3VtIGFuZCByZXBvcnRzIHRoZQoj
IGNvcnJ1cHRpb24gY2xlYW5seSBvbiBldmVyeSBwbGF0Zm9ybSB0ZXN0ZWQuCiIkR0lUIiBmc2Nr
ID4iJFRNUC9vdXQiIDI+IiRUTVAvZXJyIgplY2hvICJnaXQgZnNjayBleGl0IGNvZGU6ICQ/ICgk
KGhlYWQgLW4xICIkVE1QL2VyciIpKSIKZXhpdCAwCg==
--000000000000d2cf6e06638f8f63--
