Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367245;
	b=WeprY3o77+lB86eMzxJtvB/uDpYRsvIr4yXm6yruigGYOo02ct4ndkwulb1aYHGbWzpV
	 zc6ZL/PybKZ0bK0oyixOkD0dK/JBNVBeGWyHcwmyyaCIhQ/YuREHvLwV8/eSYtm5L3EKq
	 Yso67hkUc6xTzUq5BFUD7MBi5onAu+V+aA1ZeARrkNXC6rX3mO0VwXrSN8m44cds9QVhy
	 HmEs7VJxGEA6m2Dl+lPknZ3+EUq2ZgHrR0RWNIBCcdStDPOXrIDO6sVhvqq6dtD/VPRxL
	 ChS8iE3q4hd4SyAsWE3hT5eubBJlm6n26VYNjlQpPlu87xhPzTi6gyzM91bAztB75Sw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367245;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=QvzgRvkJTDA//kh402LPgwgntLq0Bx7bK7v+8tmn4p0=;
	b=vUAtHhJq7rWHrbr98gkX2gRNThvNQjmF6BP9nPO1ZL+oedoj+0BjE9DiqvvVQI4gQ5hc
	 OP1ErsLRY6bCPKKIEY3dISCpB7+SduNLnJuslzgLNlezT/V9Ic0kV5Spqh5e+w+NUYXk1
	 pg+46VDaY650RDS+cq1BlGnaB7GNUvA/Llp+tOQm/vWyRAis6S9Z0Bqsf6SoB1h/7SR0h
	 8CRSiIZjOZk5/dE0b0hivk8fCzPOXbag6MNaBMH0ardHj1RWi+OefjGw6VUzmv8mijfC4
	 Pa0F/F7UjVNwwDfRbVkXcbTvoHNmeFGQtzxo9KhhvC2Mh3FNjYgJmRN/mQRuuKY8wBg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=lSfLHVQQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="qbmd6/7D";
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C3E7D606A334
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:54:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C3E7D606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=lSfLHVQQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=qbmd6/7D
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 31A3A7A0189
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:54:04 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-01.internal (MEProxy); Fri, 04 Dec 2026 01:54:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367243;
	 x=1796453643; bh=QvzgRvkJTDA//kh402LPgwgntLq0Bx7bK7v+8tmn4p0=; b=
	lSfLHVQQu1WKpWYwMnq5v4FP6dQbWneYXrbBkZZX0NjTcJ5g6p7ZzF+jVhRj7WBN
	2S1cZuMKxnqGNlcwJPV7NB6jEmbnlQAMmyc6o+g4XTuDv5scUh/zwSop8s/luPx3
	I5FyeOVxLWZGRRBSvPu6GWeC/woO4fKy7WXnmKnn+qsZCzivc2j0tEpxvUL/oHgQ
	pdE8VsJ5ErqTRl94aEdhoPof94PN4wvBV6m07WYjQTc8PxAQNx9WLV+siA9U9HA4
	IEPDkEVn5mOvzti+nqrP/EBp+RczPFJv8xGWyygqWePJV3oIb3LyFmYfAzBAG8oU
	aSXkPCgGxXnt3fMRiQQ/JQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367243; x=
	1796453643; bh=QvzgRvkJTDA//kh402LPgwgntLq0Bx7bK7v+8tmn4p0=; b=q
	bmd6/7Dat5Hg9QhkIJALGK7pwE7XY/1YPpq/18XCqxtaz8OIW87vt14IAeojUtn7
	ahXtFNT1awhys7lCt56ehT9eFJIA8wuZHWXVxn/OXF8h+1+VGOb+/QCturvtOSi/
	SY3zvigtaI1Uty140g16/BMK9UlmiLIRwzGphAWxjO+WvXhA7bmDAVD7UhDzZko5
	+T/UjbIPVpgZisfui8poFvBcpojk2udLiIo0oPjkl7XEwg3P4wq1+/azyh+7ZsxZ
	yjnQy2TfVSbRWG4qU9AP38U8APNSYBSYfaTM4FVe4o0l7c2YvBT38itoNErKH7SN
	pRKu4rrG0SYUCB5t649pQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367243; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:uL3JN5Ci1x8B8yy2dAh/GdZfY7HxuptgVu4Wav0ebKRLjSk
	YAFgPPi1pdS05qsjMMn93z34SL9VQMJaxo3bjI7bAw1ghp1t0HkzwRSP0rSYSen9
	9VTSXLkSwdutXESA9Z4kewj5UzRBooeX8Cq/ZOSFtapJrkXxBBuYhvRrxR5mXpLa
	l3Zr/t9URi9geMJxx9wYShFIwyDANkOrDmTThVmS7M8t90e9vU29y0pBi2LYb0C3
	OotK98UwwPZnwxaNk0t7fCitqqacFDXC801JWC/SP67+CvJxMBdgWn+0esgjLgyN
	0V+2LCHIelzY8z5qQGC+9k6NIH6T1Zky1bwXoDA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:CEFL5+6+hxANVAZKs44Iu1adqldteMMSYIk2VdZWmmY=:XbTCbeDKUIoIOkuJUijjxZUQbku4NboubUfKAfooFxA=;
