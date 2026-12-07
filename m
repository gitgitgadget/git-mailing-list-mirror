Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796654302;
	b=tsj97mFgtFyDl9u64q8rpT+44YKoNEV7/3/TZziyyulPemGedm0Fl6/7iKs5gPeW7drl
	 cMACHBBKzXg8Z6g0yQN7osNeNS0PVcWu0viw+UxBwUHPCeE0lH/3NSVNOxirxHcAZfSji
	 T2P+tW/qFV9II4DM24S4Br9+seVeTu9LZy7BcXYimanBPwAu8bqQm6CNNd60RR+asie1x
	 ElEkRYrH+QiZf7oI7WmYPf1BIgCMwRoMb95CIBpe0IFNizhFnMzGdNbEVioQDl292I34L
	 CkdNiuRS36yiyOARzyzXi+L9d6JaTG8vQ8XaVI15wv/2rS1wwsWNpBJVOmdnDyGJvug==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796654302;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Content-Type;
	bh=ttrUtLk14YOA6oMKLR7l+aBD0CJOkjwX8RmP2KbJ5+U=;
	b=op65dK3b8pCEjsML6D0R6Iz3p4yv14svC9n1KMjLot9MmeIi49MLcXo6k0QNQNOvE81l
	 /rLZt8JmUAjxXjjIw52DKQgnoliZhFq6XwSXcSsq3b6qSM6T/HkWts7GN6dmZK2kZVNQk
	 UmOj0D7KqD87tjuECvuhG+5UJeIcj4IL8pn8KhE/sA+i15CH5HCKuRsTwJf27C+1on4iz
	 b7ZpSdZq1j4TL8iEqgjBjdZvsh3qT1fyTVyjeJ77vo+KnqOcO2tXPpfYxAYgsqvqLFHF+
	 YrT1UWyoP3+2YzgccMQYqPZWQCXk3wSy/yTgzAC+ApVHkYn0v0MN7yCo+qLU4y56vsA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxAm+ZlH;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E3E4606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 14:38:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E3E4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=MxAm+ZlH
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e18ee32ab6so452781b3a.2
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 06:38:21 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796654301; cv=none;
        d=google.com; s=arc-20260327;
        b=Dbri2q6ihK5Y1n9icWk9ah6qE82xobsNC0ZhODCvtWHvcMKurCUZgz1i5t7Vq1bLSv
         2I5mpc3t8il8K0dqwrWiZ+P8d6hclmylE+JLgsc9Xy20v5tUNSEgGOeJhuj65vTFHt9L
         zvszsxW4YWmHCuqKG9pbB1cXhx1MVJ5ZqY1sBsJ2QHRwlI15YnVZoT6GOtP1kbFLbCDI
         nrrWd11JK93VORTXj47Et60lD9bdVZ2dqY8j7m+XHXq38wfVgsiWvg5LiiiFQa+XxjmS
         Hua/b0NqBPTGW/8Ndsd5GQkbeuPqU1/Gd3hSEiQIPzerTpB/FFNPc6gZSuV7vd3wD0F5
         F3Kg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=ttrUtLk14YOA6oMKLR7l+aBD0CJOkjwX8RmP2KbJ5+U=;
        fh=AdLvfp5rDLFEqEXBqPWoMWgsTSDK6pd8NZNu0VEubK4=;
        b=rriOJo2ioMNV1KgfrpHwdYVvKXyqHFqzl2rqYLxtDT4zISj9P9GVGUHM+ybk2F+KqB
         MBlCra9Ppe4/C8JJ1ko+jOzdB2EEpqxjKkf9SW0dQfqdi95SBUUaF6P5789xrFHZSjLM
         mcAJI0YYyQTGdcD5iTHAtGhl+IVWGtUpBVr6J25zCZUKUyuHi0tLJAsVzqLcvwPnQSgI
         1YMpJxBMrDfsogBBGv0eqNt6Y9HPHBKzPBapLKmmzB7RL+oRGAin4bE24aYNM0dWs1Lw
         DatSBPlXNCK/v25blJG89HtXyDtZEReV6ZaEhDqo/HK7ZMXaqcFoODs/8dmaoIo5nOxW
         Fx0w==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796654301; x=1797259101; darn=vger.kernel.org;
        h=content-type:to:subject:message-id:date:from:mime-version:from:to
         :cc:subject:date:message-id:reply-to:content-type;
        bh=ttrUtLk14YOA6oMKLR7l+aBD0CJOkjwX8RmP2KbJ5+U=;
        b=MxAm+ZlHeHzfxmhvBTA0z6ovOxPaVjxnfO06XEoYypCFxt9mRJ/c3VUoRWwS9TcEqm
         WnVDQqDYbSkE6X9RErTY4qjqvNAhW1TJ+kl+JC45sz4bls19ur68QKiaNYTWhZ0JMlov
         rG0XK4HwwytrJshFMIb2w7Qd2bEeaSybs4Xc8vrdd7CBrPbHYLNtAoxRkNVOochE5DEQ
         TmStA4PL/U+wxQjNNad6Fwnm5ddDH5xaFZyJL6h+53vrAUco8k1YD6jlyevTEQMM6j0f
         iYHs1VWswmQQu/jyVXNquGlQbG62/5Jzx3O+uGubw4s/SzqXlKRYnodLOOiF8Lp0Qdl+
         qVrw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796654301; x=1797259101;
        h=content-type:to:subject:message-id:date:from:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ttrUtLk14YOA6oMKLR7l+aBD0CJOkjwX8RmP2KbJ5+U=;
        b=og5P528xlztlISnIdDMEum9l+GfIFCSIcPM5J8bBV+87qyqf4g1GaEk6A0fsWck5qg
         ZRQHtFGVyL8LksBM6uqqp1FGsHytk1qUhRDZCdCL2oedOpmo4VFXTS3ucM5+3w8gD1lq
         rHWclbJPzhlOy6JCzFmgKa6dT8aUsq+eKoSNDaNwKbtqQ8FzeOHowqzkLWYc2FZCA4O0
         gWwYqmLmZGRNWoVIKiMm3fkdtcci52f5WzY48mVAH7ryKb43pXymRVYWuKHwjhw1Dl9F
         nNnoxy7fG+wRBvUPXlie/DOy0eHB1hI/uQ8o4Ba2g+ieoPmZ6SynT689MSz126Y1VJNc
         aiCw==
