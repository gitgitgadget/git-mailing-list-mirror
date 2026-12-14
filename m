Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797267072;
	b=Ctyl2UlyN1QZY2Fadnp+81CMpI5I/+VP36P+n1pn9NatPr5WG1nxX3h0o94jNRPtyZ9m
	 yJPmwp8lSFqzXFbfudN8aEPVD8sLKyTOeElgZM5qqQmmSMCFQZQDjXKScjVUDqEoRrKXa
	 Usgkbcf16uyv5k7UcsFLJ1/F0O/mSdENTZqa4oM/9l8QF1HBeKbknQt/yKBjb9ekXqLVw
	 S1jT0QVjCOSPdbEuiEuWalVYItSv86FFjGugnk5Gzza2Vdl85+OZ9dGd2sZj0jvMElPvg
	 hLJ8DNqlg154WPNDjus8DcLIiTzIz0WIYAd8HsjJLWxbdp/xy/8/RVP/A5PGRSi38CQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267072;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=sY1VlcpKHnlcsEhyr0KqfRV1c1ZeBHTD5VE9cH1Ii9g=;
	b=w4QQ27hHkz2lA0X9WwCNEx5OZ+mt8Z9Ijc4XKD0ZSX2B/LaXdA3jebwYRddPfA93asJy
	 yKMH+vNU/OdtBJW3rbIZsXrL9n0AfImcwt0Eg8M/mjE+ltYlDuRoq4Fxg8NdmzlrUuNXc
	 MYnrXRjq+I01UD4W2YMmNvpEEoYRT23b+T+o/RUScYD26cqee4VNUPRKUbmo8LduzEhAb
	 0Grpo+ZAr9CJl+MutG/4tv4w5IDbjUk9e2A9VDVLe29GL0wGOrwH1HlBmW48HcN1ZKpLi
	 H2D20K2gVMUFjRX7ax48aSlCjH6LnqZ7ECeGudvQQE6cen/5tukOtqXOKmvuUi+B9hA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd8tcR9r;
	arc=none smtp.remote-ip=209.85.128.41