X-ME-Sender: <xms:i2MSa9yiGmsN2LVZ5D5AlPQpkUGbKAjPb1ku4gnv2-6sntX0qFGumw>
    <xme:i2MSa0TAp9awbhBskI4D3m6Lb2-CN8eQSp3K3n8BnJOt_4tg5CitS1cahnt_Oeo0b
    YrMr614sTuLHEEpJcVTP13QHzh7UMAh1gkx4R2MZEcYb3KA-V6gPc4>
X-ME-Received: <xmr:i2MSa8UCxMBivN4UZPvbdQCtyLhTnF4sR3zcJoSndqdE0Bs76NRIOZXgsy94OBuSn8lWbg>
X-ME-Proxy-Cause: dmFkZTEyu2NTtxUmiQ0IPi/2BIHAJM93KiABaT8UYTpIJoQD0G0wIvTFWXz6ZhozUOuz3D
    xYJoxdNa6zx6S/7vGjguTUirAL72pIFqa3JO0vaRJSLC8LtRPiGCZaI4TBG946mfho/RyP
    PqVkldGV39XPCmrdBrK9X2kSPIRoDJsYiwPd7zLJn7cRfH6uM6E1qBndY0k32MQAS6uGsk
    jkrNtGZtoKCLOxThiLHXYWsU+ZfMPJIQKFsbpEWB9/cEexw/kL2sbnK5cRacN4l96UMwHm
    w5ZsdNYgK+dgJNfyPQU6tO8TUO0B6RIgSaD2pJAzoaZEzaBm4xtmk0P9ttj0lKfOeNDKAB
    GIt8+cbqopNeLzDQlQKthxZPnUxUJ7urQUT4iMbcxmMDckFyayECqr6wNeuj/x02bfimrM
    jXurYWnbFkojS79g1JCAMaXVT5Hi/jvW7r97N4FHLIaUICxxjl2jiFk0u4NsAFeqLLMtb/
    pQs/iQip1NUFXPzSMV1tV08lMYrYGjR5zECl2VUDI2coFlCc6hJbpj+Z2Jw5iJuNGoF1Gn
    Uy4AglSgFsdNitfhdkHC+ZAjRFkh0JDGhZ/wKI3OAZrD96ZNfttQRPJFtrC1MEiMLVv0ka
    vLjoiD6HHw2CZk9n0KEdk7xiyIQ2+lTK9f6hwNQDmzsvD5o4AqdsT738JgIw
X-ME-Proxy: <xmx:i2MSa-Y5rmo0V-EUPaLGIxxRmoc7KBQoar5hksmaG50l4BrhiH4xew>
    <xmx:i2MSa62AfHVpuZjTVmaPfrzdZUA07w-8vG1KRAtuX3rbRmoyaN2tOw>
    <xmx:i2MSa4iFsNWEZvFhX1zSS1Xs_08CY1vYUU29rAVBD54hFesLJep4_Q>
    <xmx:i2MSa2YebCVfpb_zLubI5GNXXH48JkIBsa9KgJWjppDhvkGnZGgZiA>
    <xmx:i2MSazCDrDlfAeSzC-BSwOA3zv2JmgGQHs92oxGxIxDF8joO-NyIki1w>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:54:02 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c337dc63 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:54:01 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:40 +0100
Subject: [PATCH v3 5/9] commit-graph: simplify reading a single commit
 graph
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-5-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