X-Gm-Message-State: AB4q+uHNEBPkx/JWidHGfmnwxp5Ma1MuCmd4Uy6x1UK6tV83JMEfdu7y
	EtQaa3WJqVFlRowshjl7Y07U6WeRDNFCk742td/cyrE4Ob4g9pH9D+FLIpOZiUrs4z35RXUeRBj
	1XSnHiqq9EJ85YASRXMyir+2+9wW4L3+/e0Pf
X-Gm-Gg: AZFdTZe5V+ulKrve2fuGt2DpIYpntCvr6mrrtYl6CktgMikbkKZxVQU6p3+gaW4NRhG
	bN6FRMycHmw5MnWtUttlUKHtLtaql9EWnljgpDKsJXxfGwbk2XUATVrarCqOHnwHbCpHFaqlUCf
	EbZR0g8N3R1Zdu+00FCk6tZb/UKQR7U8QIq+U3YVddAkezbP7S/IANGsY/JMm6uSn3SFS7EWw21
	hTF5bCVbFcuFincr4OVwKNvZqPxeCCH9kuXpJ6INF3rnbislAe2hhPnRTtCdnyXUsjoBvf7CQWg
	90aXunOTizFE1bYuU4mmHG8OVcGOuMOWPv2xQCBgfse3DR5ChFzEHSUtlzKfdiICcu3u0XszRNu
	c+0QTy4JFTu1BFVMm1h7peOXiac/S+d+IV3wYhw==
