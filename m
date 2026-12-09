Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.46
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796849805;
	b=p+9lPaH3vVYdiEbvuYmtLu+mQNXjSCCXBRPjG+Oa89lgncpKjwQEZNL/k4OiSP1EkYq/
	 53obj5PAuyuiS7tjADXob8thtc2r56MiNaSZskpKGanhzA+ak72HYkad1s4R7cMBm2ToR
	 fAMY1ALBeEK24JHKRWQNMU8dMhZqiIPlgQvEDocZrdbYRla0TfORDScA+xixKiTBath7w
	 67na4MqOX1q11dE7EhHs800xAxsfr2jHH7eBHN7xwHg6A7mU4LCgJVYFGGZ+cDklLFeU0
	 xWK5f6vfF94EH/Sa2rrRHCucnfUNHzwZIYFlF0dAtiZjvAucfrY/TPrIyKS/YW7loWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796849805;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=lqNJohLBoRyC51sX3cVqAeeBJ5+y5MCE4+vf1TbUHio=;
	b=hqvrUadaGBJXyonvbdfzXCRPU4h2dsX7G480K1i48zluBgr2Jwslp+Ny9p71It8eOA9t
	 XP9HzQgCk2yuHJ/u2YyvAbbIQcuEiaNEegJwC5j3R13AQ63uLPxhNhspHLgkapMrKeEim
	 cGz7PTUPP0JHm+1Y/wrpVBykuRsdMMfgNq6Zq8pcVb4TZB1+SOX+e9kTEQ6ctpFDkiv3I
	 /GAQUlDPOfkrG918A3EBtDRXEx6cQrMRNSRaHnnEeh7BEb2xeSqMwxC7O4KoxeCAeqPTa
	 T9+vMF18Qq90Lek2wW0DgoTdmPcLSPjwHANPJC5i36lxNl7Xx0wBV4TUtP6CCVGtwkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohSa9tSS;
	arc=none smtp.remote-ip=209.85.161.46
Received: from mail-oo1-f46.google.com (mail-oo1-f46.google.com [209.85.161.46])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C8518606A686
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:56:44 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C8518606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ohSa9tSS
Received: by mail-oo1-f46.google.com with SMTP id 006d021491bc7-702dedeb70dso814404eaf.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 12:56:44 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796849804; x=1797454604; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=lqNJohLBoRyC51sX3cVqAeeBJ5+y5MCE4+vf1TbUHio=;
        b=ohSa9tSSlmIx9UvLIMmjoMLWcaTk0TdzjDRR6uofZh93DVBnr0QuE+YDFGCXkSM6qh
         X8zAdnVmZHsBDNBH5AnzqMRDsD1fpeyfbR+PqIcgTPoNZMo4ufRbW+iolM8dTH5S5gAW
         ZbXYpQns5gcv7p15+hWiP0U8Bjn/ZDlJocX5YfQe4zRujdnWjhRJpHdeNbQ481l8KPji
         fzV9y8xhCckbD5T+J3H0PTpGEB6ClbUARmCCXX787rOFYzXC8XXBHG5O+Nowd7OraCLK
         HqH8M4GdUJ6euO3jaZe/4qqNYCjoXujSPgrwFUoY+r0N2sU06m3MoA4Wujq0D2ephPeS
         X/XQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796849804; x=1797454604;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lqNJohLBoRyC51sX3cVqAeeBJ5+y5MCE4+vf1TbUHio=;
        b=Mk0z4x5/ImmvbniBC80VCQQGpDp5O+/Sljn+ehkIWCjDFAkfUq9N3jIXjVm3D4GxYg
         KzEdEggoSDppPTdD6E2XeKY6TvzuBfihb6EBLbhk9whHvzzkg18NcWpswzAdGdZIw3bZ
         1SWRo4Zz/SG894ur2yxT55VqrClfzYN1f10kUMC7UjsDLUjoEVDXItUey6iQkAgucyxF
         JK6JrHtZ9l3e4MfNTY32Wljct6bXwwp7dl4WiSt0Sdqi0M1353ElXehcNod0aQy8IcSQ
         OCYQsxG0eXBPv5XPkcZ+78uQZ97l4GsMPSdhcCD+f1tMn5fX0n2zHQZcgKz9j262GbJb
         dhnA==
