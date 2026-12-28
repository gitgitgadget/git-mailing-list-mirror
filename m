Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798443784;
	b=0tpY6TplkplM0HYSA39mNpn3R8tii1sD9jIZasj+10Q1qnwkoq9Pk2C7M1LnnnKo/q0W
	 y6rk86bpWOCdKAXcn7dqPG0Czm8+fsb3wwmXi0MRun8GZGEaTSSDBroZxGFn6zoetspTE
	 5D4jDn7O0dPYhXX0bt+JZY0meBSg0a5RK4fs5QUc7+k8w2kWkRMZ/I2uv4bTDDWYBHjgj
	 MNSWZDghpMd0G2o28hyuE7shSPKfZUYyKYrSLVo3P1prLmu0h5SkWFIilHNAOgrsMXTHe
	 6av1Y/OKDpribfCK7UUXI4ncoGBMJEp7b3jCp0fdw91Zej/JFnm2sxynGXBjno1H+Bw==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798443784;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=A7ukvFCN7oPhcjLB+amkglTXQDwa0dnkRo++ocWuLwE=;
	b=1d9KXFrdYVmPj2ccAomTh1gWO+J5GP/+hX+lXTXHzpcGc9zvTjLY7H44pu/81drJro+D
	 BJd33AQDWNaF0MT+D4hYt4V5eZFoiNKH9hJybSUkxBccouMFxbCOb6ZZaoqjj6Pujhpc8
	 2FkLAUGqAJi6lLiCpEqFNdh9e8l7YC+8Jewf4pfVlIz5D+HZc9hO4W5x9E2dJDh/fHAEo
	 zhn2PbfqcrV+iQEHlf9J1jLF5+9snjk9y9lwRu90JkP7C6ujU+LiYU+0tK1NdLLG1enbl
	 kX199HRo15+Q7zfzWL22P8mMU+t9z8K6WPslg/kOrQcal8F74DIpNBEcCMsE9ZZlqNQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=none header.from=astrant.net;
	spf=pass smtp.mailfrom=astrant.net;
	dkim=pass header.d=astrant-net.20260707.gappssmtp.com header.i=@astrant-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LKYhplxN;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.178
