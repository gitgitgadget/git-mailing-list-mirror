Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797511394;
	b=4e6hRlomOADN0QO/pcG4Rx+J41eBxBGDb2lfhPjyQ1xic8Nsit0OUOpZWu2z7Y3eOOs1
	 nGccjspbJNln/zI5XxG2zxzBjZAbY3JGz3BNRpF0eFa60QzZp95qdno2nqh6dqsSk0FF0
	 HDUpTZf1jfC5IvPDVMvmTbFHsR1qwCVgZJI1/OkAsg2K1coFaguyN0dWGquPHoM1k6+cF
	 eCp3g4Cxv2PO+zWVHqpZkvpIuvob9oSIlv9+RgPKnRTp+bg8LQOBqtN8ojmCQV0t0MSL9
	 DR7tgs7idbtMcZWBTqaa8zVu9pVVZW8o/DRc9sn7LTraFeezP4MpWmQ6Q+4UHYHnyWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797511394;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=peLZIyBy3EZJ751rFyIzzoQWR/VlCjpbLCVdKH4AXso=;
	b=U0Ro7ylnFEzcpsKIONMaLBhqpIb6cllpx7xLbMXaJqGtDnKnlm4Ycwq7dR+TFhQa4jgn
	 QxOG82ai9RoUl2yhseSK2F0qiHxYM6hhfbBT9VodXqM7rFMCtcU7Uug7iGz4KuLyLkel+
	 2MfVBSAVUUeILPzLEf90sKrbtGhQrVr5gbv2FedtxhNvbreTNTxtCyl3Y5Ljh6vHHlWoF
	 EL4YVL7XN0VlFo1XqV/VMBynfU2EGP90cCMcTiAxWqCCAiHywR/kgnu7Uo75tbxvkVdjq
	 zIB4eI/YycEw5cypJcvdgCzMjjtt5Foxyb4Edp9qJl+3OryLdEzUEM0TUAf9IKRmdZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=onAKIoFY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mMMVaPzm;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF90E606A329
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 12:43:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF90E606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=onAKIoFY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mMMVaPzm
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 346CE1D000EB
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:43:13 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Thu, 17 Dec 2026 07:43:13 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797511393;
	 x=1797597793; bh=peLZIyBy3EZJ751rFyIzzoQWR/VlCjpbLCVdKH4AXso=; b=
	onAKIoFYHgtkL+jdDGxqRg5nK3wq+xaPblm0AtBzC67HfXdqMPZow+taRdXGpt1E
	eRtBY2lHFoUFOb+PhgN+UNBUQwdwSMoAdDQ5nQZZ1l+4quIFMHIgq1zlycyUF4ZO
	sznMQwG+VbtoJmUq1wam6VOaGT0ant1uvTM/ATcoUc+5PwsOUid2WTu5dLdrmGaK
	jmPsjLQkqrrLSu0WRHdFzaew8LCEZNdtNzZtbfB+yyOJkHNDgXHRLRQzIkH+iTfE
	5N+jYx4nPpfsbTpphUi1/mFj2M99jcz1d+59SvCAZX0OskUOwxohRbxxfPFHJU5c
	z41redwYQ2ziyC8pR+51kg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797511393; x=
	1797597793; bh=peLZIyBy3EZJ751rFyIzzoQWR/VlCjpbLCVdKH4AXso=; b=m
	MMVaPzmD3tLHHM2aoWZKLUOfS4ACdx5NVjb0+jNFS64xpjrj5dWidsU0N9xpECWG
	4EFiR/q9lfkax5nLRenEVn4LGPhAb1uuX5dxL7GSh8RuWu/gNERRxZqER1sRTNdp
	61hW7wedaQteiikJsKMK6L5+17Jbf//AAD3/S5vMajmxPRrKN9miyg2nVyTqtSvG
	wmhU7GXB8jjMBCuKwSDYK7brd/DVIBQXRMAm3ZxTlzeZOn8FIDQf5jU1ZS0vW+6C
	ecd2d3SOYdv3yOfktG/qjas0sFkMUEuwH7ZeGS+6hcUgLQpzs2GFFB/efPFmX879
	8CWZ5h0REwK+ROYWll0wA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797511393; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:SH1oSX9UdZ8RJvJzhtvf/dTY/Gw82eK8QiwqHGSfQ4E0WO3
	XRBmvL310fWdpFx+/ANzviG+TKlh6ZmZprPjAkCUiV2/8c8ViJkLNF+Ho4g5MzSw
	9AII3+cHPRhugB3A8UBD0xQQgngrGYi+8GMzpt25yTybu5tBJ8R/ZNjLyEFnCqYk
	E1HknHkJ7FgO4NZWceiiXWeNeZNcRVObZ+Vzm6TiWjtjYo+WMmXTFykneU4rx/6y
	XEUGzAfjQl9RYD+V06jKr7YdVUuktrUbG41m17p//8WkrMkZF+K6JJ4nYqMRb4Fq
	1PGWJsg5cIJuLF1qRRZI5Fjrps+/+Mz0Tc68xsA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:kNmE2iUg6GgK+kHl8gaX0CB2ZDEubm8IHk+h3CB46vQ=:gJFUP0/9Qs+FS900hPKlBtcYK3L5C+kF/r4E8OeC1QA=;
