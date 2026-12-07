Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796672429;
	b=Zs3WDMlvwiBl9iseqvVYVk6ILmX9xb1Dh5OkRNZeL03wsRen0oP6p0t8JC39QcIwD+qE
	 nZjAPPeJt+tqvRciaJ0/MSMC6Wfgj8056tSfP/imXBQnJfq7ssYshsPdFPdgZZ08pIo0M
	 zi09wbbISH58jiafp5ri8iRed9+N3UjYEGvmO4Z/OSybVErSPHDzZmV6fhZeX58p8MuAO
	 LCZmzwkRxX67Wo5ZjQWc8yWbk1knoGK7yg1wIziRhkPmzz4l7cHmZZsj86huIDgdf3hxm
	 R9fNfDDhzai8mhGN3OpgARWMBgyzBFWCsgPY/vvukagSJlFMcMLEEkGEDXqLp4vFN7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796672429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=TKTUTEwHE6wmHgwobuyCwPz/NRY1tgcTiyGrIH68xZA=;
	b=t3XidlXe3ER6xmviSfPAWsh2ejf5OwSyutU4aAroGkPLBCaioxtitImQ7BQV8sCcwmcN
	 1oezyHMa4QowFWWmfqugvXj9zhXlth0AfGyuB5RVL2ByNy1cQq9R6IOsgwLe9klKkY9v8
	 22TSMjBL7ahUsJO400ivIgjsVDLzWcbKoEGaFztdemzNX/PLiZwjpydQ7Hi9bMCDSMD9/
	 5fMnzsV92hrg8uCYGWNsf7yZPG6x2rCliKCujdcuC/aZ/6TR6Cae9lgDrvpqj/iGkYlQg
	 PI0pHxPr6kuFtVt+Hth7QQu7h7XRCDk+f/xXAKg/mc+zOFVwL41onzTuE/mTq8KVS6w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnO+sFg5;
	arc=none smtp.remote-ip=209.85.161.43