X-Received: by 2002:a17:90b:3c45:b0:3b5:4162:368e with SMTP id
 98e67ed59e1d1-3b5e0636800mr10232289a91.25.1796654300267; Mon, 07 Dec 2026
 06:38:20 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Ahmed Omar <ahmed.o.omar@gmail.com>
Date: Mon, 7 Dec 2026 14:38:08 +0000
X-Gm-Features: Aa3M54po4CWHwagdeP10XtX87snzJQ0IokRZmgDHMrH5bDHN5nO-2sRBWqM2fgA
Message-ID: <CA++0dypqojnftMA6diSXtbLxnRxCbJ_FTw0Ufg=gwWazJBjygw@mail.gmail.com>
Subject: git log --follow on one file is about 100 times slower in git 2.55.1
 and later than in git 2.52.0
To: git@vger.kernel.org
Content-Type: text/plain; charset="UTF-8"

Hello,

in our daily operations we observed some huge delays on querying git
log history caused by the bundled git version, details below:

Summary
On one private repository, git log --follow for a single file takes
about 1 minute 45 seconds with the git builds bundled in GitLab
19.6.2-ee (2.55.1, 2.56.1 and 2.56). The same command takes 1.3
seconds with git 2.52.0. Almost all of the slow time is user CPU time,
not disk or network time.
Environment
Host: Linux (AlmaLinux), GitLab 19.6.2-ee (self-managed), Gitaly on
the same host.
Repository: private, about 38,000 commits on the branch tested. It
uses an alternates object pool. The repository is on an NFS mount, but
the timings are almost all CPU time, and repeated runs give the same
result, so the storage does not appear to be the cause.
Git builds tested:
git 2.52.0 (system package, /usr/bin/git)
git 2.55.1.g6353e6b (GitLab bundled build, gitaly-git-prev)
git 2.56.1.g47cf345 (GitLab bundled build, gitaly-git-master)
git 2.56.g3aa3d8f (GitLab bundled build, gitaly-git-mvcc)
Reproducer
Run as the user that owns the repository, with the same -c options
that GitLab passes to git:
git --git-dir REPO \
 -c gc.auto=0 -c maintenance.auto=0 -c core.autocrlf=false \
 -c core.useReplaceRefs=false -c core.bigFileThreshold=50m \
 -c pack.allowPackReuse=multi -c midx.version=1 \
 -c core.fsync=objects,derived-metadata,reference -c core.fsyncMethod=fsync \
 -c core.packedRefsTimeout=10000 -c core.filesRefLockTimeout=1000 \
 --literal-pathspecs -c attr.tree=HEAD \
 log --format=%H --max-count=40 --follow --end-of-options BRANCH -- PATH/TO/FILE
Replace REPO, BRANCH and PATH/TO/FILE with the real values. The -c
options are not needed to reproduce the slowdown, but they are the
options GitLab uses, so they are included.
Timings
git build
Wall time
User CPU
Commits returned
2.52.0
1.3 s
1.2 s
24
2.55.1
1 min 43 s
1 min 42 s
24
2.56.1
1 min 48 s
1 min 48 s
24
2.56
1 min 50 s
1 min 49 s
24
The same file without --follow takes about 0.07 s with git 2.52.0 and
returns 27 commits, so the slow part is the --follow path.
Each timing above is the result of one run. Repeated runs with git
2.52.0 gave the same time (1.3 s).
What we tested that did not change the result
Running with a clean configuration (no global or system git config)
did not change the time with git 2.52.0.
Rebuilding the commit-graph with --changed-paths did not change the
slow timings with the bundled builds.
Question for the maintainers
Did a change between git 2.52 and 2.55 make rename detection under
--follow much more expensive for this kind of history? We can provide
a minimal reproduction, or run git bisect on a copy of the repository
if that would help. We can share a reproduction on request, but the
repository itself is private.
Notes
The bundled builds report development version strings
(2.55.1.g6353e6b, 2.56.1.g47cf345, 2.56.g3aa3d8f), so they may be
snapshots rather than release tags.
