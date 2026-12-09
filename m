Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817949;
	b=0NCmJsma1OihFgUxwm0buymGoJQUU4c9matN5oSBkcQBlRugs2A5k2cfWPXhv3OyppPI
	 IT/bCrDJtwatXdCH3GRrYavvKTzHWLF9+AizEu52BtaEJ3jaf8dZKPxdbcFEZt1iwjbsM
	 +3mY9Jch0iX98NJxE1hKu3GHAWxRXSSn4P13nFuRTrV/fHyZ7oUTH/JhkUTVWv9aeP4vk
	 cd/4salgmiZW/awYyWOUWT7+eBse/3WYbR2bgA1SIeLsDWzipxvy/V8n76W5lLPrl4p43
	 acx3jmGNG/JWSsLMoCw1Qwww/a+Pq4iFNZ6sTYmj5w6XNjqRCfZY8CwhuhDUyeo7/lQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817949;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=p3m9DrLt0Q7RMUYMX7a4n9+RiM2dc8r/p4QuzGS9Eac=;
	b=bq6oIdJmtiAcCoyOvVo0vR8aA0jT1E86e49fk7nf8dPZtUQleEwljCkM3iwdkgwm/Wle
	 b3x5NkTWHQmQoYt1D7/95ucr1vfr5Q50tNsqBWth17qSmm2YuX52rKxEl8577ScaL9pnF
	 2cPyUsSaCkx9FQZLusZgW5iZawsQEqEwSsRmErXsTIyiWJZ4BXMcUxVexK/84lbVxdo9J
	 aN6PJZ6RDUw9YqxhcNHs1O2Hq1zORfS+JJg3XpzookCdKBq5kgtDg9n5kCAgdX/S/Iaf6
	 klz69WupQYPydM1WmLOn1wRz67POhM8eMAoxpB9R3tYF0ZDOGnADq1HQ9qKI0m+Iafw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FBikjZuM;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="F6hv4kp/";
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0951A606A330
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0951A606A330
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=FBikjZuM;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=F6hv4kp/
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id 17E2D1D0037D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:05:04 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 07:05:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817903;
	 x=1796904303; bh=p3m9DrLt0Q7RMUYMX7a4n9+RiM2dc8r/p4QuzGS9Eac=; b=
	FBikjZuMPqxAWKXP9schWVeF5QGZPWo0D5/rE9Nanmg7pv50xRyMDTWYi785BQFU
	F0YvJMPZ4q64IM17ITQg37ZbWlmL6yEMHxQpFpt5p/OPJX8dWA/5CxwchANRl2gI
	ZFxUYoKxupbWBxsovsKgbFuZEjIaB0oP9IVTufAtAl48ptOaxZdjfyI8rMVWJSJO
	ynRgYBvlmikgsZvJTVi7TTlCwVwlOzelilaSklKgUmARXjxVX8VSpAm5RsjZPWVm
	qQNlFX/2cGMsgNHawXraXQurLDA6B0pV+q1bxCyfnfWSU7v4/lgTJrnXPsWULC9Q
	q1E7QDDTt6EBpr7Kxd+6hg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817903; x=
	1796904303; bh=p3m9DrLt0Q7RMUYMX7a4n9+RiM2dc8r/p4QuzGS9Eac=; b=F
	6hv4kp/su5awiNsNgTiItKo+J1XfAdR+blj6B1R4clTUNf3P95WyDr+AHVSzDYIr
	jmR2/TWz92jg/ZvCoGs1wsmUCy89qca3/fS4GpMGFe3Gbq0BuH9yVp/e30CkPgpU
	LuNsAFcGLtE3dbBIL5HP36XS6emOp0+AiS0Un0A+wB7DRNTbvRqJUYLsx0ZMN5qz
	18nKIV5m1RefNKSmuxiE2y0vfWxi3PMgDEuWVug7kdUTOeKe5NEmLL+DwiBTVlLq
	LKyMuFkWNi0beUCirE4/RxBHpfXaqpWdeePVzG0pk6AZtNpZJyoEeOT5JN2eavj3
	YZeM52uLwb/2zB+h/uXeA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817903; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lSmxYeloF0JBdvl4gVo/5yW9OBaRkGdJBm6iMsc4NRd97lY
	toI2JEe80ymu3kJyZTaFigxFgxHDVJsxjGj/mwoaP/zqS6KEk8e3p3TS7N4th0X8
	pkJtPixOP8xXycD4bQUc+W9rW3Jtr9fQm3IaizBHlCzYmn4/8XjthXxJEsm6oTAM
	DDyZiu35499kD4vfbJczxwMmV9mlkuzg4qH8+fSfCQ2l8AWOX46V7/qecFm5aAnQ
	tE3JO8+B42u/7iPsqZ1NEFxsvv3v22VLXtCA5yBfYYejYmWsJWxDw4GSETo6BVKk
	38taojwcvS0S6GetEmU407IwFXr5I1pp5WILb4A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AN9fLKZ1Kqrd+BVSe8Mj5Dwxob8mZM0anVskuqNIhQU=:wEUAF6INuzIkONolZaI8WGg/XyK/nIDtzRBZ+0yQoho=;