X-Gm-Message-State: APuU4Z+/X0GA2HlUvt9GKIKKJCdHaSJRjPQ08fL7N8ralSvUJ05PxQK8
	b5Tlw0Afm4V7BHs3iLA76pCyhrxTEu7YaNqpVdGPRnT9+5luc+rK1J/ytjVVqQ==
X-Gm-Gg: AZFdTZeZBHZHrxWbSjzuszYl0Y4dPKkvoZaWnzcnOS7GkQD0I4Wz1/BX2NLNb6KdNNA
	fgcqflmBLJ65CLUr/qaw1I2OWYuSosGyNGOA9kqE+sgfl7cnRbyJKOlPIoGonQ/hW9KyDBzBAms
	lvfpgM21Ru8MrSyJpbtcNoRcxs9UTIZ8eWMGQZ7g2rv1FSadJQ4iCxTgCT7/yxde1sRGeBa8es3
	cwFp2fTyCniB8L8sgqrm6fHXnDv8ToZIDawBiW+1X0KqaDfZ8TaxX5cwC1+3fwW5M9TKF63ZQY0
	nIxofqqVZr2JwU3FzuhJskk6Rd+uvzAsecyN7UTGLj/Fmd3J5ddTcsIPetVfHjCABaZ6AEFCNwL
	qDT/mAr1gkg8dn0xgtY7WUiCk+edopz4BdGZR9qBnV3V9Ftl+4sktZ2tNTPWEspEHT4M3WcnjTY
	IPtB/GOmB96RTtvmXGYnwmqU+JdxX95fWfSNUUKXDEEw7JC8wKs8HXMDhdR/FjYc27z2+xx2m2H
	nQ+JZAvT4r5saI9HvXCKIon+PYvlcaXGmVI2Hm4JnMAI2TB6Lb+JCheuMLiCAAF1UcgShHiD8b+
	/MCtEu2sg8w8RacO4g8DWjdUIWNCF9vwWIfE6P1Sry7Z0H1mw5WZ7sCBLUK3bSV0a+8qbCj+WB6
	sBmNpM8ttvlyD
X-Received: by 2002:a05:6820:16a5:b0:71b:bfdb:a87b with SMTP id 006d021491bc7-71c29bbf3bfmr3129391eaf.41.1796849803734;
        Wed, 09 Dec 2026 12:56:43 -0800 (PST)
Received: from jtobler--20250820-SHC54.localdomain ([136.51.44.64])
        by smtp.gmail.com with ESMTPSA id 006d021491bc7-71c2ac67b49sm3317456eaf.5.2026.12.09.12.56.43
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 12:56:43 -0800 (PST)
From: Justin Tobler <jltobler@gmail.com>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>
Subject: [PATCH 5/7] log-tree: recreate temporary object directory per remerge diff
Date: Wed,  9 Dec 2026 14:51:50 -0600
Message-ID: <c3868a455b9b61bc62dbd3fdf2ed31d8eff2f73a.1796848278.git.jltobler@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <cover.1796848278.git.jltobler@gmail.com>
References: <cover.1796848278.git.jltobler@gmail.com>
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

When computing a remerge diff, the objects written while re-merging the
parents of a merge are staged in a temporary object directory. The
directory is created for the first merge, its contents are discarded
after each merge, and it is only removed once the revision walk
completes.

A subsequent commit converts remerge diffs to ODB transactions. A
transaction can be aborted to discard its objects, but it cannot
discard them while staying open. Prepare for this by creating and
destroying the temporary object directory for each merge instead, which
maps onto beginning and aborting a transaction per merge.

