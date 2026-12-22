Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980390;
	b=TxC9odZGaK1TW6XgNkGznNtPAwN41hRWFGPrrV2Owzq9GQMR6rzKy4x4BpwE9sIpiVKK
	 Lhx3yqfwQwu2r5+s5JX7vk7mjllL8kBhAwn0AOI4mm/IfIsfFpBCBcXDmKAh8pG+ZF423
	 SPCaRov1d76szjLKle8PfQ2x6pe4uCVQRk7+k4G5C5RN+Vl+NPybQE7ts5u+cUF84TpCC
	 E1eWAFJKIm1MwUxdvsOymiu+WClKF+chaq1qoCnMy1Wk1xVPKzD7mGVUA8Ol5RcCYfnsx
	 xNAqNNRtadiLyK//ebcgYR3wGUo0FGa4Yn+roYImp8jyaioBKSGZDW/wU6pA9mzsvug==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980390;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=q4LZdSn7vOGFs2G+Bg0sik22RyimpXv3uhxkKqDfEWk=;
	b=HFs24pGr7lCyZR3fzkobhu/ZoNzGD6z+rvcZ+zjRBX89nSdsh7erDp0zNLfMtEd8LSai
	 MKnNmcZnIqyDq6sDZe6FgV9B4WDfMqVG40/oClXl7EKndbRhKLxcCeD9e1nAJDpItPyW8
	 WI2xxQZz+a5PodqbvT7mHvOY5y8ayGNS6wBK0QX/jfcJFeZUeQJZCpOYv0u+I1eogQZ4v
	 yKUNNIGGtbnpRDZ06hYc1lfUaRR7VCQeVi9f4iOF4JcF0pGdmISF7vcB6uZnSIjlYLRVs
	 Fy2tFCBnAPMrS7hC4DZy7vouLHxGJlzHKdLfjitkgp6i3H9co8vkUhf/paH92xbtXjA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiMfj0zJ;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A6F16606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A6F16606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FiMfj0zJ
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-5608e3fb9f5so14729121cf.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980388; x=1798585188; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=q4LZdSn7vOGFs2G+Bg0sik22RyimpXv3uhxkKqDfEWk=;
        b=FiMfj0zJ5npY96TXqiy2dMPZw03n6PG4nRY/TsVo35GIBLg2PA4zk0ouMJEnS+Ph+3
         Zcl9PPcyQS7Wne5KeTDqUIpQrKWRRaRh/ouI03NK7u9EehKzxAL2FJ20RIwqMbxeok+g
         bmYt6A9en78cF88KP4uUCX58oULs2GgCUCAQKypZpE80/3KKjcNAHYUt2sXN2UIirpLK
         lZrnPY4hHgxglXSoW8bjp0DLuFJgc7pz0itIVcl+kxwgP76Yti2dRrhLjz09ZmTjBC7b
         jbHpTs4Ggy59Qx/sZoOZVa/6ueOSvbPsjkv9hByBPjZ8YIGktJZGlIzIzJ9E6gjA2vjW
         czjg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980388; x=1798585188;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=q4LZdSn7vOGFs2G+Bg0sik22RyimpXv3uhxkKqDfEWk=;
        b=2SuOc4K+GKM6Bd+LGdfq6eWext2B5FIX6HVqBE9yDqWDWsO30sp7JyB6Z4E2LtPDrk
         XP6u0hkBcKzQBki5Vi2NByEys6P+hPEKa1GGTn2P430fcemyDn9xkuBzgzIDADAHCCFs
         AZSrtcKlb3xGlevZ52EZKLQAGAKThiLYm574Qv+nD0Y1H6hImyuKJu9WqCLDtaTcYOkc
         tUubukpqhf3MehNpURSmP+C0z1pULYthZXfOwAUdrGJhrf3eUdtQN3WCqANLalTwBbLv
         cYJfnonYsIkNJ8yNQJ+M+1xZM6mDlreTYXVE0wQAbYbDqtP+LmFBWO4m5+FFKHyz7wMP
         NzSw==
