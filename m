Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797621296;
	b=plNrUx8sU7E6uY3KKRqeDbaylCbh1IMy0fcAbBfoWpgUMcaNBbDntGRINu/OWdptw4II
	 9MRm1PAyzXa/RrV2kE1bba7EIiRUSfmQBGaVfGx3AuedWiTi3EOsXvMJmOiWj4bPYIIei
	 zB+pea20INDjO9LcYpl5cpd1RBAKzY2GDY0rn/pkk7boxnotz+Ngkg+Un063MYRbvMKmo
	 665qFEj9s0aO7qH1I0TMmUhW6HffsPM8dfcpaMmH7oyfGdPRpRNSKn/FxUMv0EBRmy6se
	 itBopxhBtnwG/2MMbY1YrBP2iRUUmtNEcKNgfUpyIU6w/vaRnseJMwKHsAWSxZFqCCg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797621296;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Transfer-Encoding;
	bh=3MPJ2J0qPjTTi4wYily98g61iUlxthPikfEfqFBq+RM=;
	b=mOflOd7RiA4wL/IHzBpkalmMCwefAaHaTprl3ylyFLC4lyHHrySUBEQeF9qnsLqpAibm
	 ikQK3doelWQi62V7mUZ/eaoVXatiyNEWiOOJp18fC4tVwROclFUVma84/trT1vpEwSbtO
	 +jU9QZmOKNFXJ08m3kT7yRZOuOBAEpQDsk2Eq/tN7KC2imCfGn8VonzK9hRI6H0ieX2J+
	 +1VI4ZL1ic3tQUaZh9JLd1gY1Jq3/nVg+OlHPCfw6Wwqo9zAKzXMks/tU/2Bxal+I6zhK
	 7sJhFMr5vzpiuHludZe2FrGodOKv+NiFEq4+ZJeX7+NgaPlliJLH77HUyRYDx5ReUaA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=B7CG8XnQ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NonDEHCI;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D59DC606A683
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 19:14:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D59DC606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm1 header.b=B7CG8XnQ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NonDEHCI
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 2ADCD7A018D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 14:14:50 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 14:14:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to; s=fm1; t=1797621289; x=
	1797707689; bh=3MPJ2J0qPjTTi4wYily98g61iUlxthPikfEfqFBq+RM=; b=B
	7CG8XnQOdeXcgikl9GYPI9F1iymwzkLc9QSvf1G8/InUMke6RllZDUQ2X4M2QCEa
	8+6k4/J7ENuoCfBSJK2zwiLlSRdl7rdR7TtZ+I9ah6RzvQDBdN0u3ExU3bOvxjaQ
	c59jzgLaQCJ6hoiyNFBFG5TCNSaaH3pQk8iwfTk/hQ//RNxaNQJf7T3bh4MauH+5
	ymmYcNWE0+5v6k9c0XlU+2AfE1WBfTm1UNvXqijEpTts/O2A5V036flUSRmdKu+d
	FVCbvIzUDPqc8ViIS74F6h7T5oA3NFCU0JwZwOJ5/J9u/Ppc6gjsq+NXYzNxQAPx
	Es1jD/QOBAcBspUmCalDg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:in-reply-to:message-id:mime-version:references
	:reply-to:subject:subject:to:to:x-me-proxy:x-me-sender
	:x-me-sender:x-sasl-enc; s=fm1; t=1797621289; x=1797707689; bh=3
	MPJ2J0qPjTTi4wYily98g61iUlxthPikfEfqFBq+RM=; b=NonDEHCI2eRrlzH66
	4XM/4dRs+ZuC9wTcPAEua8FHWmOv9/Dv6RiZbTbNMu9lkgdNk/sOryo3dg2waP2Y
	lS2P7kvamzv12eDO8TsM/RIJxb0crHI2eET2IzGKIpts394ynZ3t8QQ7D0mWYhlc
	t0hyH4RxpUZteRpu9cq3fdmOJIreDBlux1aNISZnrZzkb/Vq3LmMwKeBCtpDZT8i
	GuwOcHNjQQTv/YWT/RMBZKvjnebEwJs7jgEdyRid4Yc7A6SHPCCTMacmRNlzMv59
	ycAx4DEfi4KVxJEAAgEKDSix+F6WorXUfvjlcq+6e2vjqgyOByH/HRzyqfCS2MjG
	fgH4w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797621289; d=fastmail.com;
	mf=PG1hcmtjaHVjYXJyb2xsQGZhc3RtYWlsLmNvbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:fcoHDoRKE3f0akmB8swHLI6BOykUQG6qw1WPPsxm+HERiaA
	tqhLf0tbMN8rWC201PSwbAlxp5XnIxxRFntDHVCISB7f+5rK3eH2emoh557aiRNd
	k+n+gxCX14lGBJuJSurGZUemZ172fj6BAKqo7Of9ofuA0TTwCfJCajB+m8AX4enH
	ZeOlZZIXMPUmyRDEtxmt1m/9faBAk9YBIro4L7vxT7H1e/j7Bf6iqkSsW3jTdNZn
	dhO6bVXcJCtiOo6CWr7IEer7zbzCqKVbBmbUVLYm3o7Q+GdsYNyU8doQYj8Q+DJl
	eMrDcR6QQbvZ3fSgwgApcFtQE3nj7/ldB+58Dmg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=11;
	hn=cc,content-transfer-encoding,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:sU4Lmf8+ih+/CvcgmPZp9GJYghQ/OF1ss41JZWASUus=:cc0upLEptkLf5BEy75y9xjfx2A+KQ8WtqWDMgSaz8T4=;