X-ME-Sender: <xms:4dgja9Ljy6_KS6zZHQYHajbhMNZ1jSN7klHVGnG3TCcOBBDrUm4lbQ>
    <xme:4dgjawHBttDFpdqMKF48pFlgZ8v-pQ_36rwao9P3Zlvg0YdoC2Lm9IqmJIX0gzFWL
    sxGxhrNuCoR3dGIJtqOVlvJEZhNsKKvfBL_pD-9r-vZS5V2Cit1EhIe>
X-ME-Received: <xmr:4dgja7V-RVZ-qy8cKExmOa1R6a2PU_i4ErS56gXwa7QC87WqYIETKlmnvZra_jQJZMtWDX0>
X-ME-Proxy-Cause: dmFkZTF2h36JbTdsTreOs1iKvbPxDNM4sKs71DPeT2TO54GZQaEV63TgEe9p29t1FLxH+c
    PUabTu3FH9/lpfIEYTx7WT8YDksZR4agBaLoMZ5KxaC3MFOkiuqAJjy1oo9gM5t953qrwl
    jbx+aNDjJgizUHXwEUxiLdzswhEmb06IlNaQFLojGbZ1VyGRZb5A8ikKG8IIO0UlbLtpca
    nIg6QBMDn7ztmJRxJODXpSMjhZeieS29/JiyPnSVD7lq/+RDWnsp//LiiqKunzoCGAdX4p
    Bo0T647eKxuV06QcCLugqrl5htmTwurK2d5tXdbpeNWA2vbLWR6NmJ/R+0tETV5vLwp0NC
    zJowLNQyFFnfIZwID95r7XkaIHZSBdtxXD1nIIkD2H5j5ULRuuAOwfnD2OYUiIby0BrAN8
    DhTIeYBZA8tD5FaMM0Lpsbcr6h8OnWLBdF5xPlZrVTl2BKdwQbRHY4kul2vfcCj2a2zdQa
    W/a742zakrl/dxB5+I6oaARxtmRYqxm4HldYzMoN+sz6KCbDs0IR/0f8zKh76aW/aRmca3
    fSu3l7+mUqpFjZjSS8db5sW6RkWvQ1Arh84JaJuJ5lKjbiR3DEw0zLeR9PWJQMtAito59b
    X90APddWWUqPIbCUgovZgSRW+nvtVwPLWizJsY/yfPuiBW5UfadFh85YGUgw
X-ME-Proxy: <xmx:4dgjazgSv1hi8BRYqaAiZDy6726bReag7jXisiREmpiIG8kNqMPqtQ>
    <xmx:4dgja0QHfnCIxIXXDLRFDdHJ--nOENFhwn5dkRP6Y2njMZcMS4m--w>
    <xmx:4dgja-Eci4zad7derUjPlt2pRtHWnoG8-UJqjm6sIWrTQe0nPhE7JQ>
    <xmx:4dgja0l7mJ9ItBC6q7DkJm4VuJ22TySMhJ0pqaJWA2pdSIBYa2iKNA>
    <xmx:4dgja6pf_KnP0SmF0_d_Ha0tokKQCjQJAZV3fbFvBifEzQjfAqt4d0Uu>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Thu, 17 Dec 2026 07:43:12 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 5dd85070 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Thu, 17 Dec 2026 12:43:12 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Thu, 17 Dec 2026 13:42:52 +0100
Subject: [PATCH 2/2] builtin/index-pack: make deferred object checks
 backend-agnostic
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
Content-Transfer-Encoding: 7bit
Message-Id: <20261217-pks-index-pack-fix-deferred-checks-v1-2-ccdca1b1d3a6@pks.im>
References: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
In-Reply-To: <20261217-pks-index-pack-fix-deferred-checks-v1-0-ccdca1b1d3a6@pks.im>
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

As explained in the preceding commit, with "git index-pack --strict" we
have to defer some of the object checks until after the packfile has
been fully processed, and these deferred checks require that we can read
those objects from the packfile that we have just processed. But as the
packfile may exist outside of a repository, we manually load it.

With the "--verify" flag that now happens by creating an ad-hoc "packed"
backend into which we load the pack and which we then pass to the fsck
subsystem. But with "--strict" we instead assume that the object
database is backed by the "files" backend and then load the pack into it
directly, which will of course fail when using an alternative backend.

Fix this issue by using the same mechanism as with "--verify".

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/index-pack.c | 6 +-----
 1 file changed, 1 insertion(+), 5 deletions(-)

diff --git a/builtin/index-pack.c b/builtin/index-pack.c
index 7e13ad2cc03..81253b3b7d4 100644
--- a/builtin/index-pack.c
+++ b/builtin/index-pack.c
@@ -1658,11 +1658,7 @@ static void final(const char *final_pack_name, const char *curr_pack_name,
 	rename_tmp_packfile(&final_index_name, curr_index_name, &index_name,
 			    hash, "idx", 1);
 
-	if (do_fsck_object && startup_info->have_repository) {
-		struct odb_source_files *files =
-			odb_source_files_downcast(the_repository->objects->source);
-		packfile_store_load_pack(files->dirs->packed, final_index_name, 0);
-	}
+	setup_packfile_for_queued_checks(final_index_name);
 
 	if (!from_stdin) {
 		printf("%s\n", hash_to_hex(hash));

-- 
2.98.0.rc2.307.g244b56dba8.dirty