X-Gm-Message-State: AB4q+uHe9z1Hy2MzbTeyYLhjYrc3G7oA7gvD9w1uCvCBySm7NlwtI5YM
	wNcpA6IFi3dXAhgAf4/4vwn7fDgsWEcBmaokMsONXL17qcgGu2YahxxL0hGUWg==
X-Gm-Gg: AZFdTZfv0j16RSqcqj10GRzEHG08KoZ525r/3lOSPU17f/SOLTFIwcUVc1CPDN9IYBL
	vlGqPnYPee8sNEoXlgthyr/7LnVPmishXLYU7dR8iYD5zcAx40/NYb/xr3dYHahbp9mTExH6X6K
	ME03UscaLlzXY8ijL2fwP/qI3hK0jszWq13AMGsp/MQYl/aUgryKzKIydVkB9ckG64Qr5JgLPAx
	OukNyl4qLXo34xsI/nfcsS25YdO6ptYVOr2C23m3nD4n7SHIE/Cf/i211ablTDGQRXgO2b3iWvZ
	YR79dbduG7BWn2TUG1+ToNeh6QIF4kknujzOu8sFtGUpmtX24ivmkBVw9SCiVpe0N54EAGZutZY
	y5sgF0W7NhQphWrGjki2SUBI7/Xb0T9gPQYg/GnwZBDaxbcu08FAwLniR720MRD0PPlOy3CuuGI
	9KOzSpPEyRHpdeQZaSISZI9wU+mtdqRT1+/DXn/MiOTrKBhbJdDvLPhc4V6a4BNl0/wrIu4Qu6M
	Si/nnrVBw+HsnYD1YpYYZ1LciEU+vejr8pjsPBQ9KOHSJPVVGxfLVXjqacwdlb4fFkOU9PI/VvS
	RZ8hxq+fh08liIMFbuVdJDRQ8fA7qF+YLaUk5gtSXg03qpp+7So/PEM3
X-Received: by 2002:a05:622a:356:b0:533:33ed:c39d with SMTP id d75a77b69052e-5608f3be230mr66791371cf.7.1797980388547;
        Tue, 22 Dec 2026 14:59:48 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id d75a77b69052e-5606a63b11dsm101166691cf.7.2026.12.22.14.59.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:48 -0800 (PST)
Message-Id: <5811b489772b2e12ec237b231349d8cff4f88ec8.1797980386.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:40 +0000
Subject: [PATCH v18 1/7] fetch: do not apply --refmap to a refspec with a
 destination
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
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Matt Hunter <m@lfurio.us>,
    Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

"git fetch --refmap=<map> <remote> <src>:<dst>" stores the fetched
ref twice, once at <dst> and once where <map> sends <src>. That is
harmless while --refmap has to be typed on the same command line,
but a later commit lets a remote configure a default for --refmap,
and then a refspec that names its own destination would have no way
to say "store it only here".

Apply --refmap only to refspecs with an empty <dst>, which is what a
bare <src> is shorthand for. A refspec with a non-empty <dst> is
stored there and nowhere else.

The opportunistic update of remote-tracking branches through
remote.<name>.fetch is left alone, so "git fetch origin main:tmp"
still updates origin/main.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 Documentation/fetch-options.adoc |  4 +++-
 builtin/fetch.c                  | 31 ++++++++++++++++++++++++-------
 t/t5510-fetch.sh                 | 12 ++++++++++++
 3 files changed, 39 insertions(+), 8 deletions(-)

diff --git a/Documentation/fetch-options.adoc b/Documentation/fetch-options.adoc
index 47dea1de8e..54c5c8f671 100644
--- a/Documentation/fetch-options.adoc
+++ b/Documentation/fetch-options.adoc
@@ -239,7 +239,9 @@ endif::git-pull[]
 	specified refspec (can be given more than once) to map the
 	refs to remote-tracking branches, instead of the values of
 	`remote.<name>.fetch` configuration variables for the remote