Received: from mail-yw1-f178.google.com (mail-yw1-f178.google.com [209.85.128.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2FFE6606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 07:43:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2FFE6606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=none (p=none dis=none) header.from=astrant.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=astrant.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=astrant-net.20260707.gappssmtp.com header.i=@astrant-net.20260707.gappssmtp.com header.a=rsa-sha256 header.s=20260707 header.b=LKYhplxN
Received: by mail-yw1-f178.google.com with SMTP id 00721157ae682-8b90f99dfb4so45832727b3.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 23:43:02 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798443782; cv=none;
        d=google.com; s=arc-20260327;
        b=MeaI55VfBdAQbjgFBFllOy5W5ALHIKaFcGM4QtWx87kfhZ8q1vyOy9QxIGxeLr2Hv0
         HUtm4AN8X5f7sqoxODOxPBrQoNk21mn8q+8slGu+eHO5BI6L6S4NAW3J5+6yGkvcYQDU
         kttvdkzGjrVuunlV4lylOb951infyuiwtc3CfeTL/xaSvg6zrEX/leCTaF+BvcrvUdaM
         BtSk0prSaTZAyCmxN5pdEEJZhIn0iCSU9s+2spvd0hA/SO4TKGa2h1K3zlRyPMANSeQy
         B1MIPkLF9xzUHAZNBjoWMFzezY+tQ8TxdU6Q4WeZ70QqyQIJlDRgh6j1AjMeH2Aq+rEk
         tsrA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=A7ukvFCN7oPhcjLB+amkglTXQDwa0dnkRo++ocWuLwE=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=m3zJiu1Bjh0H2ZmdF2qM4X4e/Qj8XYDf+fTSmZEFkhRk8CmPAM94G6oLoqugJm2Nj/
         6m7YuigayWLemjDp5frRL3D/FKnCV6bDiGu60manXF5kFtR7wCNx8km+pDBxOGMDKG9k
         UAnGiaJvtW78ec/SFiDyTO0Jdkp3FGvTHSD+xY+LVpui376L2axYsPCyJrSvSt43u5gY
         zFWnVHBxbkAcg7Ma02dR/aHtw3fX+uf8Un5W3c86eYkXFO0tgkt9v3cnB0VK6LPydxvT
         Nxnu+tXOxbTw8v8dfQ/1HoibhGzoTzteaZc+sJZAUsTazOI+e7mNGad79VNntgkHnxML
         Getw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=astrant-net.20260707.gappssmtp.com; s=20260707; t=1798443782; x=1799048582; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=A7ukvFCN7oPhcjLB+amkglTXQDwa0dnkRo++ocWuLwE=;
        b=LKYhplxNlYZgNckhvWB3yPl/Q+JealqnIwWUHroeeFUOTAL9nEE64mAxIfRFE94Gwu
         aLrBKuNDNaE/SIxwas7tbZxBG/Ef41lelIskd5qsrZj/yDCZkbaGBr37p+upSS8USzLa
         u0bZAj7hmHNkPvHZ8ZltiEciKeh/PU8YqnkEJSOwH5W2Rcm2M3SSB0vT+BhgJZ9U2gxH
         jMi+d4GzyAO3LrzBb56pGv70tsiaAMypHEp2bTG5an+kL3GauraQsd5GeRucm3+QrCD+
         1ATsHcmm0UE7Szka1tLI5S0/p9BEgpRt0CrXUGYxB3CrIEVeTq69n+6p/tR/P51eecyx
         xPVg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798443782; x=1799048582;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=A7ukvFCN7oPhcjLB+amkglTXQDwa0dnkRo++ocWuLwE=;
        b=qZ0+Ve4h/g2k5BrL1DTbd1vNadnask4DFYHhby3dsqumkGyH5yodgr78R30FjaUGGA
         p9/10tI3PTJv7y/ycgL/d0WeowIYYnV1EQNLJdDznciDhKnyLUvf54hrwUxOfAIm+Oxp
         +uC1M+npV+2cgvkK/X+gd9tVXtIGX5wpWX53PwB9Zayhco9CQZaBXGyLnXjS++t1+qCL
         tPorL3oheWjReUVk17huUSESKw92TT1TWLTJeRWhTBignsuWEi56N+FUjczNxJPJAUIJ
         U1wPfO11VfE/VXkUhQgczBxDaJhHhn9QFCn/LNSXfNaNht17DI2gk0okYvizE2WZGab7
         3Axw==
X-Gm-Message-State: AB4q+uEi7mjVu/KJWA9hb0pUdiskYk9aUmYr68bMYxeo95+ATef+yyiP
	wUxwTlpbWdyl1j31CPOMlpEXMXgzs9LcHDbH3JIrsCceCto0drGxtY2JAMOpKZCo3PRUH/FOJ1i
	A6eUBQ/2pnW2+4UuLMGAmpG5oB75lWSq1fGXUgCBEJajpL2C3u+ZgUxLkliYJ
X-Gm-Gg: AZFdTZciTY3kLYcHgKPzMOeb3ppEjcuoOFv7QO98vJabaTM0wk555OpvR1JKJ1BFGeW
	hxjeL8/wHWc9fE2269ud77U7JphnXjbX/Gy49zsr9W5VYFOFCFPevZncR110BjNbmMe9gJhPkRX
	inVO+VHk3v3a57LTSbWaKJjBVDzUV4z0cp203Q529Coz6Ql1ZwE+84CcF2g+/mejlITBzyxFh62
	lpkXshXMlVyjScEWabxwrvAvAdxhy/8Ab9N/w//YYfJOOGN5Ge2NJHYmVed3i1TkuGHZrGoW1g7
	F6UH+vdRnizG3b+oHJoCBJQQ2jkoMyNrgOYVwsXXkk5shJKeAoEDJ5XWebn+ACqtsfD+YI96uNP
	2JhWxnulSrJMLhPYPxVRu3MZkWs2Qsa023qfganQNtYTjwARZnrDHrCj4lj7tNMzDEZGdg+6ks7
	ZhssAGnFGTx1Q=
X-Received: by 2002:a05:690c:d82:b0:8b9:55c1:533b with SMTP id
 00721157ae682-8b955c16285mr15562007b3.26.1798443781726; Sun, 27 Dec 2026
 23:43:01 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Nick Overdijk <nick@astrant.net>
Date: Mon, 28 Dec 2026 08:42:51 +0100
X-Gm-Features: Aa3M54p7uO64SNijt46wMY77_-dUaYfyeQD6uoOeA2_ChGk01Z8p5NF-e9Z3Ofc
Message-ID: <CAJhYd-dESacTL5bULjzmtcxDtLGTpwijAcHAqszoxZFD7OetJA@mail.gmail.com>
Subject: [BUG] fetch.pruneTags makes "git pull" from a local upstream merge
 every tag
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

What did you do before the bug happened? (Steps to reproduce your issue)

With fetch.pruneTags = true, I ran "git pull" on a branch whose upstream
is another local branch (branch.topic.remote = ".",
branch.topic.merge = refs/heads/main). The script below reproduces it
from an empty directory without reading any global or system config:

----8<----
#!/bin/sh
# Usage: repro.sh <empty-dir> [git binary]
set -e
dir=$1 git=${2:-git}
export GIT_CONFIG_NOSYSTEM=1 GIT_CONFIG_GLOBAL=/dev/null
export GIT_AUTHOR_NAME=t GIT_AUTHOR_EMAIL=t@example.com
export GIT_COMMITTER_NAME=t GIT_COMMITTER_EMAIL=t@example.com

"$git" --version
"$git" init -q -b main "$dir"
cd "$dir"
echo a >f && "$git" add f && "$git" commit -qm base
"$git" branch topic
echo b >>f && "$git" commit -qam main1
# Two tags on commits no branch reaches.
for t in v1 v2; do
"$git" checkout -q --detach topic
echo "$t" >f && "$git" commit -qam "$t"
"$git" tag "$t"
done
"$git" checkout -q topic
"$git" branch --set-upstream-to=main topic

for prune in false true; do
"$git" reset -q --hard main~1
echo "--- git -c fetch.pruneTags=$prune -c pull.rebase=false pull"
"$git" -c fetch.pruneTags=$prune -c pull.rebase=false pull && echo
"exit 0" || echo "exit $?"
echo "--- merge heads in FETCH_HEAD:"
grep -v not-for-merge .git/FETCH_HEAD || true
"$git" merge --abort 2>/dev/null || true
"$git" reset -q --hard
done
----8<----

What did you expect to happen? (Expected behavior)

The same as with fetch.pruneTags = false: "git pull" fetches main as the
only merge head and fast-forwards topic to it. Tag pruning should not
change which ref is merged.

What happened instead? (Actual behavior)

FETCH_HEAD holds every tag as a merge head, branch.topic.merge is
ignored, and pull attempts an octopus merge of the tags. Output with
2.56.1 (master at be38539fbd, "2.98.0-rc2", prints the same apart from
the commit ids):

  git version 2.56.1
  branch 'topic' set up to track 'main'.
  --- git -c fetch.pruneTags=false -c pull.rebase=false pull
  From .
   * branch            main       -> FETCH_HEAD
  Updating 9cedea1..afd7cfa
  Fast-forward
   f | 1 +
   1 file changed, 1 insertion(+)
  exit 0
  --- merge heads in FETCH_HEAD:
  afd7cfac2e4d2a7c070a19608ad88a85811a9fda branch 'main' of .
  --- git -c fetch.pruneTags=true -c pull.rebase=false pull
  Fast-forwarding to: 7dcbd4f6d49e956a58901af99d67f6d1ac4b1888
  Trying simple merge with db3880c7fc3e488d235d6785e90e19d7bf663d20
  Simple merge did not work, trying automatic merge.
  Auto-merging f
  ERROR: content conflict in f
  fatal: merge program failed
  Automatic merge failed; fix conflicts and then commit the result.
  exit 1
  --- merge heads in FETCH_HEAD:
  7dcbd4f6d49e956a58901af99d67f6d1ac4b1888 tag 'v1' of .
  db3880c7fc3e488d235d6785e90e19d7bf663d20 tag 'v2' of .

Here the octopus fails and leaves a conflict. When the tags merge
cleanly (each tag's commit adds its own file instead of editing f), the
pull exits 0 having committed "Merge tags 'v1' and 'v2' into topic",
and main is not merged at all.

What's different between what you expected and what actually happened?

The merge heads are every tag instead of branch.topic.merge. Plain
"git fetch" on topic writes the same two tags as merge heads into
FETCH_HEAD. With a configured remote the setting is harmless: the same
layout cloned, topic tracking origin/main, "git -c fetch.pruneTags=true
pull" fast-forwards to "branch 'main' of <path>" as expected.

Anything else you want to add:

fetch_one() in builtin/fetch.c (lines 2521-2526 at be38539fbd) does

maybe_prune_tags = prune_tags_ok && prune_tags;
if (maybe_prune_tags && remote_via_config)
refspec_append(&remote->fetch, TAG_REFSPEC);

if (maybe_prune_tags && (argc || !remote_via_config))
refspec_append(&rs, TAG_REFSPEC);

The remote "." is not configured, so with no refspec on the command
line, TAG_REFSPEC still lands in the command-line refspecs "rs". From
there on, fetch treats the tag refspec as if it had been typed, marks
what it matches for merge, and no longer falls back to
branch.<name>.merge. The "!remote_via_config" case seems meant for
"git fetch <url> --prune-tags", which git-fetch(1) documents, but it
also catches the remote that the current branch's config resolves to
".".

The documentation of fetch.pruneTags says it behaves "as if the
refs/tags/*:refs/tags/* refspec was provided when pruning". The script
does not enable pruning (fetch.prune is unset), and the refspec is
added all the same.

Please review the rest of the bug report below.
You can delete any lines you don't wish to share.


[System Info]
git version:
git version 2.56.1
cpu: x86_64
no commit associated with this build
sizeof-long: 8
sizeof-size_t: 8
shell-path: /bin/sh
rust: enabled
feature: fsmonitor--daemon
gettext: enabled
libcurl: 8.18.0
zlib: 1.3.1
SHA-1: SHA1_DC
SHA-256: SHA256_BLK
default-ref-format: files
default-hash: sha1
uname: Linux 7.0.0-43-generic #43-Ubuntu SMP PREEMPT_DYNAMIC Fri Oct
23 13:25:25 UTC 2026 x86_64
compiler info: gnuc: 15.2
libc info: glibc: 2.43
$SHELL (typically, interactive shell): /bin/bash
