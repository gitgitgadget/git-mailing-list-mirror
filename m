Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797009247;
	b=BqGV+EbGUmMbviIVKAWFsd9X1LHl1ORblQGqFaOBEb9+9yFMpGorynxzxalSPpMh4XjT
	 yyqQTrtLOBgsvuUMxUDRpVXIDs1ISsUV1C+NhMcCA+l+hpF9dAgFuOor5FI3sL6cTaIjI
	 WW7ujdUzYSMxvcW2R6JH3xV5kvLa8FQgDWNYAyJzcYVwZaJHqg4E2qZhSKqpWgeL/YCYK
	 PhjsZxXGLMVGzxdxex1vz0SFs58m3Y9fcPfUIdSjKzo4Afbo7crCthfSl8GJnXibiVEGG
	 I6BriclhZ0jZVCmjC2xXmnOxKXnuqByCR8kkgRUQSzeVv9/Uy/s7ChKFv2CSPSRhrAg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797009247;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=Wp1clKfzrwH/Gzz7NYMqKxXBjesmC2ZxrSqZJ5WsYnw=;
	b=iuV+P5Eqwm5/RH2Mqh4tA9QAxIfREahY1dImgMFQh7yQrjpzj5MC2MttenmuUzNssEJV
	 hWDz4SF427+P0aqfts9opjdO69lWAgGnGIqVg1skW8G33HVJ9jInLJUnzvEPj2JywVoEC
	 alBHyLNLJ/ByQegF434ExzbLuuBGHCAstWnQKvX6+GRPYBXOL6xs8CehZjdipj535lqgz
	 LRB9L1qa1EH6yzS3VcGj4xhz+gbHlLA0o1OzUlEVAGBlZyfqPNlVs0yxzxW1E8jFZPk6X
	 UIjWdGkkQgutcZYtJVaAK+TiWXIVF8J1JiRhr1cHf31YxFGtXFC/5zaPAkosYB+VMug==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0C+Fuyc;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8BDD606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 17:14:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8BDD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=y0C+Fuyc
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-33bf40b0c8bso2519756eec.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 09:14:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797009246; x=1797614046; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=Wp1clKfzrwH/Gzz7NYMqKxXBjesmC2ZxrSqZJ5WsYnw=;
        b=y0C+FuycvcOll4itE9tMP9+y0xFaQtpsi0N8xtn0hBQ3WMA38SoA5/hlaunoDgtiyZ
         tYAuH1tXbhbZnpoIux06/0ZB2qkETH2ANd36GdLszCOq6/vH8vyyhKkldhGBZs7uBHCA
         vCCm1kX6KJyC+21e1RhOBZ1J5p6qUNgokYTBcHHVZrVnF346fRjJqujeFApQ8XfKiI9s
         2lg9oiIc4IpRyAiiPAVJGXXk4J1/IOQ6XDMlXBvVEJF2zuEUuzJyXiJaLEYPkAy0WkYG
         WEzHmAHJn+NuQpvBUexJyU/neqhO7a7sqH0o9oSqwBYQ27QfstDi4wvi+zIsaIh2ow0+
         lBYA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797009246; x=1797614046;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Wp1clKfzrwH/Gzz7NYMqKxXBjesmC2ZxrSqZJ5WsYnw=;
        b=ShJKb98gvuLFGanw8s10Nv/WngBHFhMYBlA5P/Erkzy+DmmMXAQ9uPnoovEGwU4D10
         jVb0UwO1g97JfGG+/dWQK1hrb0mNX7KSzEjdA3qkXv6CWiVksxQQcBFV/LxXsBiA9jfR
         HiG/gh6Utby3bf2fViuhjh+gefqf0I620n9xdERJP8ShSytXGlskp1LJMyjqSNwqcN48
         epuqGxVfWI3zlw0JZCbZfmjKbHY+aUyp71i5fE7hj81E0ssVk2ahz6ks2338wjyimHNd
         AjRoHQmuMyxFfl0OVK+NLijAWJdkqIVf/gAyXQ2IGGE9YMDvJq7hc3Ky4d40tUKHzPct
         W+PQ==
X-Gm-Message-State: AB4q+uGuDGe5/X6V+gpUPe+5lfaZXhehQdXRJ0rZPxlWeiTQApc0iwQ+
	R0DuBfvMIvqss909NjPMTieA34ZLgsJcIhToybqRNQafsRoP9+XYDB2u4anE01LK