X-ME-Sender: <xms:70MZa73_Nw8khpIa-cYG73vfHA1wp1chvYnaDkqo_2FO8_nqRNX9WA>
    <xme:70MZaxFyBtaZ6lGnhmpbkAkpMpYajpZnBm0I6-EooRCJg0i8wLU04RWmwASDVfbZC
    9Ta7gbi91Q8r4ZplwIdDcaNwWdhQWJuQOXc08URbHgck4KZD1rg>
X-ME-Received: <xmr:70MZaw7lzz5OQU0HHp8dxGbPzjIlDX8ZB5UUWfJ7hUzl-2261KgiUIo0FFAPHVZbBswoIg>
X-ME-Proxy-Cause: dmFkZTGwnw5Bfbqpn0ElwGi+hadJKaiUxOCg+0zNEFNxs2WJrphVFzYzFqgvLJ47ys/ADh
    KL0QYROFV2gSzfA0W5uBKvKfoLloyQPagkityBRok+1bRFQFHx9sr73NlnUCA7JNeFPxdr
    JK8kHc4e06wsVTt2Bpk2yUT+Rx9csCApBnh6aZV52WEW2cNbUwerZXcwgRNKeLzXIP+GX4
    Xny5lJDt24U4PKSFQIE9pVxSF9NJt81w24hgwKAak5e/rU6ZE2NPEwSGRLsdZIpzpQ+nOz
    qWU4WIqw76/YNYB6LofC2iMB7wsGhfRc9Dx90i8HbchDqxSLC33IhhvBWRBpZlPl3kGlHk
    T0hx5ik0dN5CMEwoczJGEZ/Wfcu6U+HIW9gJul3mVtNtyR3/AtIhfQ6GTKR+Cx0V+OG3sH
    ZP547ItkcfFVya6WccyTREwMzVu3BDo/FdP1AX0nVBTkc+oOMLt7jC4ggIuFja1QsEv9/s
    6WPshmwKxVmmH4SaMwX7/t0CEjBi2L4HJUcXNlPpfPgpiy8OrKLnjqLuhGichnCIlQCd+z
    EJjMKhkE/sdcj27fqm6rhLeyCg2XgNKKRXRyF4d9hX+O2E+25f5RpiuZwK/a2nDkLIkPe3
    mXuKtpHaK2GuYxYYCoeeqWV1G/dhhCUTRKo8YMHCg99zwAcTv6xMTrzGbwgQ
X-ME-Proxy: <xmx:70MZa_soV6w5goO8hrME2T0JySgCXWLjkZ0YNybxcoEq3zQNVlFjMg>
    <xmx:70MZa54qk850r6Gq3ZTTdavxkTayy6w6x1q1s5O8GixOuv7mCCqGqQ>
    <xmx:70MZayVnMcnVR8MciCe9nJVO1hVkot8O0p9piJqsL79ANFgvK8k5SA>
    <xmx:70MZaz88u8DF3S-TBPcVQeF1EecPRxZYoTqed7Mkhq0DAkPtlZu8fg>
    <xmx:70MZa8aokNwgNnM6vx3eQ-Vg7p-rAw5w9vajlvE7-R2vITykRPyYp7pf>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:05:01 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c38bd262 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:04:59 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:23 +0100
Subject: [PATCH v4 5/9] commit-graph: simplify reading a single commit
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-5-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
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
2.98.0.rc0.336.g4424ad2c13.dirty

