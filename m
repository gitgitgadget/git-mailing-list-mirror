Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797014255;
	b=y+hqA4yze+zeoa4RHIz1X87QUnDsiQ3Qi6dSn2K8SMYxDy5aABPb41nAa5z5cIhvYz5r
	 CpXPbM2CJe2Sa+1ePXQJp1qAm5are5pWnjQCoswQykAY+8xk8D+d13Y9DSCt+djYPuNtS
	 pzZLGKsPdw4xjrucYsz05m2o+Y8V5yUYjxrrLYEiWxo8h76UThR6/LiNxMoZgJCXyyMN3
	 lAED2BUAPHAdgZye53gmyteM/quU91hz6U2AN3Z34v9iiBiyIaT5ah2dZyQCPxZVQobGg
	 3am7Ci9gbAv88X48P2WUrCdPlqKguYyPp8dbvIXvfUrxDl0wERpIKDfxu1c5sw1W1hQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797014255;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=lvZGUH8GHMTNZQE69HoUJ5mIDN2HtEv4B5A5PfUTPws=;
	b=CjCIYWrh4Fjg1Peq7OpVyOOVdz5eEX8AsFVJsFN5I/CxY+SqrAoQ2PAEWW28B19kz4zw
	 xKseMC15/ZKegx1zsI80H5m941TqJ+4vq/EFXq1KhLVjV5hcoqYhS4qZf/wAboWp8LErK
	 9Z0O+q3hAdzPsTGqofpeWcA+KUpojgUiIFeFDxXzoUowxC4xO4ZjQ+PrP6wEIVIgDohaW
	 T2iJ5rPstPXcgm4f1KrnzjhOEs6wzyVbrMtSha65HMqMoHYycoFrla1/Q5/w4zgg7251k
	 Gtwt2heYHnsCl1ZeAoXRqkdkZ/W7zlJm7jtUimi82zfLPRK2YjKdUYeX9bE9eghhMQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7gbQgfl;
	arc=none smtp.remote-ip=209.85.210.179