X-Gm-Gg: AZFdTZd06RamTrjy0vUnwxr7fP4eTxK8Rm6nwJzsFxPTSzVa76TU/UrsK4HrlEseBqt
	WFnwSr9Poq6kOOY8AuP/l1oZA2a3C7maoVpXSXUH+TR3Nwaw16eVQwk1UpWyIazQk3Lp+JYz7MZ
	pfNXtXxNwqNylD16ckP3EkhGdoLwDHV4a2AORm45FdWkmTQHjoKm9OoSlurxykqbCTqfr+KBikR
	xf35Siw9SssTOgxxdiA236iz5a1XzqQTvyeYW8w87TmtS1XiaMbisDuPp47nBQaYpjoRd2kjxke
	423dIT3Z8iMz0D4oL9rx9mdgKDLPlDJmLGsqjGvwegfeQBkYOQOsauGO5/CLJbGT+AsoBVPnVdK
	bM6W8TH9k2Nhd9J4HXc74CIwrYqkY7kP/2UxHmscQU/4VHrRp6IAm0PIHBfqaufdVxT2JYP5RoB
	vCVxVxd4+1oP+f9+RqxLjavlcjuhvZa6eEgYbrDy4UKjXmXPi4qxb9vyY/RcPQXuOqtredYUY70
	tKK3/IRcQE65UzSSdT4+odl0jN71K1CMSIaHEFVE+bo9/Q2Lb6TyLy8pkQWDb0b6B75gpsco6Ze
	vPlx9kZtLoKDInJ3RFeeMAswdJvPQoo=
X-Received: by 2002:a05:7300:818d:b0:381:c532:3d88 with SMTP id 5a478bee46e88-389e360e804mr3597732eec.23.1797009245809;
        Fri, 11 Dec 2026 09:14:05 -0800 (PST)
Received: from [127.0.0.1] ([20.163.60.217])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e7797598sm8348931eec.17.2026.12.11.09.14.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 09:14:05 -0800 (PST)
Message-Id: <pull.2358.git.1797009244.gitgitgadget@gmail.com>
From: "Ju Liu via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 17:14:02 +0000
Subject: [PATCH 0/2] fsmonitor: stop leaking path strings via strintern()
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Paul Tarjan <github@paulisageek.com>,
    Johannes Schindelin <johannes.schindelin@gmx.de>,
    Ju Liu <ju.liu@shopify.com>

A long-lived git fsmonitor--daemon accumulates hundreds of megabytes of
unreclaimable memory in busy worktrees because both fsmonitor_batch paths
and Linux inotify watch paths are interned with strintern(). hashmap.c's
memintern() inserts every unique string into a process-global static map
that never frees or evicts entries, so truncating old batches, flushing
token data, discarding unpinned batch 0 events, or removing Linux directory
watches never reclaims the path strings.

In a local macOS benchmark creating 2,000 unique paths per round and sending
a flush between rounds:

 * Before: daemon RSS grew linearly from 9,184 KB to 14,656 KB over 10
   rounds (+5,472 KB never freed).
 * After: daemon RSS plateaued around 10.7 MB across 20 rounds (40,000
   unique paths); /usr/bin/leaks reports 312 KB live heap and 0 leaked
   bytes.

Patch 1 replaces interned_paths in struct fsmonitor_batch with an owned
NUL-delimited struct strbuf freed by fsmonitor_batch__free_list(), and adds
a t7527 test covering multi-batch overflow, deduplication, and flush. Since
b1cebd7194 (fsmonitor: convert shown khash to strset in do_handle_client,
2026-04-15), do_handle_client() already compares paths by string value
rather than pointer identity.

Patch 2 replaces strintern() in compat/fsmonitor/fsm-listen-linux.c with
heap-allocated directory strings freed on watch and rename removal.

Ju Liu (2):
  fsmonitor: store batch paths in an owned buffer instead of strintern()
  fsmonitor: stop interning Linux watch paths with strintern()

 builtin/fsmonitor--daemon.c         | 56 +++++++++++------------------
 compat/fsmonitor/fsm-listen-linux.c | 45 +++++++++++++----------
 t/t7527-builtin-fsmonitor.sh        | 33 +++++++++++++++++
 3 files changed, 80 insertions(+), 54 deletions(-)


base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2358%2FArkham%2Ffsmonitor-stop-strintern-leak-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2358/Arkham/fsmonitor-stop-strintern-leak-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2358
-- 
gitgitgadget
