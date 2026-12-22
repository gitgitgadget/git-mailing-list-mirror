Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797918420;
	b=ipW6CsUNweX+eV3qqvW1c6/uGcxQ4ZGZ+O7t+QvSk/hEdgmyt8rz1yRTrlzOH33aqihe
	 q8KsGrHlEhVZ5uJuZGR4d8nUlW4X/sMd/gbAobtmPQ1dvIgVnjvOVsMnIaJzRhJ0Yjh7r
	 CyMaGWwQI0x/Bo+5sZup/IkreQESs0MZOqUg3r/p8+jYzx0KNl1akenTiDYMw5jDtNT7x
	 Zi51jHFdF1lQPmnfkGgE3InpUAluHSfGpDMiThJs1q20f719EqmTWdqcAnGs3GpbbbBzL
	 qppc3cmp/2fTTLVf3WYKNLY5hZLQNS4f8nO97ZtS6US5QYve7MQVlQ1jHOrmyV2WjyA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797918420;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=mURFgYrTST1eF8iBaM0q8LOxMUgGI8T7oDvmy7X5o84=;
	b=cfJQzhTA/KFKF2TK1WiD1JLeWtQCVr0OO5YBO5wF6n0FXIHeiQAlu9xkPUobRuy/Ii3x
	 A2o/50Rx39un7eOs7EB4T259fD+GO1EQL0kbrMS2Wo6lwNKdajgv3ED6t3EbOMJZaRjqw
	 4escfWONlM1h+ezTyRVrofgLG5j6GA0SBiZeEPJO0qTE/ZEWTmAd2eq7hRGY2I93/n3DC
	 7f/IHr25A/Mv6iguJOUznyzAKCo7ZUvsr67KDxO+glyq/yClBwwqhNAyXLZrsQkkgS2iS
	 NNOHWwPdNggwSCu2zn29iQxWw2jVxclueyO7ojlQFU7m7odgPul46QhA6CjwzKEVrFQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=kitware.com;
	spf=pass smtp.mailfrom=kitware.com;
	dkim=pass header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=eS1NtAAB;
	arc=none smtp.remote-ip=209.85.222.169