Received: from mail-oo1-f43.google.com (mail-oo1-f43.google.com [209.85.161.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 23058606A33B
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 19:40:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 23058606A33B
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WnO+sFg5
Received: by mail-oo1-f43.google.com with SMTP id 006d021491bc7-70b875f6f13so3234794eaf.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 11:40:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796672428; x=1797277228; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=TKTUTEwHE6wmHgwobuyCwPz/NRY1tgcTiyGrIH68xZA=;
        b=WnO+sFg512acdsSbi2XMLEV43GXw7mhKhB1ulhW+LXzstAS6Yklvr7YesoSPPwl3YO
         tqWHorDi2tQA5HepQj2oQvCijh9AJO134D3mpEYPYoy60RkAeQTZwViL+xhXMqNKYyWK
         PbyduJpl7slUnUd3ygoa7Lx05hNBILn5V2OXNkNMyeb9bT1btxV3ds3xcPbKJtlihiD0
         QnqOjt76soEVTP14oHtrkCYGxASNOpAIRfUYgO+UD7nejbIYkzPBcfnUi26yKowJVDq2
         ko0jzp38En6RIT4Z7tUwXYqQVsybr4nPsFcr5cIA0Ww6vSPtIes30O9KtVQCt+gS0D1K
         bGdw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796672428; x=1797277228;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=TKTUTEwHE6wmHgwobuyCwPz/NRY1tgcTiyGrIH68xZA=;
        b=mruAcpDhSiWMtxKoToRmRZ6HMj6XNuaV5WCK1/tRJAeaim87hFDxpmoL6RyhBI1bbY
         2V/4qzuwg8btTsd8Ym4WenATqlIZr54UZNOr8QLKOawz8OPnIedPbjBhahI0oNjJhH2C
         1Kgizehek39awmJsGkhikN9KEE5U93SkwS//Q2VoBuUMqwlQlDqtxA55l0hRJa0nTIkB
         3drdRSsxUjFlMPTUK5fsDoV07bOhvP/MsxujzO2/HOlotmZSVDr8gb+9b08E7N9NDoqP
         RWTIRvgSiDjTJyxYXu+UYPXbdYx6v/ZqUJ19YQDk6uP+0drvx0l6WmNBMXEBRfS/Mp6i
         WfVw==
X-Gm-Message-State: APuU4Z99Jc/GOt3uMsDwDOf2ZHbEoi50qSwV63ht+xZLBTcm0eRRGzLd
	JE6OwSxzYzOiFBqSM4wfOvqpEIU/is4Mz4Or2WUL62ZVQgZubBOIR1lqcqUgKg==
X-Gm-Gg: AZFdTZdfsaAO7OgCLH4FuTDm5DArMK/6y6gQuGDbc9ycIqJXZ65V5yi3belvIVXRp5g
	lUBrHm+NZap259RTEOmbZb4iWS95jOUPYTWheOMQ0WQD02hHFaCgMn0oSXxfVKgxJzosK4GQilF
	CsFLSPvQGmJM/iK/B4C+05dYb7cBDra0LFDzmxDbngOEaFTI9lq3dJJgDRUYhqOGrD6OueKP8zF
	WfUqgJrOlJ4Acg+jc6pkcyzFfK+0LrFg1z9sEL+2tx8DMCkYSlF3OuxhM4NnZpyOtmZ5HG4OE08
	uE3cUm7VRnj1l7zt/hMd0pb13FK5xWkFF7jxhDMfoy9J1eYxCOQ9F6/nz86rMSIWvyP3Wnbou+s
	C/Ks72KyjZiMzQQlhg/Ega27FEx/Nt5HfiA/WqTS7rcBKfM5HM8bJIrnkPMIcjaUJk8DbwJA0RH
	qBjwtRjFYWFMRPnJiun6Jg+Yy1szeVABkyIUYS86+xSw9Cb0kZUiFM/CZbWEJzjk4GPmesUtOTM
	Lwybyg3LtJNRbgwvEuuelS6bUw8DjF3AaMfSzSwKU94/g2pD45sLvfjFEXQDxMlwvXhVnQFLqMY
	0N3Ffon9vLlaHqRHKt/dehnttZvKZV4=
X-Received: by 2002:a05:6820:1384:b0:71b:80a3:1041 with SMTP id 006d021491bc7-71bf1ac3234mr10004317eaf.5.1796672427873;
        Mon, 07 Dec 2026 11:40:27 -0800 (PST)
Received: from [127.0.0.1] ([20.98.23.169])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-4e3bfdb1747sm8615284fac.7.2026.12.07.11.40.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 11:40:27 -0800 (PST)
Message-Id: <817654ef5948f8f42fe2e4e7259c59a6887ee29f.1796672422.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 19:40:16 +0000
Subject: [PATCH 1/7] repack: do not filter non-promisor pack with
 --drop-filtered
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
Cc: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>,
    Christian Couder <christian.couder@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <ttaylorr@openai.com>,
    Ravi Mistry <rmistry@google.com>,
    Ravi Mistry <rmistry@google.com>

From: Ravi Mistry <rmistry@google.com>

Since 0c4142a25b (builtin/repack: actually drop filtered promisor blobs,
2026-08-14), "git repack --drop-filtered -a --filter=..." drops matching
promisor blobs when repacking promisor packs and skips writing a
separate filtered pack. However, it still passes --filter=<spec> to the
main pack-objects invocation that repacks locally created objects.

Because no separate filtered pack is written and old packs are deleted,
any locally created packed blob that matches the filter and is not in
the index is omitted from the new pack and permanently lost.

Stop passing --filter=<spec> to the main pack-objects invocation when
--drop-filtered is active so only promisor blobs are filtered out, and
add a regression test for a historical packed local blob.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 Documentation/git-repack.adoc   |  5 ++--
 builtin/repack.c                |  8 +++++-
 t/t7706-repack-drop-filtered.sh | 43 ++++++++++++++++++++++++++++++++-
 3 files changed, 52 insertions(+), 4 deletions(-)

diff --git a/Documentation/git-repack.adoc b/Documentation/git-repack.adoc
index ee59b76580..64295421bc 100644
--- a/Documentation/git-repack.adoc
+++ b/Documentation/git-repack.adoc
@@ -184,12 +184,13 @@ depth is 4095.
 	linkgit:gitrepository-layout[5].
 
 --drop-filtered::
-	Delete the local objects that match the `--filter` specification
+	Delete local promisor objects that match the `--filter` specification
 	instead of keeping them in a separate packfile, reclaiming the
 	disk space they occupy. This is intended for partial clones,
 	where the filtered objects are promisor objects that remain
 	recoverable from the promisor remote and are lazily re-fetched
-	on demand when they are next needed.
+	on demand when they are next needed. Reachable locally created
+	non-promisor objects are preserved.
 +
 Only large blobs are supported for now, so `--filter=blob:limit=<n>`
 is currently the only accepted filter. Because dropped objects must be
diff --git a/builtin/repack.c b/builtin/repack.c
index 71b3e9f56d..6c089c6faf 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -560,7 +560,13 @@ int cmd_repack(int argc,
 		strvec_push(&cmd.args, "--incremental");
 	}
 
-	if (po_args.filter_options.choice)
+	/*
+	 * With --drop-filtered, filtering applies only to promisor objects
+	 * handled in repack_promisor_objects(). Do not pass --filter to the
+	 * main pack-objects invocation, which repacks locally created
+	 * non-promisor objects that cannot be re-fetched from the remote.
+	 */
+	if (po_args.filter_options.choice && !drop_filtered)
 		strvec_pushf(&cmd.args, "--filter=%s",
 			     expand_list_objects_filter_spec(&po_args.filter_options));
 	else if (filter_to)
diff --git a/t/t7706-repack-drop-filtered.sh b/t/t7706-repack-drop-filtered.sh
index a1c475e4ec..d487738db1 100755
--- a/t/t7706-repack-drop-filtered.sh
+++ b/t/t7706-repack-drop-filtered.sh
@@ -1,6 +1,6 @@
 #!/bin/sh
 
-test_description='git repack --drop-filtered enumerates filtered promisor blobs'
+test_description='git repack --drop-filtered'
 
 . ./test-lib.sh
 
@@ -201,4 +201,45 @@ test_expect_success '--drop-filtered refuses to drop an index-referenced blob' '
 	test_grep "referenced by the current index" err
 '
 
+test_expect_success '--drop-filtered preserves packed local blobs' '
+	test_when_finished "rm -rf local-repo" &&
+	test_create_repo local-repo &&
+	test_commit -C local-repo base &&
+	git -C local-repo config core.repositoryformatversion 1 &&
+	git -C local-repo config extensions.partialclone origin &&
+	git -C local-repo config remote.origin.promisor true &&
+	git -C local-repo config remote.origin.url "." &&
+
+	# Commit a large local blob, then remove it from HEAD/index so it is
+	# reachable only via HEAD~1 (not --indexed-objects), and pack it into
+	# a non-promisor pack with the loose copy removed.
+	test-tool genrandom local-committed 4096 >local-repo/local-big.bin &&
+	git -C local-repo add local-big.bin &&
+	git -C local-repo commit -m "add local big blob" &&
+	LOCAL_BLOB=$(git -C local-repo rev-parse HEAD:local-big.bin) &&
+	git -C local-repo rm local-big.bin &&
+	git -C local-repo commit -m "remove local big blob" &&
+	git -C local-repo repack -a -d &&
+	test_path_is_missing "local-repo/.git/objects/$(test_oid_to_path "$LOCAL_BLOB")" &&
+
+	# Add a promisor pack with a big blob and a small blob.
+	test-tool genrandom pbig 3072 >pbig &&
+	PROM_BIG=$(git -C local-repo hash-object -w --stdin <pbig) &&
+	test-tool genrandom psmall 512 >psmall &&
+	PROM_SMALL=$(git -C local-repo hash-object -w --stdin <psmall) &&
+	HASH=$(printf "%s\n%s\n" "$PROM_BIG" "$PROM_SMALL" |
+		git -C local-repo pack-objects .git/objects/pack/pack) &&
+	>"local-repo/.git/objects/pack/pack-$HASH.promisor" &&
+	delete_object local-repo "$PROM_BIG" &&
+	delete_object local-repo "$PROM_SMALL" &&
+
+	git -C local-repo repack --drop-filtered --filter=blob:limit=1k -a &&
+
+	git -C local-repo cat-file --batch-all-objects --batch-check="%(objectname)" >present &&
+	test_grep "$LOCAL_BLOB" present &&
+	test_grep "$PROM_SMALL" present &&
+	test_grep ! "$PROM_BIG" present &&
+	git -C local-repo cat-file -e "$LOCAL_BLOB"
+'
+
 test_done
-- 
gitgitgadget