In a subsequent commit we're about to move the logic to locate commit
graphs and commit graph chains into the object database backend. With
that change, the responsibility of the commit-graph subsystem changes so
that it only provides the functionality to read and write commit graphs,
whereas the backend owns the locations those are read from and written
to.

The function `load_commit_graph_one_fd_st()` is responsible for loading
a single commit graph layer from disk. It receives as input the file
descriptor and the directory it is being read from. While the former
makes sense, the latter doesn't: we already populate the graph's file
name in `load_commit_graph_one()`, so we populate paths in two different
locations.

Besides that, the actual paths are about to become a responsibility of
the backend. So arguably, generic functionality that loads the commit
graph should not be exposed to it.

Stop passing the directory path and instead populate it in
`load_commit_graph_one()`, which will later on be moved into the "files"
backend. While at it, rename `load_commit_graph_one_fd_st()` to
`commit_graph_read()`.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 builtin/commit-graph.c |  2 +-
 commit-graph.c         | 15 +++++++--------
 commit-graph.h         | 12 +++++-------
 3 files changed, 13 insertions(+), 16 deletions(-)

diff --git a/builtin/commit-graph.c b/builtin/commit-graph.c
index 8194a528406..2a5a75dc22f 100644
--- a/builtin/commit-graph.c
+++ b/builtin/commit-graph.c
@@ -111,7 +111,7 @@ static int cmd_commit_graph_verify(int argc,
 	if (opened == OPENED_NONE)
 		return 0;
 	else if (opened == OPENED_GRAPH)
-		graph = load_commit_graph_one_fd_st(repo, dir->abspath, fd, &st);
+		graph = commit_graph_read(repo, fd, &st);
 	else
 		graph = load_commit_graph_chain_fd_st(repo->objects, fd, &st,
 						      &incomplete_chain);
diff --git a/commit-graph.c b/commit-graph.c
index 9e5656992eb..08a151af29a 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -257,9 +257,8 @@ int open_commit_graph(const char *graph_file, int *fd, struct stat *st)
 	return 1;
 }
 
-struct commit_graph *load_commit_graph_one_fd_st(struct repository *repo,
-						 const char *dir,
-						 int fd, struct stat *st)
+struct commit_graph *commit_graph_read(struct repository *repo,
+				       int fd, struct stat *st)
 {
 	void *graph_map;
 	size_t graph_size;
@@ -276,9 +275,7 @@ struct commit_graph *load_commit_graph_one_fd_st(struct repository *repo,
 	close(fd);
 
 	ret = commit_graph_parse(repo, graph_map, graph_size);
-	if (ret)
-		ret->dir = absolute_pathdup(dir);
-	else
+	if (!ret)
 		munmap(graph_map, graph_size);
 
 	return ret;
@@ -508,9 +505,11 @@ static struct commit_graph *load_commit_graph_one(struct repository *repo,
 	if (!open_ok)
 		return NULL;
 
-	g = load_commit_graph_one_fd_st(repo, dir, fd, &st);
-	if (g)
+	g = commit_graph_read(repo, fd, &st);
+	if (g) {
+		g->dir = absolute_pathdup(dir);
 		g->filename = absolute_pathdup(graph_file);
+	}
 
 	return g;
 }
diff --git a/commit-graph.h b/commit-graph.h
index f0e7cc93461..8660c7fe698 100644
--- a/commit-graph.h
+++ b/commit-graph.h
@@ -117,14 +117,12 @@ struct commit_graph {
 };
 
 /*
- * Load commit graphs from the given object directory `dir`. The directory may
- * be given as a relative path; it is canonicalized internally so that graphs
- * loaded from the same directory compare equal regardless of how the caller
- * spelled the path.
+ * Read a single commit graph layer from the given file descriptor. The file
+ * descriptor will be closed regardless of whether loading succeeds. Returns
+ * NULL on error.
  */
-struct commit_graph *load_commit_graph_one_fd_st(struct repository *repo,
-						 const char *dir,
-						 int fd, struct stat *st);
+struct commit_graph *commit_graph_read(struct repository *repo,
+				       int fd, struct stat *st);
 struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
 						   int fd, struct stat *st,
 						   int *incomplete_chain);

-- 
2.98.0.rc0.245.g55e557da3a.dirty

