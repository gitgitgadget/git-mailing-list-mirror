Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796201169;
	b=FqnxtVr8NcwsphR88s9F9kb8kC/92nevAkDk8ZXwibBnQzcHjDMm9Qy/y4p44f6wL/q1
	 PjlUM231DvDCHjYjLZYylR388JAVrgWTgPYZU9NEOsq4c5x5cWkwuqWeXhct2Waj3mkrb
	 fH83BNtx0C22x1wezb91yOkQrrukS4xKFg/Rf74PQOY1taZcFOajaDyqobU2hU5L8fL6P
	 471Z16cE8kgOZXuF87mZWWxvPa0XFlsqnLrrp2x+Mwxux84ElZqWuuk8QVT7lWCmOkKFK
	 ejJw4C1USQHC0+ooha2yCDWBIPTMaiSc53g9OuCPMyFby3p5SohgvMTZC5YNRoNZT2w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796201169;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=0sm8xgEKhH0Ir5XlURkp68uj8sN4T68r9x3d2QlpTOs=;
	b=QNWH7RsXTGiFiBAN0F98YbC2oLode2MNuSSPdtahsKw/Mlx6PrVCSsOCF4GQ+j9JNrcG
	 iLuEcCu26dy8XGJgQQwN6sAxVytJPmkMj/tRlb8OrjFSXYx8rjrFFTAy7BI3XfFxAc4Mk
	 jHMRCeLwdKnwZzG7UDMzJSPxwVvVIbCQXqR5TjMlnAbtbUXXQupfrZMcTGrQicMVN6fJX
	 EpON2CWxt61fSYcyj3ucoM8wChN6mRVBFT56kMS/33pEUNAgfdnfQAChE6q42AE6AyhPu
	 cWqemhy8s1WPuhxZpVt6wV86YPTvZZj68QU/W1Ty+0Ikw4yNpoZyYeF7cFN2Nc4yBqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=USollmKw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YI7lewtS;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9051E606A338
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:46:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9051E606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=USollmKw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=YI7lewtS
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id AEF25EC02FE
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 03:46:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 02 Dec 2026 03:46:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796201167;
	 x=1796287567; bh=0sm8xgEKhH0Ir5XlURkp68uj8sN4T68r9x3d2QlpTOs=; b=
	USollmKwIYID7rb5um7wz+G2BBBBuNFQeZotskwETTkRJGvHtncM+AYh9PCsXyry
	TSYi/k06KEZ2Ao4/82ZZXPZ0WkMOTQJzjqzXt7g7FsSFkvPkrKBUJNcqrmPs8ULn
	dDSokbkY8PEr7zCgGegXmgreNNQdv32Ej49XJbrnDQXEUAELzRlEhgl43r4qND7f
	CWb1HkNpuTAs+sNT0tudqIDg3VFEBMHhGsCyL1gGiw02Q0m05NCigq8ijg9+2Bhe
	TKFSHgcAw7qxvRRzz4PKSyUlZXltsfXUioXCfosXCpf676IhKLZEXGlKFo5eOG1E
	mU9+x7gkz3jHARKdosZ1nA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796201167; x=
	1796287567; bh=0sm8xgEKhH0Ir5XlURkp68uj8sN4T68r9x3d2QlpTOs=; b=Y
	I7lewtSAJyoLQlOW9SptJNUrLfxSoQBdAQl8chOS1K88+RU8FwgQJo/KFnacDwE4
	Z3EMiQn/qcCY7Bc/3ADoiwXIPBX8jnCzAqO38K61UxU0k8YRqaVxQ8N501jMpOjC
	VTRqBdIRjdqSYj6s9qJuEoKvg17CByqq3Qcukl47uMrLR5uAzIAQkKZkctnnwBvR
	A6TcfeBvarS+cNvVximiPIeNX8EKbJnRMHAcbrfQqqW2YENYY/YAZA20sqhc0+8b
	pAqCzfcnYjyyHylOxodu/5D50G4YZKtjBs1+lI0z88npoEXT2PjlDEoAt5C6DZ5r
	N6K3N9U/V5PgGksJhk04w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796201167; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:EFrutLVf71qan48fzijVz6je49k7GneWeKnhZKojRpJWESt
	4+0wfHEdahUqlq8qT4VYptQK5/XU9zHyNE9hFEgrAdwsswQxFbvnEIhGR/6YLXTu
	J3BltTYr2nTud9spItJoUKYTOzvCq3i8b9/3VJmsaeo+4W/PbmlN9/rjQB5jgncW
	tssRaCexz3wm2ISpMTDXj8uGvyAjs7s/Reyik4YoT4maAMTen+BgyGZ2ygm6FTCS
	tRHf6FRNJXk8Utw5CN4H42vYcl/qJM+mqKBpyejnzQFegg/gIyteemqfQIuhx4qZ
	E6Me0hHQan+ZaDu0B/ITn+ouIvq2ujh6OMkTujA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:vrpHzBCgAKxdTHvziaDpo2vlW7jCi6VDVF2KQLikYuQ=:MnNQED0QvseAJvCasFVkfWe7IasqJ+ActSB/GauSfRc=;
