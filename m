Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817949;
	b=AdQ1ha2eZc0nBqjux+uYYW+WPKWi8ilxy27VL8mnsulw+Mde95hJUoJ7gWop0dHgqZoE
	 cKJV4VYi8IugRSRMMGyHEhSHPEgzhIRhP4TDa0hOzQNaxaIw0TyvsGG5dzouCYTKJ14Mt
	 rd3uIQS9sacltUHzqyEmuamJhifBNVnPFU8m1lg0eD6jXuZdoeTOW+3SVREfBx7Cfsyhb
	 kAwxZvoWzLNhy5EE1NqYCYR0tNjW15I4h+rm1Ihdy3/YogrBJPF47wbmRRN6fWdL75fcE
	 j8sQDjP1Wz8RAMSpwiNvIg4Qc05r1mBLfWktEAwzgxR3mDhj4e9NxCqLIFu1fIiItzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817949;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=fWKdk8WdqTwVlmELXPVXYM4ehRu/CtoC/am4HKotafQ=;
	b=jzZ6V5GCdYsp6b5VhPRYDZbODkgDQvovGvFRlBVChDIZQNYUpmtTNDBBy9CwmZE0gXiH
	 p1o0uBVadNFj/KXctAyyBZkDrFFXv+lWNv/qao8LjmKmXs1EOdfpp8tRDrjbdHjEeMkKV
	 Vr3ndmELjN9Um9SqxKNsEHOGnZAO9St9Izqp4pd9xIYUm2KTvLazkWJTq+Ntfm49D6Ax3
	 3AiZJ7XW/OP1leLwgFpRJ8wFQjhlwKPCcFHduiJTe1F9+U/6ZTyl376CnPQiu1qxOBjhZ
	 YuhDY7cow/Ze21zp7HmKe0ISUNdroIYxCDZ+J01LJ1BZaYsXfkAMSLaDHgvoHVtC0tw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jB026flU;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KnKhxZfr;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 09614606A334
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:05:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 09614606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jB026flU;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KnKhxZfr
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id D64841D00388
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:05:08 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 07:05:08 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817908;
	 x=1796904308; bh=fWKdk8WdqTwVlmELXPVXYM4ehRu/CtoC/am4HKotafQ=; b=
	jB026flUysyte+QDcEsxbsx7Sw5FGvqx0YEMO4DOZ0pWkgobEiL7nITR638+/bam
	Rd9dVXFKfvI/GHiCE4A7CA9NQiMmPAVowv6HFvy3vSJecX55LNBfRbLdJfguy6r5
	EraKzEcdbfkDcvaEM7SuV3kjqn7HFOqCk4/o73aR3VNlJSKcuy6bFjrsZnu6bvcM
	8Y9ws54zvrHT321OJBnn5w4YLYScEKecoKKdkG82LFkHd33T/oLz3Y1hV0hFWM9O
	jbVtKPE3YMJN0bnaNfOgbkrG7y9QcHSgX1NmeNeBljrlJtNL3CikcNBDKNxhbqlA
	63FnIGM4VVtP7VQSBDAUxw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817908; x=
	1796904308; bh=fWKdk8WdqTwVlmELXPVXYM4ehRu/CtoC/am4HKotafQ=; b=K
	nKhxZfr9rhEsJUUlX+5m24J6CyoniPGDWlOSLNiabn+FEB6kgn1GVR3fEvfOf/cg
	PqtQqUysl4MLMuAJfgwkBBsDG9Jp4KpGI9tKa5L7RayrDzfA5H/VKCvG2FWxu1uv
	sbXhpNVPH3+XtxoN4wk8rrP8ffxng2CL6gzTeMVyV1h+HcRNOxytcChkG1KiwnDU
	gF5uOD6Ng7ruPi1pKA357TLssVF02xynCjLEs0unkSHRBivuoCszLSObRhiF54Cq
	7wMwbMsUkxhk7Nxzzd6bsWcPSBs8kM/As1JgNlRnU2tpE7mGou5ZZRWIbpdgE2UR
	32kBAqnma4A+3jFktn+Kw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817908; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bAwmnijpAwFdwg3tCb3X/tZv0BhIlSXM2Iz+yyCJomBEJTh
	+PODS8YQgPjV1UHrriOL1qbL23E+shw4qFRYaVNnZQThymwH/LJYV5wqY8WRgnGc
	rAgVHXv/RWO4Fy/stV2AeaMo6rOijMZpPvnkEoPMPu442DuuVcf13rgIrF1dIxdD
	/PyBaSPuukcDwdW+oRffW78O94TNa/tpylo4JRK/3iFDTFGDPRv31wIzFlraXZwA
	SpShuimtK23tRtBLgyzk/efa7/H85QIWBXplVCF7kzkXf2ddnMZQHG7MDJl1hlOR
	wnbDjt2lnJPSuw5I5rvpEdHNjIwKNOeJMeaaBRw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:4028Zzy9NusaYiwzc0DFrO+qjuSWP9FP8PxoaZIsJpo=:sMZJDlIdIz+UHpeoARHWP3zCVRgwC2vC/U98bgRR3Jk=;