Received: from mail-pf1-f179.google.com (mail-pf1-f179.google.com [209.85.210.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0B86606A32D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:37:34 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0B86606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=K7gbQgfl
Received: by mail-pf1-f179.google.com with SMTP id d2e1a72fcca58-8e292a53ff5so648737b3a.0
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 10:37:34 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797014254; x=1797619054; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lvZGUH8GHMTNZQE69HoUJ5mIDN2HtEv4B5A5PfUTPws=;
        b=K7gbQgflQFUrslYEJvk+XYBSejyAHLxiltSpJ7nwPuZTiNiz7tKfES7G9ccbjBp47s
         MBpMDoBQq9TCPXKJtS0z5TlhDk/KHgC2+e3l/5vMitME8SMzSxT64FuD1amd0CbRMxc5
         rDDoOIebu1IqrX2NpQGbiRlwzDYPoI85wCznz689qLWI9u1CgX8dlbG0L1ANCQ2lezcE
         /80NV7J2B1lsZ56hLhyxd+s6H8cHMpyUlaS1GzwaJk9Hg4+YfgbWdQoqbMtl/UZQ3R2P
         z1fzzUUTeQKGnICaJgyID49CmvTGv3D3sNZPZaQUg4qyrKjW/H2NX+8ZZ6vpxJqgfeRo
         VkGQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797014254; x=1797619054;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lvZGUH8GHMTNZQE69HoUJ5mIDN2HtEv4B5A5PfUTPws=;
        b=BzFTESaUiyMZw/870MfiNSy2qS2i1euzquQRa6wQTNZVuShAasNOPBH5srzHqVB6Vj
         kkuoFU82bj7zNm54AW9tylfAPbzelBMKIEcfWeULlPtBjT3kFw7UDDbHIJwsDgtETnk4
         V7bQlqg0k4/QhOgL8UD/yzHVOHz39T/wXCqyVvf4kT+WEQvLVOMI/fIh8UW573N0L5XF
         IjJ5R+RRQnsDy2NkuZYtoMsaIQf3lx0dxO8Aj+92wV5JPCBfcLdV5hNSU19H9GcnWx5B
         VApKrdCBE1uwqsatIiz9tIOIx6nobdwhHXGbeWqhBBFcIWLSns4MJwUZQab1L8nDOP6e
         VQaQ==
X-Gm-Message-State: AB4q+uHlrDJSezGtTcPCW74bq845modrsUJC9+oFc5nb2dCZqbD8ecw6
	Z8a8oCk8xA7kuBjDfevniy8LHtIy+LPAI4gRI0qiqyQ0FMDs4JEci/yj98UJZt0t
X-Gm-Gg: AZFdTZdUserw5hfHs40baFx2ZxkwKAD1wdq4OFbp5RXiefxwjYAucKk34FxH4Pxs6YP
	wy4QgjxQPCf8Q+FCSOTSD7yg8V74l2IDZswm7Ipas6Je1Y+vYsnWifduzrdmXePn0ik5SlMXAmV
	sr8GdPjOxk6aUvgEsqbJWaqGZxp6UMtmWo9tQIl3yMGc1QE9m8FEoihdvs90awNFfg4o2M0SsAd
	HqJAoAEEREOI8bh8pElNrAGelSZGiXuILNhRA02ShL2vI5ztkbA9n1dH50NmU/2SCjZFG4hVgm5
	vNOvWsNB0Eh+2zYdpiTU7H5EAmVZvDDtWoGnhATd0d3/TmTM2jia9BRyfzb0uYDLU8OUDKqm4RF
	Fyy278nNbYb2gWS20WKfRbtWUEx4sr6ZU96Wlk1MFrNul8Qcrx4iPZcXeOYIXnunXPr8yDET5tq
	JRyfuF2u3VicPgEPFCTzM/14UHD9Z+zrhuMzgZXuU46GJVz3AdKNGQjGDN8fTBEVUEcviAZ1AmU
	luyReCB+DpyOndLKGgIIrPZLUgcQY9tua0Ax7S4l8UfaTlAK5tefSfip9vX5xt8NJfV3PlMVsKz
	bwxP5/YueKCvI6TA21k59u5eGlpiPDaVjPVow25HY4KiFWBhn7TVF4vsVI4JkfF7TrjacxFcxgb
	DShW6og==
X-Received: by 2002:a17:90a:e7cb:b0:3b3:ae0b:4e01 with SMTP id 98e67ed59e1d1-3b8ba693fe5mr3223106a91.13.1797014254011;
        Fri, 11 Dec 2026 10:37:34 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-24.us-west-2.compute.amazonaws.com. [3.42.157.24])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf0024c1sm4757737a91.3.2026.12.11.10.37.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 10:37:33 -0800 (PST)
Message-Id: <82ba33901df896c77fd285d92b69ba4819dffa8a.1797014251.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
References: <pull.2352.git.1796672422.gitgitgadget@gmail.com>
	<pull.2352.v2.git.1797014251.gitgitgadget@gmail.com>
From: "Ravi Mistry via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 18:37:25 +0000
Subject: [PATCH v2 1/7] repack: do not filter non-promisor pack with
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

That pack-objects invocation also uses --exclude-promisor-objects to
skip promisor objects, and --indexed-objects protects local blobs in the
index from filtering. Any locally created packed blob that matches the
filter and is not in the index is omitted from the new pack. Because no
separate filtered pack is written and old packs are deleted, that blob
is permanently lost.

Stop passing --filter=<spec> to the main pack-objects invocation when
--drop-filtered is active so only promisor blobs are filtered out, and
add a regression test for a historical packed local blob.

Also move the check rejecting --filter-to without --filter upfront next
to the other option checks so it is decoupled from forwarding
--filter=<spec> and fails before repacking promisor objects.

Signed-off-by: Ravi Mistry <rmistry@google.com>
---
 Documentation/git-repack.adoc   |  5 ++--
 builtin/repack.c                | 14 ++++++++---
 t/t7706-repack-drop-filtered.sh | 43 ++++++++++++++++++++++++++++++++-
 3 files changed, 56 insertions(+), 6 deletions(-)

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
index 71b3e9f56d..fbdfade87a 100644
--- a/builtin/repack.c
+++ b/builtin/repack.c
@@ -289,6 +289,10 @@ int cmd_repack(int argc,
 	if (dry_run && !drop_filtered)
 		die(_("--dry-run only takes effect with --drop-filtered"));
 
+	if (filter_to && !po_args.filter_options.choice)
+		die(_("option '%s' can only be used along with '%s'"),
+		    "--filter-to", "--filter");
+
 	if (drop_filtered) {
 		if (!po_args.filter_options.choice)
 			die(_("--drop-filtered requires --filter"));
@@ -560,11 +564,15 @@ int cmd_repack(int argc,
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
-	else if (filter_to)
-		die(_("option '%s' can only be used along with '%s'"), "--filter-to", "--filter");
 
 	if (geometry.split_factor)
 		cmd.in = -1;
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