X-ME-Sender: <xms:z9oPa4IGaN3bnwXMbmAEQiWY9cauHPS9mgH1J0DZJlTjNr4DRSxnEA>
    <xme:z9oPa_mIzSjnIxmcoTgV5qvA5S9WxlAHBFypnysVAxAC5vJjmq9kGeX7W_nXnjV6Q
    -eKyRRIfd0DrKpDrHowLT9og6nNxhU7-ykLhYGtEWtpEQAlJ1hABFw>
X-ME-Received: <xmr:z9oPa2EQnXA5pBJY2jCs8DplWD6OpHXuv_ryZ2L5Dg20Q8oA-d_FWg>
X-ME-Proxy-Cause: dmFkZTGOvyOsIIXNJ9xbTlNBuTOaevt8nXqpYvlyaWfvWDSE1i2GRYL+vWJU3kpRBmCTpD
    f6aSt2ERKgssG/AooNSQtbVEhLHhkG3430JZ83QXD9YD5a+ryu5smK3q9Tgi9sJfcFWUVj
    yOYPvoOpUZ14Ec9opyyJ0spHrtcLBTJXpFS4g94KyTsPDayouTlW5djhMf5uGgiB0MPdH3
    FKxavuntV12zG4D1h0zorE2P69Di8GZf1JT8cOwSeYcRnqPAjpBRWQXfcbBzgdLUprSRyE
    wFaP9B7Dg8VZn8yPSd308vqQKw1zscQioBn/j/MMGNDlliSy6GLqiM2a0Ty2KZmmXNU9oL
    r5kMeHmbROuLE02dlqLLme7eqChEGllWGvUBGGw67U0Rm5OPNSZahI7aU1yB2fXmCL0H/c
    T7blhaIgl2oV7B4dkHQZ7Vg/dv++WSD2e+45lVwONgfAGWgoM4HiImyczgZsL8KvSl3yL4
    TTc/y+kQJpGqpVBT3H5dc5EoFfvZcoZ2rPel1Co00g7jtkRdyy9RYesmwBPoxT4Ej18Kec
    iuRLtdD/FcZ2rdAItOiRlF4rnz/Y4yyf/YuCFI3G5QIZ4YluRsfD8bZcM65+Et7BSBdhrm
    XGOjEUuU7L5F57oQMo2Xg5AfwpkSeZKdH4mh0Fs/bmerh6bnjrLBcKAydvFw
X-ME-Proxy: <xmx:z9oPa_GizS9lgxS6KCps08_8m0H7jps11HrIXASapIk_r9VfEJ3G9Q>
    <xmx:z9oPazNigLknC1SrPfQcNGtljE_yNg7-AWmHdfkAx-V3f3ZHXCiT-A>
    <xmx:z9oPa-EieR_A8PzufaISyJL3RG9ViujRcUwI7N9Zh3_SSK7u5kRA9w>
    <xmx:z9oPa6MJKe_6jtUxFMBn04TRW7BYI3u2_FeYo6Ff_biBKoM0LVSanQ>
    <xmx:z9oPawP2-JaDaobng5-Le_6NbP1J20NZGJK38z6ynPH0qgVz7qTwFn-Q>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 03:46:06 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id a61f3ed4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 08:46:06 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 09:45:50 +0100
Subject: [PATCH v2 3/4] builtin/maintenance: only consider
 `gc.reflogExpire` for "--auto"
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 8bit
Message-Id: <20261202-pks-reflog-expire-performance-v2-3-17b2d6dd4867@pks.im>
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

The "reflog-expire" maintenance task is responsible for expiring reflog
entries that are older than either "gc.reflogExpire" for entries that
are still reachable, or "gc.reflogExpireUnreachable" for those that are
not reachable.

When executed with "--auto", the condition that we use to trigger this
task verifies whether the number of reflog entries that we would prune
is larger than "maintenance.reflog-expire.auto". This is evaluated by
walking the "HEAD" reflog, where we then check every entry by calling
`should_expire_reflog_ent()`. That function will then check whether the
reflog entry refers to a commit that is reachable or not, and depending
on the outcome compares against either "gc.reflogExpire", or against
both "gc.reflogExpire" and "gc.reflogExpireUnreachable".

To decide reachability the caller has to call `reflog_expiry_prepare()`,
which amongst other things also performs a reachability walk for a given
refname. But we don't do that in the "reflog-expire" maintenance task,
and hence every single reflog entry will be considered unreachable and
thus we'd consider many reachable entries prunable even though they
won't be pruned. So we overcount the number of prunable entries quite a
bit and will thus trigger `git reflog expire` even though it won't do
anything.