X-ME-Sender: <xms:9EMZa7YnsGe4gSOBQydxaR5IseSZp2-JTAEQbEMiQXRAa9EAnHpv6A>
    <xme:9EMZaxYtpTy8phpKU7-lFDs9eoCGP2UP9R-HWtfRGWa8rDtdw6N1xAg0kSB5bwbKf
    xRR7Xf5GxLH8lHmBuNzprPIzCAzImM06s1tJMsu5h-eVrTSAzPCSbk>
X-ME-Received: <xmr:9EMZay8ECEvKRhRJtPIFcm-YKRDDZtPMBHNEn9_xdHIQlL2ktgmZVqb1ZyutjkMdxuk2Sw>
X-ME-Proxy-Cause: dmFkZTF2Zbdb1339jdvixe3zrHjlQOhYX7z+/QtnOE+eK39aBD9+jKbwO6scntLUW84UT/
    a8OBMAzYgj0scTqPw4SBAGVxNoJ70sXYnELnXWdZ5CnSw2ePXcPX3uTlnq3OSlqXVlJV8I
    hHLXGAQtJaZgsBDfRD+kq4HhQD/LD+EzYZTtCi+CTNxRWnTUkEo3e3wNTWCk+kTb5Fkf1w
    9L9u9s5J8WUuSWGo4/YcR8rhQLN27jxsLdL3ObCdv0Sd/vOkWNk92vqbGTw9Ev3cYSYVvW
    RFIVILgT3V2zoXFt6piwEMTQJKVS/J023aGKFNlcjcjeNh8i+em/p3x0rU4pDZakc6lsdS
    p+vTDc/HYCIfYrfXR6X3JBv+7EtJBcsiI71YpJW3mr7QT3Xdx6iOSIYi15ghbmBieHFlBz
    0UA9pqcUKRrB4aWD23eESspM/T7nvVdoIw8hI2UyASgowh385fvrct9ZcoIukxThEZS4VI
    aVmCsaaXCvNU9lR107UE9LFbXHJsK3DkFknLDCjK2ecFh9ljC5N9J5FExOOAvG/REMckrO
    6glS4I3dsVXymiWFuwt9Xf42zAX+45qwtrpQCWUNm7fsXqHkBIFJIaE4dl9ikrtZSRTVC9
    h4CJ23i93Ivn5DuLiwMbXti3vM8ufYf/KSeYFxjVUk6V5Rz3gc3pKjxNDTDg
X-ME-Proxy: <xmx:9EMZawgQoJxdPAT4YAYRuBDQWFzRJUjwradnVMJerAdRSuGrbAb78w>
    <xmx:9EMZayc5L-Ny5qXM7UvdqipSce4yTvkEg7horGO5wUiDOIkdGvRckg>
    <xmx:9EMZa3qt_vh9G4ugGNSPQWuDMM_kULbsJUHFS28CwIDGh4Vdi8AtOA>
    <xmx:9EMZa3CMrhSFGQB2Xx4pz703TOMR9QDxkeRGmRGXxOG2UaIhWXH2OA>
    <xmx:9EMZayebuR73IsHwd58wYbFrPZb9M7dhEUWCuJTxhkdOI6ms593YKCo_>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:05:07 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b429d0e1 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:05:06 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 13:04:24 +0100
Subject: [PATCH v4 6/9] commit-graph: expose function to finalize a commit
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
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-6-1ba9a154d865@pks.im>
References: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
In-Reply-To: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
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
2.98.0.rc0.336.g4424ad2c13.dirty