X-ME-Sender: <xms:KYYlaxQSypW95GpXW-YPDvuo10sl5Q8UAV4nCC9K09ttCCtqWfIobQ>
    <xme:KYYlaxqR5HAEM7krBq_y_EWufyh73I5nmXPmrrb8XVgq0WZi_-ZYH3CWXUFBE6Jnm
    9wHtcUtLWp-hWU06BuxxkPH53GOSSBs9pcPaaxr_aEl4kghVCkC1FNs>
X-ME-Received: <xmr:KYYla_K2uV4--1lPxvCEnlXaVSykrzNpADCqNJkwpXBSfp4Gtr50EmCioZPcqwUotL3s56V9Re4AloRSu_jn3-CnoiHuaiYsa4MqVXe8aet9>
X-ME-Proxy-Cause: dmFkZTFwspsK9UiCi5kJWqpCrKuXjG2RzHyRnrsvY853Qu2Dc0DxubYHKLMZ/Hunl/e1Zs
    caba0JZvnmnywAdfvAYrKwWb7rpmstNXLQ1BlydsKdmzkyJ7eLvpWQ3ZnbA/sS3C7l0VGD
    JG0qtZCs3HvceOWS9xWlzLgk1mGmd999vG85erMMWIcjR+79b+s4q5BXl+bKkdOkLUPOqd
    YgYu/o8WLgpAsZIP8zZIV6vggjcLPXopZ0NqDNknTteXEQ0VJeynNJ/3hiMSebD3vJP8Bu
    bqQilAmJoftsnRTBtP9X1gM3Uo+/uI05ZTZxbIV7QmirAlQpvanzMybGZlaPdEkVceG/ba
    H5YoSunO6UxfKFyuE7e/kSg7yDduHUiiM5shkUSRUZD2gwGVOsIKdwtLG0Aj22gsLLu674
    ZPvU+upbwTePJoSN23dvmXo9Lz8+P9dTFk3XeaL69JbmouJS4nciF8PRn7ZCnJwH2i4kku
    UTsT6tceMpvq/9FeJcbkxfvnXeOBAY/x2sKPQc8t2xRwVeuLwm3my3bKQMuuyPrhoESNEj
    KUTiOHAYlJ5kJXiNFswUYlWHV7WIBWvhVtfgv7XNQjf6aE2TAOwiz3eGln5FaC3apFgbgv
    WBTuTM9sGHuyQ1hLV2nd6y7Hr68/3L6HIyovGIBqqNDI/dAUxfcAIvwi04kQ
X-ME-Proxy: <xmx:KYYla0p7KTggoQ6csP3Cc-d2aN2mxhMQu70SKR7KHzV8u4nFUkefeQ>
    <xmx:KYYla3y3uzetufP5d1_bhWzylaIEdbRwRspOGZRtmcT9vEFe5H-03A>
    <xmx:KYYla4PhEhSHkyllB3L2GWzTYK7scPec9wNT04v9v2yAv8JCyiVYzQ>
    <xmx:KYYla87-olfZtWdRmpofj2_pH9wJGVnoFnIjayHb7nwuWEhLmdCIBQ>
    <xmx:KYYla_KrD-WbtawsBmkJE6fz-H-0-szkT4tBgNxDDrBQAcynsCiF-n3K>
Feedback-ID: id2564aa6:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 14:14:49 -0500 (EST)
From: "Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
To: gitster@pobox.com,
	git@vger.kernel.org
Cc: jltobler@gmail.com,
	ps@pks.im,
	"Mark C. Chu-Carroll" <markchucarroll@fastmail.com>
Subject: [PATCH v11 0/1] repo: add filtering options to "repo structure"
Date: Fri, 18 Dec 2026 14:14:45 -0500
Message-ID: <20261218191446.181355-1-markchucarroll@fastmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261130204858.3538546-1-markchucarroll@fastmail.com>
References: <20261130204858.3538546-1-markchucarroll@fastmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

The current implementation of "git repo stucture" provides summary
information about everything in the repository - all of the
branches, remotes, tags, stashes, and notes. But sometimes
to properly diagnose a problem, it's useful to be able to
filter this information to get focused data about the specific
part of the repo that's exhibiting a problem.

Update "git repo structure" to use rev expressions
to filter the set of objects to be processed.

This implementation makes an awkward trade-off involving
"setup_revisions" which results in doing the ref-walk twice when
revisions are specified on the command line. In order to accept
the standard revs parameters, it uses `setup_revisions`, which does a
ref walk and populates the pending objects list that will be used by
"repo structure". But this ref walk doesn't count refs in the way that
"repo structure" requires, and because "setup_revisions" doesn't support
a custom callback for its ref-walk, that's not changeable.

So in the cases where a user specifies revs, "repo structure" does
an initial ref-walk as part of "setup_revisions", and then a second
ref-walk in "count_references" in repo.c to count by reference type.
Further, if the user doesn't specify a revs parameter, "setup_revisions"
is not called, so the "count_references" walk needs to add objects
to the pending list. A parameter is added to "count_references"
to allow it to distinguish the cases where the pending
list is already populated from the case where it needs to
populate it.

Differences from v10:
- Fixed a bug in object filtering, where the named objects
  in the filter query were being counted, even when they were
  negative filters.
- Updated tests to test that case, as well as adding a new
  test case to cover something we missed earlier.
  

Signed-off-by: Mark C. Chu-Carroll <markchucarroll@fastmail.com>

Mark C. Chu-Carroll (1):
  repo: add filtering options to "repo structure"

 Documentation/git-repo.adoc |  31 +++++-
 builtin/repo.c              |  39 ++++---
 t/t1901-repo-structure.sh   | 207 ++++++++++++++++++++++++++++++++++++
 3 files changed, 263 insertions(+), 14 deletions(-)

-- 
2.53.0