Now we could easiliy fix that by calling `reflog_expiry_prepare()`. But
in the case of auto-maintenance it has the big downside that we now have
to perform a reachability walk in the foreground, and that may be quite
expensive. The whole point of those auto-conditions is to use heuristics
that are fast to evaluate though so that the time we have to block is
reduced as much as possible.

Instead, adapt the heuristic to only evaluate reflog entries against
"gc.reflogExpire". This of course means that we're now undercounting the
number of prunable entries. But as part of background maintenance that
feels like a reasonable tradeoff, and a user that really wants to prune
unreachable reflog entries can either execute git-maintenance(1) without
"--auto", or they can run `git reflog expire` directly.

In any case, the consequence is that we only spawn git-reflog(1) now in
those cases where it would indeed prune entries. And in my own working
copy of "git.git" that I use daily that results in quite a performance
improvement:

  Benchmark 1: git maintenance run --auto (commit = HEAD~) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time    385.2 ms  ±     1.9 ms     382.7 ms  …   388.6 ms
    Memory       116.8 MiB ±     0.1 MiB    116.7 MiB …   117.0 MiB

  Benchmark 2: git maintenance run --auto (commit = HEAD) (10 runs)
                  mean     ±       σ          min     …     max
    Wall Time     17.9 ms  ±     0.7 ms      17.2 ms  …    19.6 ms           -95.4%  (21.5x faster)
    Memory        81.0 MiB ±     0.1 MiB     80.7 MiB …    81.2 MiB          -30.7%  (1.4x less)

Note that this improvement can be observed after every single command
that triggers auto-maintenance, so this is overall quite an important
optimization.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/gc.c | 33 +++++++++++++++++++++------------
 1 file changed, 21 insertions(+), 12 deletions(-)

diff --git a/builtin/gc.c b/builtin/gc.c
index 68cb04a672d..d4a1f337a29 100644
--- a/builtin/gc.c
+++ b/builtin/gc.c
@@ -282,19 +282,31 @@ static int maintenance_task_pack_refs(struct maintenance_run_opts *opts,
 }
 
 struct count_reflog_entries_data {
-	struct expire_reflog_policy_cb policy;
+	struct reflog_expire_options opts;
 	size_t count;
 	size_t limit;
 };
 
 static int count_reflog_entries(const char *refname UNUSED,
-				struct object_id *old_oid, struct object_id *new_oid,
-				const char *committer, timestamp_t timestamp,
-				int tz, const char *msg, void *cb_data)
+				struct object_id *old_oid UNUSED,
+				struct object_id *new_oid UNUSED,
+				const char *committer UNUSED,
+				timestamp_t timestamp,
+				int tz UNUSED,
+				const char *msg UNUSED,
+				void *cb_data)
 {
 	struct count_reflog_entries_data *data = cb_data;
-	if (should_expire_reflog_ent(old_oid, new_oid, committer, timestamp, tz, msg, &data->policy))
+
+	/*
+	 * We only evaluate whether the entry is older than `gc.reflogExpire`
+	 * and ignore `gc.reflogExpireUnreachable`. Evaluating the latter would
+	 * require a reachability walk, and that's simply too expensive in this
+	 * context.
+	 */
+	if (timestamp < data->opts.expire_total)
 		data->count++;
+
 	return data->count >= data->limit;
 }
 
@@ -302,9 +314,7 @@ static int reflog_expire_condition(struct gc_config *cfg UNUSED)
 {
 	timestamp_t now = time(NULL);
 	struct count_reflog_entries_data data = {
-		.policy = {
-			.opts = REFLOG_EXPIRE_OPTIONS_INIT(now),
-		},
+		.opts = REFLOG_EXPIRE_OPTIONS_INIT(now),
 	};
 	int limit = 100;
 
@@ -315,14 +325,13 @@ static int reflog_expire_condition(struct gc_config *cfg UNUSED)
 		return 1;
 	data.limit = limit;
 
-	repo_config(the_repository, reflog_expire_config, &data.policy.opts);
+	repo_config(the_repository, reflog_expire_config, &data.opts);
 
-	reflog_expire_options_set_refname(&data.policy.opts, "HEAD");
+	reflog_expire_options_set_refname(&data.opts, "HEAD");
 	refs_for_each_reflog_ent(get_main_ref_store(the_repository), "HEAD",
 				 count_reflog_entries, &data);
 
-	reflog_expiry_cleanup(&data.policy);
-	reflog_clear_expire_config(&data.policy.opts);
+	reflog_clear_expire_config(&data.opts);
 	return data.count >= data.limit;
 }
 

-- 
2.98.0.rc0.245.g55e557da3a.dirty