Recreating the directory for every merge is somewhat more expensive, as
each merge now has to create the directory and rotate it into the list
of object sources. The following benchmark computes remerge diffs for
3000 merges in git.git.

  Benchmark 1: git log --merges --remerge-diff -3000 (rev = HEAD~)
    Time (mean ± σ):      8.708 s ±  0.288 s    [User: 8.318 s, System: 0.323 s]
    Range (min … max):    8.340 s …  9.112 s    10 runs

  Benchmark 2: git log --merges --remerge-diff -3000 (rev = HEAD)
    Time (mean ± σ):      8.807 s ±  0.268 s    [User: 8.276 s, System: 0.461 s]
    Range (min … max):    8.515 s …  9.190 s    10 runs

  Summary
    git log --merges --remerge-diff -3000 (rev = HEAD~) ran
      1.01 ± 0.05 times faster than git log --merges --remerge-diff -3000 (rev = HEAD)

So while we do pay a small price for recreating the directory, the
difference is likely negligible.

Signed-off-by: Justin Tobler <jltobler@gmail.com>
---
 diff.c     |  6 ------
 log-tree.c | 16 +++++-----------
 revision.h |  3 ---
 3 files changed, 5 insertions(+), 20 deletions(-)

diff --git a/diff.c b/diff.c
index 6f92c97c1724..f91629d47a17 100644
--- a/diff.c
+++ b/diff.c
@@ -31,7 +31,6 @@
 #include "merge-ll.h"
 #include "string-list.h"
 #include "strvec.h"
-#include "tmp-objdir.h"
 #include "graph.h"
 #include "oid-array.h"
 #include "packfile.h"
@@ -7511,11 +7510,6 @@ int diff_result_code(struct rev_info *revs)
 	struct diff_options *opt = &revs->diffopt;
 	int result = 0;
 
-	if (revs->remerge_diff) {
-		tmp_objdir_destroy(revs->remerge_objdir);
-		revs->remerge_objdir = NULL;
-	}
-
 	diff_warn_rename_limit("diff.renameLimit",
 			       opt->needed_rename_limit,
 			       opt->degraded_cc_to_c);
diff --git a/log-tree.c b/log-tree.c
index 6fca377ed190..a9026a417688 100644
--- a/log-tree.c
+++ b/log-tree.c
@@ -1037,16 +1037,11 @@ static int do_remerge_diff(struct rev_info *opt,
 	struct commit *parent2 = parents->next->item;
 	struct strbuf parent1_desc = STRBUF_INIT;
 	struct strbuf parent2_desc = STRBUF_INIT;
+	struct tmp_objdir *objdir;
 
-	/*
-	 * Lazily prepare a temporary object directory and rotate it
-	 * into the alternative object store list as the primary.
-	 */
-	if (opt->remerge_diff && !opt->remerge_objdir) {
-		opt->remerge_objdir = tmp_objdir_create(the_repository, "remerge-diff", 1);
-		if (!opt->remerge_objdir)
-			return error(_("unable to create temporary object directory"));
-	}
+	objdir = tmp_objdir_create(the_repository, "remerge-diff", 1);
+	if (!objdir)
+		return error(_("unable to create temporary object directory"));
 
 	/* Setup merge options */
 	init_ui_merge_options(&o, the_repository);
@@ -1083,8 +1078,7 @@ static int do_remerge_diff(struct rev_info *opt,
 	strbuf_release(&parent2_desc);
 	merge_finalize(&o, &res);
 
-	/* Clean up the contents of the temporary object directory */
-	tmp_objdir_discard_objects(opt->remerge_objdir);
+	tmp_objdir_destroy(objdir);
 
 	return !opt->loginfo;
 }
diff --git a/revision.h b/revision.h
index e5dabd18ce1e..afbf83e20fab 100644
--- a/revision.h
+++ b/revision.h
@@ -391,9 +391,6 @@ struct rev_info {
 	/* misc. flags related to '--no-kept-objects' */
 	unsigned keep_pack_cache_flags;
 
-	/* Location where temporary objects for remerge-diff are written. */
-	struct tmp_objdir *remerge_objdir;
-
 	/* Missing commits to be tracked without failing traversal. */
 	struct oidset missing_commits;
 
-- 
2.56.0

