Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796367247;
	b=YQZF4jDs/FjiHLiCA2VyOw+RMwwXaUSFvrk63vdz9/T+8FlZ1pzR31dMkJw8JXp9U1Ff
	 XZu8KDxdQ+lE0fYivtuaiAgj7feNxSUyPCuSIxRRmpAWeHUrsnYRSE/8RVp8vmQ2NMJVe
	 TG9zkbSw9tgyeansLyoG645LtvMhfnyXwKScmurRDiIuTqVr1tD4oQN8pZca1m9H0vPT6
	 QtiNxi/QOHyiDQYf850HC8wt4/QsNM6fmODuXBuCbrE18xqvxcyh+TsogUtJFRj9o/xo6
	 izSpoBJFNRQDDd/E1gdPJUVznWRZ4Tc9IwmS0Oex43ZTProRrgiyoPyAT878cDAFYdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796367247;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=QIlqwo0WFE+9w242rBmEykEReumdowG9yYEk6bG96RQ=;
	b=bMcf4WqaJa8usf96Si/xxbSdyy3IJXbHnN9N18ZJbZRH3f9ChwlDzfFRQpaifgJ/klBB
	 47q5krIPKS505StmHkXNalOp5ZaO02J9utaYGY8R91aOvs+gJZxbjTP3S0Ex47iQ/LDX4
	 fNOKdILjn4m7S+0qa3wgMec9RgG6dwb6M3dPG+ddaDd3neQ5+C6mI4InQjoJZgsrYplse
	 v5e+invZITdcjUVhlPKZyC0P09yJzpQsu7mqV5vcrB3UwKUXmPN6hLOSNTajpDbk4X7qe
	 8DrERZrjKD+cDjaQEyS6lgUD1Ul32ZBGX53+3FOKWxuWcZmmt64nj/RiPV9Zg8RfERg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=y0bTRQWk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iN2eIbug;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4FA94606A336
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 06:54:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4FA94606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=y0bTRQWk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iN2eIbug
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B64277A0187
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 01:54:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Fri, 04 Dec 2026 01:54:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796367246;
	 x=1796453646; bh=QIlqwo0WFE+9w242rBmEykEReumdowG9yYEk6bG96RQ=; b=
	y0bTRQWk513aqs/WR+fXuOWKZu+Bu9o2OgKgl3XjWj8pwD1qrMnq1AkhFRqD+B/K
	HLYLEJDsv4zonHvO2fNxW7v59IYqpjVI1/Jv/slGvTt9RYDvTYDBOcZwVTWQRDb3
	L8ETjtW6b+ElJjZS1EUDJzOH/pgInjH79bzfHkVi87rdM6k7fPEx1K3eyjDKjPtc
	cyxo7tGE0vTwZBZ9471d+YymkFDLQESvS+puct04BQjCM9UweEpamd4lUakj6OYR
	Ayyg3b2Gz0bncfhcCgnW+i/clLtL6ACvsX2dpWFjZAYp4qkaZKHAHg1dCGImoIFV
	bg+Qc/mXxI9aNXsW/NQcIA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796367246; x=
	1796453646; bh=QIlqwo0WFE+9w242rBmEykEReumdowG9yYEk6bG96RQ=; b=i
	N2eIbugQF6FqrbLypsJjlwbAEuArfDWVgWDAA2tpYZFmRWSvDh7wOE5nLZtynYqo
	lCHxIprr5jOYDvigf0tnt9Vs00W7LrJopKi8l5/HUgWIWQz5UzGtNbVJDEOkGNPk
	OKQxThB0YC0/RBFX+uwVguLl+p2B+BilRG+yq2Swc8M9aaFEiPnezhBHjwL1ukAv
	ciVrYRUf6wEq3Trq/d5y7fYc4jPB4Ccv2Qm+JmDjRhbIzKLvbE1L8oJswnCJuxKS
	UAQ2/YuB0FkPVFW3WsfXwUgxKuZrPHOcuabcg9cLBmDBwzuvf7y7O9nmDzCRMQve
	MCUM5bdSVCrpyOF9H2hjg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796367246; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:k8JaI/mGvz8co0w6KJPBwtTqwUoAWe87BpPPEJ6yN1nIGe0
	jOMLBH59gpIci6jCpswuAZS9/2iBucpuAWsMnFbBi5KfN7ukOpZF0jEmjnUv2DPB
	/PGH3UbRwpTOovK37+JLZAou5Tbrv1Keq2s99tf66xzrgxPSLTPj1zPuabsEp6zP
	IhU0pdxNQ+BCqBbI+TG0g+mRePjvVLxHnWnv83FKCN2Ds8jqCqY+XzGxyV8GrVMC
	aiwbhGUEFnSIDvlBfkxdtAkVMYKZRKBA5ps+1oGA3qp4XTg2KFeZaS3aCvxv1g/t
	lTJuLY37/lNne1A/npyFhZ7Yv0ELHFTHycw2kbw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:PZcNp+ffA56qrPro/5UspVcN6omH8UgT00zUAcPPzFs=:EEvhzYxORstJisHcADzgFG6IE/IrlI6Q0p667baVdPU=;
X-ME-Sender: <xms:jmMSa3NqQqbItqXF50R-gmHxU7jKoHFYbGghZj7ZaJtL-K1U5loO6Q>
    <xme:jmMSa49lHbUzJPLwLKOAKiij8csC-5K1r30OZPRE0JwGfr3I60c2_I7jxCFqJ3CvS
    hdtcBrzpYxx1KFx-puXMVm0DUTsX69uIaDttJ8FZqaBl2_zgVUGBis>