-	repository.  Providing an empty _<refspec>_ to the
+	repository.  A ref fetched with a refspec `<src>:<dst>` with
+	non-empty `<dst>` is stored only there and is not mapped.
+	Providing an empty _<refspec>_ to the
 	`--refmap` option causes Git to ignore the configured
 	refspecs and rely entirely on the refspecs supplied as
 	command-line arguments. See section on "Configured Remote-tracking
diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698..0ee252e353 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -274,6 +274,23 @@ static void add_merge_config(struct ref **head,
 	}
 }
 
+static void map_refs_without_dst(const struct ref *ref_map,
+				 const struct refspec *refmap,
+				 struct ref ***tail)
+{
+	struct ref *unmapped = NULL, **unmapped_tail = &unmapped;
+
+	for (const struct ref *rm = ref_map; rm; rm = rm->next) {
+		if (rm->peer_ref)
+			continue;
+		*unmapped_tail = copy_ref(rm);
+		unmapped_tail = &(*unmapped_tail)->next;
+	}
+	for (int i = 0; i < refmap->nr; i++)
+		get_fetch_map(unmapped, &refmap->items[i], tail, 1);
+	free_refs(unmapped);
+}
+
 static void create_fetch_oidset(struct ref **head, struct oidset *out)
 {
 	struct ref *rm = *head;
@@ -530,8 +547,6 @@ static struct ref *get_ref_map(struct remote *remote,
 		filter_prefetch_refspec(&remote->fetch);
 
 	if (rs->nr) {
-		struct refspec *fetch_refspec;
-
 		for (i = 0; i < rs->nr; i++) {
 			get_fetch_map(remote_refs, &rs->items[i], &tail, 0);
 			if (rs->items[i].dst && rs->items[i].dst[0])
@@ -560,14 +575,16 @@ static struct ref *get_ref_map(struct remote *remote,
 		 * which has FETCH_HEAD_NOT_FOR_MERGE, is not removed
 		 * by ref_remove_duplicates() in favor of one of these
 		 * opportunistic entries with FETCH_HEAD_IGNORE.
+		 *
+		 * A refspec that names its own destination is not
+		 * mapped through --refmap.
 		 */
 		if (refmap.nr)
-			fetch_refspec = &refmap;
+			map_refs_without_dst(ref_map, &refmap, &oref_tail);
 		else
-			fetch_refspec = &remote->fetch;
-
-		for (i = 0; i < fetch_refspec->nr; i++)
-			get_fetch_map(ref_map, &fetch_refspec->items[i], &oref_tail, 1);
+			for (i = 0; i < remote->fetch.nr; i++)
+				get_fetch_map(ref_map, &remote->fetch.items[i],
+					      &oref_tail, 1);
 	} else if (refmap.nr) {
 		die("--refmap option is only meaningful with command-line refspec(s)");
 	} else {
diff --git a/t/t5510-fetch.sh b/t/t5510-fetch.sh
index 5b27f1d5bb..38185e192d 100755
--- a/t/t5510-fetch.sh
+++ b/t/t5510-fetch.sh
@@ -927,6 +927,18 @@ test_expect_success 'explicit --refmap option overrides remote.*.fetch' '
 	)
 '
 
+test_expect_success '--refmap is not applied to a refspec with a destination' '
+	git branch -f side &&
+	(
+		cd three &&
+		git fetch --refmap="refs/heads/*:refs/remotes/mapped/*" origin \
+			main:refs/remotes/custom/main side: &&
+		git rev-parse --verify refs/remotes/custom/main &&
+		test_must_fail git rev-parse --verify refs/remotes/mapped/main &&
+		git rev-parse --verify refs/remotes/mapped/side
+	)
+'
+
 test_expect_success 'explicitly empty --refmap option disables remote.*.fetch' '
 	git branch -f side &&
 	(
-- 
gitgitgadget

