Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797583120;
	b=L5a45gzCSmHpPQAPQStDtV3WvVVSj4jF2dKS+/y08SkKxrgNlPSzquKAWm8oxwMHM2sB
	 QZ+oXu1MdkYd4A8SBcYniCiCd/FNBxQq+QZmRhc0LCwmTvPo794uqjmFhASmFsIdWD9OA
	 3V+oZxGpahHAkTaxpxOybEow6sL3MCjWpGk0mu40HCap631GPzRiA4L3laHokwtAaCGrR
	 VaC8BKTZ0kwCr4KT2txJnTuYv4lZgZFtnI7M726ojxBAhSugv+FIX9JNa9T6cHQwSHEbq
	 VstBFMmYRCxEhpyQRZDNB+tbTDYgSLwOgQVBB7uf4Fab9g3iiqEp2SOe3Voo7SVfLzw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797583120;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type:
	 Content-Transfer-Encoding;
	bh=FrSWzeGN7xTVegmNFxuD24EXRggMBDncEvjl7gOq2e8=;
	b=Yd4oX5tTWTaCa+AMmENLqu/LNCBkRAhXWi1VZFQcqeZuUbIo2nwpwEuF+V/gmHKutaEb
	 MWYc+xS/8FSh9nU+OAdtjEjWSPxS9z/1dE9XoB+jbArA8y3zRtPybZZi8OcM3clohcu1c
	 w84YC2h8cWFqqo2qpJgOroIqx7jikfGJUOKooOXPwZq6yKEIoIk2Fgz8fiwz50/xZvl5b
	 mGOyndWuoa3jUFbnqpAZqlCbkemlJ/f9VSjHVV3faGG/budx5bt1OS1zuAt9cyXfvMd7W
	 zni+5+Omcm4u6GhhKJtZ68ZzEaW42w/9ws7SccxvYfkgZyg/gQXjD6R/WLg2ukUUigA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=comune.novara.it;
	spf=pass smtp.mailfrom=comune.novara.it;
	dkim=pass header.d=comune.novara.it header.i=@comune.novara.it header.a=rsa-sha256 header.s=google header.b=W4mhaVQj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.208.50
