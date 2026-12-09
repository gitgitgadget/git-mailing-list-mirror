Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817949;
	b=Amv10L16NvAYqkdTXb9/dDOx/9ovbnVf9VnelVygXd35oucxyV9sxqwC8OMtqYoOAJeo
	 fkKxHZ/tHWmXNANZCOpLXClnvKb+QyKO7sTn21pj6+xt7ZiLcejLyD6ELA4bk0bpeahQO
	 dD89XM2nyDVKEdRom+S9EZe7dc90fsgxPw/ydP57lC6FqEycNjOoG7sXV8ysYmFgKO7Yh
	 2J3tmj/GQTX7mJ/ubMiwItoTk8mgHo3vg5fHynDnMdFwasLGjDkAnECheUr++GbLTT+uF
	 ZuJMIBZpQ6/jYT3Lh0PMMenbwTgV2mzJdkGuYM/tVrYDa+FDefH2SUhsbJBlvvmu1Gw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817949;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=00lSzmxa+q7Q73iZ6hdfLDj3mimWFpbNAxnngZgkyOo=;
	b=NFDA7gR1D+dAXw1nYTiS9yB2ZZ/mBwypDQIrOuxLEm3Z/lWuwEc92Sz6auDxvcIaQDDL
	 22v7IqQQOOYqn7b3KMCv5xIe9S9PhDtcYE1Ch5KDeeSaIxQUnB+E2EztCOVLJAPsRZYc+
	 d09TFjtZuOQSxeP86RkMTrtC+UztPFb6qmhu3rpJ0kT3Yyjfg7TrGo00FVAU1pKVq+NXi
	 7jv4pyVpmOQJ71GYhPpoqWz1jdy8COYeuwwZZ6dJi5Z9UXJXm57mpgL78f1TAfU42ddUZ
	 NM2/35gdxSMONtZ8Ycpostn6vpl1zNF/2+fEqCLHDS7TeLgzp5BQiv3PISVeAPx0uMQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ebyt8yQX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Blgc4nfG;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0968F606A336
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0968F606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Ebyt8yQX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Blgc4nfG
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 29E091D0039C
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:05:22 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-01.internal (MEProxy); Wed, 09 Dec 2026 07:05:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817922;
	 x=1796904322; bh=00lSzmxa+q7Q73iZ6hdfLDj3mimWFpbNAxnngZgkyOo=; b=
	Ebyt8yQXeD06Y3bkL06JPOPLn0yOpAJERW4164NW2RZ1MTEXVk50FU/jTZVfzl+H
	sjMlQcZxFflm6uZdCJxhre6DTdcK2fNHOkWkKiNcr3oZDvZ+jiKtrlntjfVhdjnX
	Acotv0s8CZPmhIkAqgDIlfbCadscUkg7eYf9z1RSj0wDl1l9VEBSpcObljbpbwav
	mOKLJk1Axrh5HDZbobG5Z+3ZEY+VtEGhZhwXvK6ffnIqwbKzOHV4zenomMcnoKUr
	qqHxVAHsgsHW7IkDBwYQ0A8WyBHxcCA1clkBi3qq/cs/1f7J73z2QuLFfxIsbBDe
	7q/VwFY8nzBXya0HgYvW/w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817922; x=
	1796904322; bh=00lSzmxa+q7Q73iZ6hdfLDj3mimWFpbNAxnngZgkyOo=; b=B
	lgc4nfGOtxGLTnU5Ptp+jnv123gbCRF9qMT+i4i2ikU8eJNsj0ayI+y8iv040hAA
	+HgUaEpHlyNfFKq3ssI1UU4Wi9Nkml9zHFqbeuA5xKEiavSylL7MgrRwabdNQP0U
	w3vPj+YG0IkUSDx6lX2iv/+s9+F3ftVHeDjGCzx13QeRDMQ+9qa9DYv9J3Y1IsD6
	yL/uiu0YdhzZPmtb9OBQaCYJZOhmr5AGVSCLiE6Sx9/NcQC4eAK2cvbLb9TPDgOX
	umbofNObTeQLOEDBvtD39CrErSgwP/jB/MLS8Jg9jCMac/Nyy2xPV5ZBhCZUd9iX
	hAB5QYqXTRCNEYw7/gCAw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817922; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:TQmwDYRjqMPOPCrxAZmbJXwm7xAadk4ygA7p1DR0I6tnhNx
	FHjpqzu4vIMWcthTBpngfhFOPywdDsOC7b5m856rIRpCfoRfv72RZXCUmyqcsUAV
	A0kde/RLy1J7b+t2bbmwrhfSm0h/Qk861Pay3WiJ2s521/RtFg4ytRYgWuxpzz+E
	LwDXzBDpfKDvmQbvg7XXWsg+82QcAh5FtsRi201NAwVeERKtdw5zD9Qn9nf2q49y
	N9YivXdLoFjSOlg2uRzctoOLGQAcI8Ve5reYjkCw79LiI66K504j1QLEwSEJJNZz
	xhpUnkFzsT5yCgKmbpRN7DWLU6ZYmLiPLSc/Q0A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fcbI6dXRdY57YjJMDsWFTTJUUzQRen36fs2WtEIyGUQ=:q//yZoURfPW6xOXnzLkWLm42YtIZew8qANWT8NY11Jk=;