Received: from mail-wm1-f41.google.com (mail-wm1-f41.google.com [209.85.128.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 049F5606A339
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:51:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 049F5606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Cd8tcR9r
Received: by mail-wm1-f41.google.com with SMTP id 5b1f17b1804b1-4bd88ecdb6cso4169295e9.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:51:11 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267070; x=1797871870; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=sY1VlcpKHnlcsEhyr0KqfRV1c1ZeBHTD5VE9cH1Ii9g=;
        b=Cd8tcR9rRAw5HsCt2/FwgRs4jmM8kmsp45pGo06TRwYpvdrGJglZKcyShZG/U7iHBz
         EZqTKM7jIvJYH84r3QdcficMkchK0/gag5PZCVQYAgiiKaRVbw3WvxufqK42nAKwgMf7
         E5Lv43wzcK/FvhyNk4OCBQiKP+GOFLURm0zL2CT++snTtje6aX66P+US2xkjl8dAZqD6
         iu5g1M3JY0owyY5VgHHluUnOsHuYGH99TPChBy/46lNfsXS4R83MSpH3eq0yE3DvRrkA
         jHtDJs6wRmLV8rRn2mQc3J/xF8lJ2YnnB5/T8jPHeZyhHnxAode2WTAZa7TE888rZWSW
         oz+A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267070; x=1797871870;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=sY1VlcpKHnlcsEhyr0KqfRV1c1ZeBHTD5VE9cH1Ii9g=;
        b=DZQsKeng+6bY4+3zO4nCBfj3E4shchh9de6DaU8bfCEMX37ukvbzejAxkj9FTaEnac
         BWXb7beI7CaSewhlvbuOVrxTDDfB1/b777Af5Z2epahQCgROk+aRzmB7whjkz7ygysXN
         L27b484Yio+7M66gp4PCvZklWRciC1qrPxE0+4X/E4WFtTeyEV0gi9EsKLCpwbs+tXO9
         WdKB2aR4xrwDOSAVw2xi9uCLLZWDYIXp+rAKQLJ76GQ3Q1mxFUrAQae+mPITmAI0YlHM
         wgzHLRnzs3DSEJLXnixnLsW2luI1wiiQoD0K7oDKl8r8Oru0r6/ppKlftnc5hnlvKyiK
         TG3w==
X-Gm-Message-State: APuU4Z+A0jjymmivYLLKLFWjaYaygPOWBRbE10i86wG7wkFVK0QPcW/J
	cdftch8FvykLqSN9Z7ovOZ6pAF5eEj2WJZBXorHkdkioaCb87wEaYDs8+9RS2A==
X-Gm-Gg: AZFdTZeiS+tLacFwVV+lhB9OMdjPg4BzgLso+rJcUFVFk1+ovFM3Svq46788mmWFbrl
	Ejlcdos+sgbplV+Dj0t5OXEZqH3sV12Yadfy4kMu7YybUl4KkOO4uPKar4AMrghjOh3sv28fWUj
	2Flq4u17iP0dksDT0n5cIipmnMhk1sQDHnnD1XYp99QNKsDyBogu0RyJhcJscm1BDegTueBW4z/
	Z/c7aW77ODLlmBm8EzOThFBbK9TTBpsxbqujS6shvBcdSWq/ntQMQ6qMon+nI01nqyVI67jq9iz
	Ezts3ZSVi2iqFgeMEATNG57DXrXZzBU7AymSg3nh5gsD5EkbtkQ/OPaEfmX/kSKYOr+p7XgkeG7
	2ck5O1JvEEI9KRqmmm6Gdj1xvpfp/3RxAFWm8SiEY7R04ZP9/EbYxjwrhqfdh6iq1GojNF/rwoQ
	oQhuj0iGKCvth0oGNNP1vgwHgr4Lzf/nPzqZ9tW8CVbavC8nPKXpREh+imoQkS3MhwznMkGSjEc
	vNwf4sGu9Hxae2Zuerc2XhgCp7M0XL1kwJDjlsW6XG4xHTofPtDBm0qK0/2pK3Q769m9VETAhYw
	4rYR+PLM0MtjdXvtFkK2C9FZtg8NvwIirLbr9j8rgAmLpZ9xiUU01MDPos2pYZRXMbDPdtZc4Hy
	64EQ2SwWBhFIw56rz+sPIRZVM2g9jTt5ENoVAapn+zreRgfT5LkkiJbdWfuouV94IZU8BlBsGqp
	1bH1UTb+XnSukfRplHCKnI39bZhuVmENVsLJT68D8=
X-Received: by 2002:a05:600c:37c4:b0:4bd:813f:558a with SMTP id 5b1f17b1804b1-4bd813f5824mr74884785e9.13.1797267070150;
        Mon, 14 Dec 2026 08:51:10 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897a1a2csm11134385e9.10.2026.12.14.08.51.09
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:51:09 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v2 1/2] notes-merge: use size_t in write_buf_to_worktree()
Date: Mon, 14 Dec 2026 17:50:49 +0100
Message-ID: <20261214165047.2377520-5-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261214165047.2377520-4-christian.couder@gmail.com>
References: <20261117174353.1158905-5-christian.couder@gmail.com>
 <20261214165047.2377520-4-christian.couder@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The write_buf_to_worktree() function in "notes-merge.c" has an
`unsigned long` size argument, while its two callers from that same
file:

1. write_note_to_worktree(), and
2. ll_merge_in_worktree(),

both pass a `size_t` to that size argument.

Since c6a4629e32 (odb: use size_t for object_info.sizep and the size
APIs, 2026-06-15), the first caller reads the note into a `size_t` size
before passing it on to write_buf_to_worktree(). On LLP64 platforms
like 64-bit Windows, where `unsigned long` is 32 bits, a delete/modify
conflict on a note of 4 GiB or more therefore silently writes a
truncated note into NOTES_MERGE_WORKTREE.

The second caller passes the size of the ll_merge() result, which is a
`size_t` since 81db32ddce (Merge branch 'jk/xdiff-size_t', 2026-10-15).
That size cannot be truncated as since 1c93cc03ea (Merge branch
'kn/safer-mem-arithmetic-in-xdiff', 2026-10-16), xdl_do_merge() errors
out if it is greater than LONG_MAX.

But we want to get rid of that `size > LONG_MAX` check in a following
commit.

To fix the truncation issue with the first caller and to prepare for
getting rid of the check, let's convert the size argument in
write_buf_to_worktree() to a `size_t`.

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 notes-merge.c | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/notes-merge.c b/notes-merge.c
index d361e70a48..4b010bcfc0 100644
--- a/notes-merge.c
+++ b/notes-merge.c
@@ -310,7 +310,7 @@ static void check_notes_merge_worktree(struct notes_merge_options *o)
 }
 
 static void write_buf_to_worktree(const struct object_id *obj,
-				  const char *buf, unsigned long size)
+				  const char *buf, size_t size)
 {
 	int fd;
 	char *path = repo_git_path(the_repository, NOTES_MERGE_WORKTREE "/%s", oid_to_hex(obj));
-- 
2.56.0