Received: from mail-ed1-f50.google.com (mail-ed1-f50.google.com [209.85.208.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6835F606A684
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:38:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6835F606A684
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=comune.novara.it
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=comune.novara.it
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=comune.novara.it header.i=@comune.novara.it header.a=rsa-sha256 header.s=google header.b=W4mhaVQj
Received: by mail-ed1-f50.google.com with SMTP id 4fb4d7f45d1cf-6b86fcbd647so554820a12.1
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:38:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797583117; cv=none;
        d=google.com; s=arc-20260327;
        b=CvbhhgcmIg+GwT260akf6zkU69KUVLxX79rzK6pV62Ti2sgrWj0Hzv5oNysWycJ4X9
         zn4PMonjApDF9WESOx9J1ZEw6Yj22bMqDqCMe5L9kB0JgBOnQkBiIwTxQzRI9zHnCmIG
         eA+IwPjtYgPzDw9lW/nWjJvGQYtaZvU+8kYRE7uuOq/RjkgyiDWTSmFihZkTlueW9LtA
         tZjZLpiuH2LbgqjoQNXv6EpHZxaPHhn63T9qR2aFT+AevthzYsCBIG+2L68ozEnFhlsv
         c4MP1LXz2BQ3bl5YQ0Adm/H4iNjLaGuyMr9tngCp7HB0CMC9MMxIa2EnhQQzjpi8G7FD
         EbjQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :mime-version:dkim-signature;
        bh=FrSWzeGN7xTVegmNFxuD24EXRggMBDncEvjl7gOq2e8=;
        fh=qDVwMVc4iaBAD/kbSSD2+VOr4OqqtghpmDVr7hN0Txg=;
        b=ZGO92Yn0xiPE5a8ZR8Fja5cd5rCnS8vJKd/Rhiw8gdCAWDHf6QK0p1HTxVy7m/44Uo
         +vMF16JFb7WyL0vPxWDl63/2i3pyd2LMFevV4SbPUCTOoVqL2z3/tHgDnEdkMgK/SdB2
         kAULQYlhDmJ351JCaxxSebVGfbdnSkjtUZQrkV84k2ukqrqvfHf1JqlPQyOwoO3ytxez
         EeS3VElAhvExtnOjxrBbk9r0QEaMTes6h4XgPd0enJbnjM3AGc6dfHi7SWOad13zRTgw
         VJ70d7VUP33Z++kf01NqPEXf+Mu+LfKqEvVKWXU3EUnX3TvJmfm2zOOlDPJNwqB/u9BF
         zsig==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=comune.novara.it; s=google; t=1797583117; x=1798187917; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FrSWzeGN7xTVegmNFxuD24EXRggMBDncEvjl7gOq2e8=;
        b=W4mhaVQj5w6x0Y7V+T8RGDg04yfbkx9md6gegKPJuMswwLlFziAI1X/aXGUq+aJ1/e
         d8oiw7xI8L4NoDBuVjKgLmWcyuMdsPadeqhqEkrxF+23WuvN/jgMtBijz9JIMdrpLfB5
         04Gx7U/sntjLqITkjc8Sdupo9SSEcercFuVpOw4u2AEFiZfLvZg5lXbATY5JGKR0WRN1
         Ayx7D2C33EGg17aA3XUhxPB54zzpKzeKoaooKJ4md38F+7RcqVMJZOnWc23gDNmZBUpr
         uX+Hsn7SGs3W9P4JbPpn3O+m0E8fmZZjRknx5TUaLUd3WQKmjp5oPOVmY3jMevYDfKLf
         Oj3w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797583117; x=1798187917;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=FrSWzeGN7xTVegmNFxuD24EXRggMBDncEvjl7gOq2e8=;
        b=Pqn4I5+BcH4tMEWipwJrrI0qJscICeKPnAaA/CcicXH+2KL/II2Ks6MqzTXCk2/gMF
         +5GjjDJXNGvXHbqtq6YnEbRm6/umjON5EaH0IQTs+SBnJsGMjX2rvg3EYTHjmUDqzM3T
         f01kusmr+xwhZCKOeQmxEu+G/G/5jvNBEe7us5jGY2p8NHZz5nlvFRDUWlgubscXd+K6
         xRwzcxl7Xyc1GQDdaQhOVe0xTqxW/2WoDzxUX/vUCHuAW0AzvW1zCxBANUyZWb1YubFv
         zPwyhM6c0xNqU2I1vXk+U3E4n7owRRINFACDlTPpyRj3KCgdqccWOjzr8uj+gsaMRTQs
         kLUQ==
X-Gm-Message-State: AB4q+uEK4mwn2FFaBNTzJfxzgzHFPUfqkBrlf/W4BtRkJBd+MUc7ZWpx
	NQh81llifo180vReQx0RmQ95Hv3xGqvX7rkJ9106SpDY0taWbmLNZ4VpL+SNC6fXjnhNAb15YHI
	x9lnJuimJ/qFpnBV3jPrZSjjvgo3cIZogPJf3KFBEyT7w7meKPYXXGKzAYXJJpDQB1KvYcA3q/G
	vr5OHLc/VFRB8Xwk0z+CgH7c0PGI+JDnyd2cIJ
X-Gm-Gg: AZFdTZdIs/YDP99XSF0ulgPRxcL1qXwo7WlPtSBqPncYBlwaAJAebKnHJKZk3bpB4DF
	eOyi6P0+jfR3OSzRcLAhCE0rsbtFCBZds27tHLYAqQtoVmIkkh+FsnlqCzX3THWyvrCWjI3qCEI
	f8+CkjwQmqTkCgl6J32f1W3iRnWZLSRZqwJq10HRU2pF2tElntj9Y3iDeZWs66dfNHvb/77jcsw
	8XDijoLQQ6m960EPOKWFRQ4AoITZzbnz1ZKfatSR2tqXC1y+VP3Xxle3ZilVu+Iz4IOTujxzacl
	AxvyPahzF+Iu/EyaAI1z1PkAs+qKHX2Qw+ffPobMsESLg078jPHvnA0H7L4W3kRJChSSVbbYZXY
	GSXt5xZj4AU6PDFC2sqFwrerdLK1fjUWgtwwrF/qQWE0Hv85h2RK5Z3MvIb6icUSJRuwYzDQVBO
	ZF2PcGfrHMoEKANa0b4Vtx8Md65ZMyan7F+PJ98vyyhh9nevQ=
X-Received: by 2002:a05:6402:1ec4:b0:6b7:8b02:726e with SMTP id
 4fb4d7f45d1cf-6ca959cbe55mr3604940a12.18.1797583117416; Fri, 18 Dec 2026
 00:38:37 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Federico Boccaccio <boccaccio.federico@comune.novara.it>
Date: Fri, 18 Dec 2026 09:38:11 +0100
X-Gm-Features: Aa3M54q0vL_ghFYs_vsz6w2MyhWiF2Cqd20MA5PITb6pON-Te6ERBduBjQYU32Q
Message-ID: <CAMqLmU3ziFyQcTEBQy3X5yCw+_7FdCwahrv46XU6JR1fs+o_VQ@mail.gmail.com>
Subject: Git does not record the originating branch of commits: report and
 other design problems
To: git@vger.kernel.org
Cc: gitster@pobox.com, torvalds@linux-foundation.org
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Dear Git developers, dear maintainer,

I tried in vain to develop an extension for VS Code and Visual Studio
that draws the complete graph of Git branches and commits. In doing so
I found some design problems that no tool can work around, because the
data is missing in Git itself. I list them here, afraid that I may
still have forgotten something, with a reproducible case.

1. THE ORIGINATING BRANCH IS NOT RECORDED

A commit contains tree, parent, author, committer and message. It
contains no information about the branch it was created on. A branch
is only a movable label pointing to the last commit of a line of
development. The name of a branch, and when (on which commit) it was
created, can only be inferred from non-deterministic clues.

Reproducible case:

  git init -b main
  git commit --allow-empty -m a
  git switch -c funzione
  git commit --allow-empty -m b
  git commit --allow-empty -m c
  git switch main
  git merge funzione
  git log --graph --oneline

NOTE: "funzione" meaning feature.

The merge is a fast-forward: no merge commit exists. The result is a
linear history identical to that of someone who worked directly on
main. Of the two commits b and c, no trace remains that they were
created on `funzione`. If the merge is repeated with `git merge
--no-ff --no-edit`, the branch remains visible.

The default behaviour of a version control system, whose purpose is to
keep track of all changes, is therefore to erase the information about
the branch. Whoever opens a branch to develop a feature wants the
commits to stay associated with that feature. I ask:
- why `--no-ff` is not the default behaviour;
- why the name of the branch is not recorded permanently.

Mercurial writes the branch name inside the commit, and this makes it
impossible to rename. A better solution than both is not to include
the branch name in the hash: the name can then be corrected without
changing the hashes. I ask you to consider a solution of this kind,
with the data excluded from the hash calculation.

2. THE MAIN BRANCH CANNOT BE DETERMINED

The root commit belongs to all branches, so it does not indicate which
branch is the main one. The only trace of the branch on which the
first commit was created is the `commit (initial)` entry of the reflog
(or `clone: from` in a clone). The reflog expires: the default is 90
days, and `git reflog expire --expire=3Dnow --all` empties it. After
expiry, no data in the repository says which branch was the initial
one. There is therefore no reliable way to draw the main branch on the
left and the other branches on the right, nor to build the hierarchy
of the branches (which branch branched off from which).

The hierarchy can only be estimated, non-deterministically, with `git
merge-base`, by choosing the candidate with the most commits in
common. In the event of a tie between candidates, the choice is
impossible. For the person who creates it, a branch can have a parent,
but Git does not record it.

3. VIEWERS SHOW A PARTIAL AND SUBJECTIVE HISTORY

With HEAD on a branch, `git log --graph --oneline` shows only the
commits reachable from HEAD. A branch that has not been merged yet
does not appear. With HEAD on a secondary branch, the commits of the
main branch do not appear (tested with Git 2.43.0: from HEAD on a
branch of 2 commits, 3 commits of `main` were missing; with `--all`
they appear). Branches are listed as a flat list, without hierarchy.
The same history looks different depending on the current branch.

4. THE CONCEPT OF BRANCH CONTRADICTS ITSELF

The documentation and courses say both that branches are labels
(pointers to a commit) and that a branch is "merged" and "closed". I
was told that deleting a branch loses the work, whereas in reality the
commits remain in the database until `gc` removes them. A commit not
reachable from any reference can be recovered only if its hash is
known or if it still appears in the reflog. There is no command that
clearly lists the commits of deleted branches with the date of
deletion: that information is not recorded.
But above all, it is not truly possible to know which commits belong
to a branch.

5. THE HASH DEPENDS ON THE MESSAGE AND NOTES DO NOT SYNCHRONISE

The commit hash includes the message. Correcting a typo in the message
of a past commit changes the hash and complicates synchronisation with
the remote. The available solution is notes (`git notes`), which do
not change the hash, but:
- normal `git push` and `git fetch` do not transfer
`refs/notes/commits` (tested with two clones and a remote);
- if a note is modified, whoever fetches normally sees no change,
because the commit hash is the same and nothing signals that an update
exists;
- if two users modify the same note, the second one's push is rejected
(non-fast-forward) and a procedure to merge the notes is needed;
- I could not find any documentation on how hosting platforms display notes=
..

I ask that the transfer of notes be included in the default behaviour,
and that an editable description that does not enter the hash exist.
I believe the hash that identifies the commit should be based only on
the contained files. There can be a second hash that also verifies the
integrity of messages and other elements.

6. DATES AND COMMIT ORDER

The author and committer dates are freely (arbitrary, unconstrained, I
hope I can convey the concept correctly in English) settable metadata
(`GIT_AUTHOR_DATE`, `--date`, rebase, imports from SVN or CVS). A
child commit can have a date earlier than its parent. The root commit
is not necessarily the oldest by date. I ask that the documentation
state this explicitly, and that it always be possible to identify the
initialisation commit of the repository and the branch on which it was
created; if the branch has been renamed, the new name must be
returned.

7. IDENTIFIERS AND TAGS

There is a long hash and a short one. If the short hash must be
unique, I do not see the reason for the existence of the long hash. I
ask what the design reason is.
In everyday language a tag is a label that can be attached to several
objects. In Git it is a unique name that points to one object. The
term confuses people coming from other systems.

8. EMPTY FOLDERS AND .gitignore

Git does not version empty folders. This is worked around with a
placeholder file. There is no setting to include them. A `.gitignore`
rule with a trailing slash excludes only the contents of a folder, and
the empty folder is still ignored. The documentation does not explain
this.

9. LINE ENDINGS

Git automatically converts line endings (CR-LF to LF) according to
`core.autocrlf` and `.gitattributes`. I observed files of the same
type restored differently (some with LF, others with CR-LF =E2=80=94
paradoxically, the LF files were larger), as well as problems with
accented vowels, which are common at least in Italian and French. I
cannot find a documented way to store, for each line, its original
line ending as well. The existing options are `* -text` in
`.gitattributes` (it applies to everyone who clones the project) and
`git config --global core.autocrlf false` (it applies only to my
installation and to all my local repositories). The latter breaks the
principle of a self-contained repository folder. The documentation on
the `diff` attribute together with `-text` is ambiguous. A comparison
with external tools reports files as different when only the line
endings change: a modification the user did not ask for. I ask that
the original line endings be stored by default and that the behaviour
be declared in the repository.
A practical solution would be the ability to define in the
installation settings whether I want to always keep the original line
ending, or to convert it, and how; but once created, each folder would
have its own self-contained setting, and whoever clones the project
keeps it.

10. UPPERCASE AND LOWERCASE IN FILE NAMES

Renaming `readme` to `README` creates two distinct files on a
case-sensitive file system and only one, with the wrong name, on
Windows. I ask that Git warn about this inconsistency before
synchronising, and propose how to change the name.

11. FILE RENAMES

I observed that a file that was moved and also modified appears as one
file removed and one file added, with loss of history. I know that
rename detection by similarity (`-M`) exists, with a threshold; the
documentation does not make clear when the threshold is not enough. I
ask for a clear indication of the cases in which the history of a file
is interrupted, and for the ability to set this threshold.

12. DEFAULT BRANCH NAME

There are repositories with `master` and others with `main` as the
default branch. Guides give commands with one or the other. I found
myself with a repository that had both branches, created by commands
copied from guides that assumed the wrong name. This is a complication
for beginners: I would like that, if I write a command with main or
master but the repository does not contain that name, I be told, and
accordingly the command with the correct branch name be proposed.

13. SYNCHRONISATION, PUSH AND PULL

Listing local and remote branches and commits together gives the
impression of an unsynchronised state.
Moreover, the meaning of `push` and `pull` is not clear to a beginner:
are changes imported from the parent branch, or is it synchronisation
with the remote?

14. COMMIT, STAGING AND THE -m / -am OPTIONS

Sources describe the `-a` and `-m` options of `git commit` in
contradictory ways. Some newly files were not included in the commit.
A `-m` option alone does not commit untracked files, and `-am` commits
modified tracked files without going through staging. I ask for
documentation that says this more clearly.

15. COMPARING VERSIONS

To compare a past version with the current state one must check out
and then go back, with complicated commands and with the feeling of
destroying the current version. An archive extracted into a folder
gives the same result directly.

16. SECRET OR LOCAL-ONLY FILES

There is no command to version a file locally while excluding it from
the push. The solutions are encryption, a `.env.example` file or a
second repository, all complex, and encryption is not infallible.
I ask for the ability to version some files while excluding them from
remote synchronisation.

17. MANDATORY IDENTITY LOCALLY

Git demands a user name and an email even for a purely local
repository. The email can be fake. The name would suffice. When
synchronisation with a remote is then added, these data are replaced
with those of the account, as observed with GitHub.

18. PERMISSIONS PER FOLDER

Git does not manage different permissions for different users on
individual folders of the same repository.

19. LARGE FILES (LFS)

Separating large files into a second system adds complexity. In my
tests, after enabling it, code files were not synchronised correctly,
line endings were modified despite the setting to the contrary, and on
GitHub it is no longer possible to download the project as a zip. The
explanations I found are contradictory about where the old versions of
the files are kept (a separate server or a local cache that can be
deleted). I ask why the same mechanism (streaming access with a cache)
is not applied to all files, and why LFS files are nevertheless
limited to 100 MB per file.

20. REPOSITORY CORRUPTION

If a file in the `.git` folder becomes corrupted, I cannot find a
documented and complete recovery procedure.

21. DOCUMENTATION AND COURSES

All courses show branches as separate lines that split off and rejoin.
None of the viewers I tried (the built-in VS Code one, Git Graph, Git
Graph Libre, Git Graph+, GitLens) shows the same thing consistently:
they do not show it for the reasons in points 1-4.

WHAT I ASK

I ask:
(a) that the originating branch of a commit be recorded permanently,
even for fast-forward merges, with a structure that allows renaming
the branch without changing the hashes;
(b) that Git declare in the repository which branch is the main one
and which is the parent branch of each branch (the main one is the one
without a parent);
(c) that notes travel with normal push and fetch;
(d) that the original line endings be preserved by default;
(e) for the other points, an answer or a correction of the documentation.

If any statement in this letter is inaccurate, please point me to the
source that contradicts it: I will correct it. I can provide the
scripts that reproduce the cases (command sequences for PowerShell on
Windows, with images of the result).
I would like to be able to provide the extension project as well, but
it has not even started because of the problems mentioned.

Thank you for your time.

Federico Boccaccio

--=20

Informativa di Riservatezza / Confidentiality Notice
=C2=A0
Il presente=20
messaggio e i suoi eventuali allegati sono destinati esclusivamente ai=20
destinatari sopra indicati e possono contenere informazioni riservate o=20
protette da segreto d=E2=80=99ufficio. Se avete ricevuto questo messaggio p=
er=20
errore, vi preghiamo di darne immediata comunicazione al mittente e di=20
eliminarlo definitivamente, senza copiarlo o diffonderne il contenuto. Il=
=20
trattamento dei dati avviene nel rispetto del Regolamento UE 2016/679=20
(GDPR). Il titolare del trattamento dei dati =C3=A8 il Comune di Novara.
=C2=A0
This=20
email and any attachments are intended solely for the addressee(s) and may=
=20
contain confidential or legally privileged information. If you have=20
received this message in error, please notify the sender immediately and=20
delete it from your system without copying, distributing, or disclosing its=
=20
contents. Personal data is processed in compliance with EU Regulation=20
2016/679 (GDPR). The Data Controller is the City of Novara (Comune di=20
Novara).
=C2=A0
Prima di stampare questa mail, pensa all'ambiente / Please=20
consider the environment before printing this email
=C2=A0
=20
<https://www.comune.novara.it/>
www.comune.novara.it=20
<https://www.comune.novara.it/> - Servizi online=20
<https://www.comune.novara.it/servizi> - Uffici e contatti=20
<https://www.comune.novara.it/amministrazione/uffici>
Centralino: *0321=20
3701* - Numero verde: *800 668 272*
PEC: archivio@pec.comune.novara.it=20
<mailto:archivio@pec.comune.novara.it>