X-ME-Sender: <xms:AUQZa6deCfFMkl1sV_k10tcO3g_0jyf6Tnuy3NpLeIjg0xmZ-rtRIw>
    <xme:AUQZa7MXKoNeSFsJOGIGeoFlLp5ZswEBVthoDs4yBJI8nxFmNfKE5HpijUxXmeOiS
    -hbft1NLrdQhOmmt7NesHgirmVZ5049Mf5ZAXbrC4W5uhMD6S5HiWA>
X-ME-Received: <xmr:AUQZawj3JCvZKh4XZDwGSCOlE129F4n1zcgEF3AKuucrs5Ah0v5AUgTId1Ku9H5beC-dvA>
X-ME-Proxy-Cause: dmFkZTET1ySPXH5/wMVkG4HIDC38R1uC4Nhgi4dSBGVZugCzJXkq70ual9+ht99gFSs0WO
    L9Vx1xzvxoeJae36iz06QmkXTsuQ7pbkDk9RbUlDiCMN/0p3Iv3tLUWZTtOK7IASj3f5A4
    e0lbHn1nQE7O3oG7hhiViaOSw4N1IKLNrKVla2udEBtg7H9ev+DzQOm6Er9VygC/RxrHUE
    pFZ/UU9FBKTkHTMut14saz0+vDxfBmOwzlogVVBIM6B1RMCuAymg0Z9C+QhwtJ2KuIIKqx
    9W1GnFtwtH37KL4wF5lrqeVeTMiklCrBgEvdK7vmSFQFaMGZoS5AAfWhuJkJb1ZrYYzPeW
    olpnKRqtElzvjFWFASUQG8xWTDKlpQ+utArXF7aNAaCsw1GHCV0enmP6eCA7z+gzW3rMGU
    i1UGIptWyGXM+gAEimrqO3GCxa6RyqDFfZA3eLu311DmRYTTAcVw33H0YWU3oiuq9pkGAW
    /K0SqTLXdbud9SQBdiyC2GFz3uYJnYbTjqsztKHZSF0DCjfVxGFJer6Z+p+gF39Q9gtAYM
    oSSR4JrVYV/sYhctditCsk5EzqT3ycxSpZWoh5PdY+jj/ghjLaYna15EuTeuF20AWr5C8r
    mvTvS+yfENQ9j+4QIM+UYspbcUm9Nh/OqUOSJf89w1VbBfstGi6ltOPEwJrw