Received: from mail-qk1-f169.google.com (mail-qk1-f169.google.com [209.85.222.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8B529606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 05:46:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8B529606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=kitware.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=kitware.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=kitware.com header.i=@kitware.com header.a=rsa-sha256 header.s=google header.b=eS1NtAAB
Received: by mail-qk1-f169.google.com with SMTP id af79cd13be357-953d77ea9dcso38375685a.1
        for <git@vger.kernel.org>; Mon, 21 Dec 2026 21:46:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=kitware.com; s=google; t=1797918418; x=1798523218; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=mURFgYrTST1eF8iBaM0q8LOxMUgGI8T7oDvmy7X5o84=;
        b=eS1NtAAB3+AJ2SzoTRcyY73eP+C34yIbi5gxiiQmzHV84IdrYIxtP5bGcezaDzD6Vl
         gwN/8Hga+jXewXpUrHuqXDmB+yvmQ7wxuhJLkqUT4QHu0Qx+1bPjlFcinBrbcR2srzut
         JrxTkSQiBZuPlBJggEHzdKcylDCV3O2tqEPfM=
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797918418; x=1798523218;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mURFgYrTST1eF8iBaM0q8LOxMUgGI8T7oDvmy7X5o84=;
        b=KMZl4D7ArzYcJewdIi7eMJHOjmTY1r6ZlVFhF1PE8wUc9hrjTiWPHOAQQCqwju5IXx
         sFboXXlHUNqIyIewCkgH21TM72gQuB9P0rgX8R5uygScGuD/VOqUM9AEK7dqmPynTDRS
         nmqAcI5Lwtf0TVFHxJPcbeLju64GXV5k02BYc49qPfogWGuVX3DLl7cTe7cKCiwIQsjg
         TgS5o12+YFVzp91KhGRSNHWk2fSVYkwxTe8ezt6L02+9i8+vgrpzUl1H8+vmtALeVXiz
         BYXR2qCMQH8KPhqE2mJ+KBa4HjvwXJs3iIGbgzT8ADApv2dNs7R/d7CNhFFkM2BLn9EZ
         XNsg==
X-Gm-Message-State: AB4q+uHILGHrgFsoW1kGg7mYUkCg+Tnm+umaIuvwIUxS51oh3eqvW0oa
	gIuxHZomCuSO9TgTtkl1ExTz6r2bsELzLX3g41LyGUSuRthsviBhxXwIpdUUgwGE9/fP/0K44Qh
	tAnFbhg==
X-Gm-Gg: AZFdTZe9vT5/XX66Am/eWSPVcdLuT4kB2Hu3ZXNcn2Y7R1jo63IuqCkT93D6iUUlPt9
	pvFIV7o8Ml+2h68j6PO0rmE758ZDhfnigs253KvxnQSYhE8nO1Z7PIFml9Hruc1pmzGXQFg20K6
	+BGAKgNwKXCCe0KbEAEbmB/v6d/dT160Ya6qo+IIcyJmVLNqjYKCD93oEkSfAkhd/OzsImRU9aL
	p/dIonOP4i85YNG3Yi2F1QrwnDyJP/CpdewgECZByV8PIWN/KfCGksViRcPfKBPWOsDppcj9dSa
	oBRpKFNWwmGCG23lTdsFo3XknleD1TXbL3SpK5agtY0vsArVbSZS14iVdrX1QzjhhLkqWoMzGoX
	3NBhuQnKVaE45jZIvI4Xj+qQh/fzrqQ7GhfVLHMd9GzruiTWqlENPrV/2B/gAjLSQS83jFs+/8t
	0BnFdCL3cW9ZutZ5cI46VNf+knKmO8iMx2QZd8Jh5owosuol3+SJtYdIMXrNMD9FHIqXjkEa1R0
	hRZZ/AaSBJmY1TIU0ChrWqJMjEyBBO4e7/B26BtLpsTdrEUddA8zdl9UzPnTrF0e1nJkFOy0QoY
	r1Q7ksrBhy/RvVGdi1FCPO3VhPNiNwPRbZXKOA==
X-Received: by 2002:a05:620a:1a1b:b0:954:2c88:dd05 with SMTP id af79cd13be357-9562c6ca6b8mr155954785a.42.1797918418391;
        Mon, 21 Dec 2026 21:46:58 -0800 (PST)
Received: from localhost ([2603:7083:85f0:25f0::1bb2])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246eb40b69sm71720986d6.0.2026.12.21.21.46.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 21 Dec 2026 21:46:57 -0800 (PST)
From: Ben Boeckel <ben.boeckel@kitware.com>
To: git@vger.kernel.org
Cc: Ben Boeckel <ben.boeckel@kitware.com>
Subject: [PATCH 0/4] describe: traverse in topological order
Date: Tue, 22 Dec 2026 00:46:42 -0500
Message-ID: <cover.1797912638.git.ben.boeckel@kitware.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <ZNffWAgldUZdpQcr@farprobe>
References: <ZNffWAgldUZdpQcr@farprobe>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

Hi,

In the interest of not having to make another rc0 hack-tag again, I've
finally gotten back to tackling this issue with the help of Jeff's
pointers to a more performant solution and an agent to cover all of the
bases (I would certainly have overlooked that v1 commit-graphs are
insufficient). This is a series of patches. Patch 1's commit message
describes the situation and solves it (with performance penalties for
no-commit-graph and v1-commit-graphs). Generation comparisons are only
used when a walk encounters non-linear history. Patch 2 adds `const`
qualifiers to some callback function parameters. It can land
independently, if desired.

Patch 3 uses corrected commit dates from v2 commit-graph, computing any
such missing dates in-memory. Patch 4 allows v1 commit-graphs to provide
traversal information while still computing corrected commit dates in
the cache. I kept it separate to keep patch 3 focused.

LLM disclosure: I used the agent to take my prior code and Jeff's
suggestions to turn into working code. I did iterative reviews to split
and structure the commits. The agent discovered the v1 issue and, while
I understand the gist of the diff, I can't say I know the APIs involved
in getting there. Essentially, the strategy is to do the same deferred
generation number checks as before, but additionally do commit date
corrections if they're not already available in the existing commit
graph as well using a cache (created as-needed).

Performance table of `git describe dedf87b3a1` in VTK
(`hyperfine`-measured over 20 runs with 5 warmups). Times are in ms:

     rc0 tag   Commit-graph     Pre-patch       After patch 1    After patch 4
     --------  ------------  ----------------  ----------------  ----------------
     present   disabled        23.3 +/-  4.6    367.2 +/- 14.4    369.1 +/- 13.8
     present   v1               2.6 +/-  0.1    387.0 +/- 16.1     23.1 +/-  7.4
     present   v2               2.8 +/-  0.8      4.2 +/-  2.0      3.2 +/-  1.5
     absent    disabled       106.1 +/-  3.5    383.8 +/- 12.4    395.0 +/- 14.3
     absent    v1               8.5 +/-  3.2    386.9 +/- 15.0     23.3 +/-  6.8
     absent    v2               6.3 +/-  0.1      4.7 +/-  3.2      3.6 +/-  1.6

Note that without rc0, pre-patch got *incorrect* answers (v9.2.6-4196).
rc0's presence makes it v9.3.0.rc0-56 which is at least in the ballpark.
With patch 1 (and patches 1-4), everything reports the correct result:
v9.3.0.rc1-54.

Thanks,

--Ben

---

Ben Boeckel (4):
  describe: traverse commits by ancestry instead of commit date
  commit-graph: take const commits in generation getters
  describe: use corrected dates regardless of generationVersion
  describe: reuse v1 commit-graphs when computing corrected dates

 builtin/describe.c  | 33 ++++++++++++++---
 commit-graph.c      | 84 +++++++++++++++++++++++++++++++++++++++++--
 commit-graph.h      | 16 +++++++++
 t/t6120-describe.sh | 86 ++++++++++++++++++++++++++++++++++++++++++++-
 4 files changed, 210 insertions(+), 9 deletions(-)


base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.56.1