X-ME-Received: <xmr:jmMSa7TFgJavRwzSfzYm6qe6OOICfSd1eawV1ysVWSxZzrqyurAVfVmt4vgZeEUF-Kc1Ow>
X-ME-Proxy-Cause: dmFkZTFwBmw99zSoLckL66grNTPYxg9RIg4KO1p7ga4+6vjpKDS+9O3kDWB1as1nbqb6Np
    Ju4q72xvPAez2bVhsNW/q7mEZOoJz++XWEkgsKjueg3SJ75YAB8mXeTOWFggJhxyI7CusQ
    Qhs7SmgX9fmzX0eA6E6Z7HQIHXEP2K7qoa4zIXl4Rv98NHarHohZkTE2TDg54oAwye6s/K
    2Jl+4dHKgSsausTB8BW2v6jAgbAABu1MQWMf9/Dg7YmEee604u3lOqtfyViYoGim3HXWi1
    9SgnpEdYdyyUpYMcTOk/mbuFd/ZTeoF1gTq0RoVgcA2FM9OJxPRX2R+WXiK6Y1r+L5JFQU
    zQglgfmTMz/jw19WidT5rbkw0FCYw6bJCAjmaUNwhORCVkLGv1m/zWQC2jDZQVz+cHDKfO
    j2pzoRRu3EyoApfwGGFOtw2X38YvzhEJsKRlaNnEkGzLTLBlbjNi+vLYpyh63I4vKQptWv
    E3u81Ew3rTpLBUDAXozs8aXVVVVtG2mc4nVDhF/D4J2cpmJ+ktgZwsyoYozPVg/uIQKYsX
    7JT1Wv07udUaXhbSxwyWnNMwVOnvVzdZE1t2HMb4M4uCUqDb4kgC7RqjsOTiAeHsFGoNXN
    MjmkaYph8oZTiLy7cxh4/yuuMfX8qBAxMGGmoh1OA9iqJHmy3mhKzz5awt2g
X-ME-Proxy: <xmx:jmMSa6nzg_l-hwSnayBwa4WkeLSh3YBx4woZ2q5nRCDCUxBChpuNTw>
    <xmx:jmMSa7TKJaVi-9tKVvzLUULR-LPJ8zQ_HRKh5yo-FETWbyaUPx_yJQ>
    <xmx:jmMSa4NUu4kcUZKnNHa2ennicr6q7ZlLh4jndXx2eO_yz7UoREV-3w>
    <xmx:jmMSa0XBX_2ZSnN7GlBsySPe1erOnJ31v7HgFx2LsUi5prxE13NeIw>
    <xmx:jmMSa-yUfJEulcvnXMF5FYwyzTF1LXW7WgiveHpvZy22JVbNt2Va-qjc>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 01:54:05 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e874df70 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 06:54:05 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 04 Dec 2026 07:53:41 +0100
Subject: [PATCH v3 6/9] commit-graph: expose function to finalize a commit
 graph chain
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
Message-Id: <20261204-pks-odb-pluggable-commit-graphs-v3-6-85dafc8ce396@pks.im>
References: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
In-Reply-To: <20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

When we have loaded a commit graph chain we need to validate whether all
of its layers have been written with compatible settings. If that's not
the case, then some functionality of the chain needs to be restricted as
it would otherwise yield inconsistent results.

In a subsequent commit we'll move loading of commit graphs into the
object database backend, and consequently the backend will have to
perform this step. Expose this functionality to prepare for this.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 commit-graph.c | 9 +++++++--
 commit-graph.h | 9 +++++++++
 2 files changed, 16 insertions(+), 2 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 08a151af29a..8ba7aadce0c 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -574,6 +574,12 @@ static void validate_mixed_bloom_settings(struct commit_graph *g)
 	}
 }
 
+void commit_graph_finalize_chain(struct commit_graph *g)
+{
+	validate_mixed_generation_chain(g);
+	validate_mixed_bloom_settings(g);
+}
+
 int commit_graph_link_base(struct commit_graph *g,
 			   struct commit_graph *base)
 {
@@ -701,8 +707,7 @@ struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
 		}
 	}
 
-	validate_mixed_generation_chain(graph_chain);
-	validate_mixed_bloom_settings(graph_chain);
+	commit_graph_finalize_chain(graph_chain);
 
 	fclose(fp);
 	strbuf_release(&line);
diff --git a/commit-graph.h b/commit-graph.h
index 8660c7fe698..1f7bb1e91c2 100644
--- a/commit-graph.h
+++ b/commit-graph.h
@@ -134,6 +134,15 @@ struct commit_graph *load_commit_graph_chain_fd_st(struct object_database *odb,
  */
 int commit_graph_link_base(struct commit_graph *g,
 			   struct commit_graph *base);
+
+/*
+ * Finalize a linked commit graph chain, where `g` is the tip of the chain.
+ * Must be called after all layers have been linked to check whether all layers
+ * of the chain are compatible with one another. If not, incompatible features
+ * will be disabled.
+ */
+void commit_graph_finalize_chain(struct commit_graph *g);
+
 struct commit_graph *read_commit_graph_one(struct repository *repo,
 					   const char *dir);
 

-- 
2.98.0.rc0.245.g55e557da3a.dirty