X-ME-Proxy: <xmx:AUQZa21sLhkznyTuHv43pHgEnklQ05LdGPK18czD_mPd66_EXuUChQ>
    <xmx:AUQZayhO65VSDSV2c_bfn6M8kbUOH01Is9Rxyh3bQT9S0mre5ASlvA>
    <xmx:AUQZa-eE3kgoFu6t831KaLSH-liOEy-M3K2DqUlkBi4bvWDKoBbC9A>
    <xmx:AUQZa9kzBVEHUxxgoggBeITxpaRrHERuaWb9zW8Qrjq8_3ToClTCCg>
    <xmx:AkQZa0A3-JxkdSv2kiLMENu0eGjQq-Cu4-h8avNElDXm_gsoVbsxaBj5>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:05:20 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 732d89be (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:05:19 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:26 +0100
Subject: [PATCH v4 8/9] commit-graph: introduce common exit for
 `write_commit_graph_file()`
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-8-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

In the next commit we're going to refactor `write_commit_graph_file()`.
As part of that refactoring we'll perform a couple more allocations in
this function that need to be cleaned up on exit.

Prepare for this by introducing a common exit path now already, as that
will make the diff a tiny bit easier to read. This also allows us to
proactively delete the lockfile, which previously happened on process
exit, only.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 commit-graph.c | 34 +++++++++++++++++++---------------
 1 file changed, 19 insertions(+), 15 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 1ef7c7805ef..3d7011ee95c 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -2112,6 +2112,7 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 	struct strbuf progress_title = STRBUF_INIT;
 	struct chunkfile *cf;
 	unsigned char file_hash[GIT_MAX_RAWSZ];
+	int ret;
 
 	if (ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
 		struct strbuf tmp_file = STRBUF_INIT;
@@ -2125,9 +2126,9 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 	}
 
 	if (safe_create_leading_directories(ctx->r, ctx->graph_name)) {
-		error(_("unable to create leading directories of %s"),
-			ctx->graph_name);
-		return -1;
+		ret = error(_("unable to create leading directories of %s"),
+			    ctx->graph_name);
+		goto out;
 	}
 
 	if (ctx->opts->flags & COMMIT_GRAPH_WRITE_SPLIT) {
@@ -2139,14 +2140,14 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 
 		graph_layer = mks_tempfile_m(ctx->graph_name, 0444);
 		if (!graph_layer) {
-			error(_("unable to create temporary graph layer"));
-			return -1;
+			ret = error(_("unable to create temporary graph layer"));
+			goto out;
 		}
 
 		if (adjust_shared_perm(ctx->r, get_tempfile_path(graph_layer))) {
-			error(_("unable to adjust shared permissions for '%s'"),
-			      get_tempfile_path(graph_layer));
-			return -1;
+			ret = error(_("unable to adjust shared permissions for '%s'"),
+				    get_tempfile_path(graph_layer));
+			goto out;
 		}
 
 		f = hashfd(ctx->r->hash_algo,
@@ -2240,8 +2241,8 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 		int result;
 
 		if (!chainf) {
-			error(_("unable to open commit-graph chain file"));
-			return -1;
+			ret = error(_("unable to open commit-graph chain file"));
+			goto out;
 		}
 
 		if (ctx->base_graph_name) {
@@ -2256,8 +2257,8 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 				result = rename(ctx->base_graph_name, dest);
 
 				if (result) {
-					error(_("failed to rename base commit-graph file"));
-					return -1;
+					ret = error(_("failed to rename base commit-graph file"));
+					goto out;
 				}
 			}
 		} else {
@@ -2280,14 +2281,17 @@ static int write_commit_graph_file(struct write_commit_graph_context *ctx)
 			fprintf(get_lock_file_fp(&lk), "%s\n", ctx->commit_graph_hash_after[i]);
 
 		if (result) {
-			error(_("failed to rename temporary commit-graph file"));
-			return -1;
+			ret = error(_("failed to rename temporary commit-graph file"));
+			goto out;
 		}
 	}
 
 	commit_lock_file(&lk);
+	ret = 0;
 
-	return 0;
+out:
+	rollback_lock_file(&lk);
+	return ret;
 }
 
 static void split_graph_merge_strategy(struct write_commit_graph_context *ctx,

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

