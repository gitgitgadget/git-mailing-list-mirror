Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797659397;
	b=V71Z8c57QZyJM2cppDWOlVIV621TnMFxS3KOH+RO0INjsN57KEiTHUd2pqukk+LaGdSm
	 Ge5NuEn2VlV8xaQSU84mHinQ8PB3Yox5yAzQJ8gzen3n6Yab/buP+4TMoWvNkJoIGzhdE
	 ZQT/GXGdJ9KthwSboDGOLo1OPK96rL4egBMygrLSiA2TgncegB70Yvw/aBuCyNxBumyeS
	 CQReaIRLS2UDMQNj+NEdDJlB6hFtYVF3UA105tK4yF9GSUgqs3zsm+Qfaug1ZT9uZ0qbi
	 aE9AIjdcfdS5e8qxcz66nSWFbol8DaZAO9Vnx/1Aj5U0PcncGKAKE1ruOAYSVO86m6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797659397;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=JGZUFo/50NCyO7Iz9Sy8MFeJfgfcdyWDXYdBzcfDXrg=;
	b=MsU5KRhA+zEU0vXDeB2S1A1cg+vgmR0+vTkpowez24ku8740tJPBwJkpNHDiXNP1S4R+
	 CAaxNfGE8gBqZwoGS2+dwGW7iP2/dU+H1V+een6/U4czAgJWbq4hoc9I1+KjW0CqxVr+8
	 oxNJu664I8LtANQhVEa10SEtB86oupmIT8TfgnLg3XyHi2y8Z6WzYWMVwwW/tC5x4/+bg
	 wzVFDm6G5Oc2sw+ut1S+KWdXtp3wfLirnsnilIEbmYvFxap+OeTmo9KjtCzKCeDybxGtZ
	 oEt80vsXgK5HGjN9ECb6oH+sQNcryMsETFsQjuSta/PQKfpWiN+qUh3lqSA7prus36w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jTTKtdPS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ctVRvHVV;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D5DBB606A32D
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 05:49:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D5DBB606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jTTKtdPS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ctVRvHVV
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 337DD1D000EE
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 00:49:56 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Sat, 19 Dec 2026 00:49:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797659395;
	 x=1797745795; bh=JGZUFo/50NCyO7Iz9Sy8MFeJfgfcdyWDXYdBzcfDXrg=; b=
	jTTKtdPS5Ti3PtAT/2WfunpEEeCYXHwt3Q6qw2IiAXUo57rmY/ue1dPr1J1g7QyZ
	zrfExJ1hOqF7yRtzyVL281XX/uUJDNScmXHY5EqepfMhWE0KdG/5QszzTkXJcgXy
	QAIRzsfQkZM++UQGH5iXfFiF6wYYbZ+yomtYtFQRXnFEj/4HyKJVuiL8hSigHz7L
	rQ/17Z8nyKKjY93Si22r6i2Se0W84eUwOz3hkKMB82pSHgHYhxkKfFlkalt0sEZF
	8A2hWBSxbGfFDaxyTnKn5CEnC7U/yAjInq6HdAwSTqUYtWLfK1e4jsey3clHdOGS
	PROeKh60LuFtJI3eYcgJ8A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797659395; x=
	1797745795; bh=JGZUFo/50NCyO7Iz9Sy8MFeJfgfcdyWDXYdBzcfDXrg=; b=c
	tVRvHVVXfJKpjFymAocl+/YilutO7HVlwPAOceKtIPeHgIWsXCqLyVCsURZTwqeC
	mpUSZ2m64RTJYLBDbyBYTIvgl7Atmt+46I2uefGznL2J+fwcHkUP83vQIZfCc20m
	m7JLXP5kWVmJwgd5++V5cPYrUBhE45yr3bbjx+EwrY20v9jV89xicPBQZ856BQfx
	qWq1LCVUA8qwR8gkVxrSG7EFLr2dFRPvngsU89yTQtxw8VEbC2VMQM2sy7eJtbfD
	t0eTsxEB5uocQkk8DesfmpGXs6S6oOg4F6V87/kmzBO8EC1NcmfbPxvtLkKr+rwf
	s/uyIZojMDOB7er6/LgYQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797659395; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:bA7Yya10v+6idvuC1gcE6QC4DzTbYeJd2xIRn1mE8OPmu+i
	Jnauscps1rTy6WqLnfvABjQOfO4kGH3AxHVmxDhUCRnPgjK8g9uJ0KN4rmg+ZVhw
	ot1M3s3udRZ0hXUMTbf/N1WJaKmqnmyWgRrGEMif4ftVcMEvt1jvQAkICXBBFBa3
	r87baktRFuuwgtf2t2VpuW2LT45SKkJtTnkm/TD4MNk96lp/Svx3hWfnf5iV9slD
	248VD5OqPl+O6kf3/MOZX3BBCgtFjlXgl9YOOn06FrAzU2Lm3VrAsMi0Wnj24Wa2
	xsxXB7IZYT79qJbqnbCHZzeDsR14RhhRbNeY5DA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:RIxZJlXZ2oMRyL4g8YD0Rk0QKrdrcT6AiHzLpseQMOY=:2bb7P6KwHDI6qqUOhcGtmZkiYxzDyVgiHPoNLG5gBvg=;
X-ME-Sender: <xms:AxsmawmL859bRgEKzK8F9dn8h7bNF3B6-CijbHdrRVLnRgC3urLdhQ>
    <xme:Axsma-5DUXIYWSc7HIA-3esRDaly6bJ7ZwW8q2WOKVqBM44W4blSwp_lWTz0sli6c
    BAtL7SqOWFdOZAH-JEOQ09PWjowEFFJhITMg4jMJ_mKiOzcxh3hDu8>
X-ME-Received: <xmr:Axsma01-lkYhWuKV6BrfLGubBgfSFQy3ggGPOkR5niBpLOxsUs-7c__Wjj8xVrIqctWhKY49xSAwEIGnSkzML610xs0YTXZmlg>
X-ME-Proxy-Cause: dmFkZTEkxKD/rdW7w4RbdG4ALVcAxP/vp9b6vtS6FPYHNIn83OHvu2vKuYZ1wWn2V/8C+P
    5Irfn8GaeUWIhJxSR1qkrxW7jLPuaPbM1aZ64KrKkFd3/xPkQLtRz0A2zn0qkNmVJb44ut
    +Ob5h0k+kbi0S3k1hHjU7vsf21bsE6PdxAZr1ZYkKPrfVGeZ47mSjZ5HSTD4gEBhaxBlBC
    kpz1oMXPWf4ipjm4WUNL5ymB04cQ8X46CQKmk2JGNuiYaA69hYZp3WXc9aYlDXAOtRrgrb
    2QgR28Eu0KR4+sTD9+K0G0SJEGqm2qer+/Gm2ct7ub9A4p4HsG9RedApWjEC4Fu9PS+5TU
    UoutwWDLKFkuEOpG3puxiT5MrAuaaX5h0eukBli6mKwuuWgIVtPqsbNvvGzB9k1b2uf5om
    gqbZpFdGqh1p5PjjIfxbaDigCQQUQ8RWKI2F8HF8ZyHMEnQw1IcYrpVcfz2qY2XZmh5YsV
    rR6eplIT4FpOJgQT1XHYP9IUFmU0Wi+pL3zs98uLN/RrbEad1QcjCwuU1RFDEemDgnLILT
    0rWumH4VO+DofLNfYJFu0vT03PwhRlnI+vW65twHnT7YiNXfl3m1oL66PyWJgF36LAzkdr
    Ha9+7yjEOBg1sOID0KvdZ1xqQtpiqAyaCpmkRICPTCynU8biKMRTFi3vbY+w
X-ME-Proxy: <xmx:Axsma5EScu0z_k4_oxsyRVyExrtTdYG2SmJc5CXj6846hKwoOwoEfw>
    <xmx:Axsmazi8KprwWuXYMXYGj7f-BXJLQoX13PLEViuuuzybcsBNcpMZ6Q>
    <xmx:Axsma8BxpP1fsfMtR4PNc8b7xN71S6OBfPBqpBdSZZ-aIAYAcB1Zug>
    <xmx:Axsma1Q_-pxM9o-30Uo9EWEibDLshUUsT-rdCxfLWB8xHhOJA2AnjQ>
    <xmx:Axsma9LwZ2WCpAk6rlTQZtw6TXXHbB_-Kj7zyUsyDVVdfN9dASdFk7Cl>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 00:49:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Patrick_L=C3=BChne_via_GitGitGadget?= <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Derrick Stolee <stolee@gmail.com>,  Elijah Newren
 <newren@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,  Taylor Blau <me@ttaylorr.com>,
    Patrick =?utf-8?Q?L=C3=BChne?= <patrick@luehne.de>
Subject: Re: [PATCH v2 2/2] commit-graph: =?utf-8?Q?don=E2=80=99t?= write
 stale parent positions
 when merging layers
In-Reply-To: <54848ca4cef2e6f38182b51111e5ca4ca076ba77.1797623296.git.gitgitgadget@gmail.com>
	("Patrick =?utf-8?Q?L=C3=BChne?= via GitGitGadget"'s message of "Fri, 18
 Dec 2026
	19:48:16 +0000")
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<pull.2361.v2.git.1797623296.gitgitgadget@gmail.com>
	<54848ca4cef2e6f38182b51111e5ca4ca076ba77.1797623296.git.gitgitgadget@gmail.com>
Date: Sat, 19 Dec 2026 14:49:53 +0900
Message-ID: <xmqqcxqxlszi.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

"Patrick Lühne via GitGitGadget" <gitgitgadget@gmail.com> writes:

> With bb5da75d61 (commit: use commit graph in
> `lookup_commit_reference_gently()`, 2026-02-16), merge_commit_graph()
> may keep such a commit in some cases, but the write would later fail
> with a different error (“unable to parse commit”). Even then, this
> doesn’t solve the issue because the commit can still be dropped, causing
> its children to be written with a wrong parent.

When a child has already been read from the commit graph,
insert_parent_or_die() creates the parent via lookup_commit(), so
peel_object_ext() sees OBJ_COMMIT and skips odb_read_object_info().
With bb5da75d61, lookup_commit_reference_gently() then parses the parent
from the commit graph with '.maybe_tree' set to NULL, and
write_graph_chunk_data() later fails inside repo_parse_commit_no_graph()
when it unparses the commit and tries to read it from the object
database.  When no child has been read first, peel_object_ext() still
fails and merge_commit_graph() drops the parent.

> The root cause is that the commit graph data slab is global, so cached
> positions aren’t tied to the chain they were read from. As fixing that
> requires a larger refactoring, leave a NEEDSWORK comment about it above
> find_commit_pos_in_graph().

Nicely diagnosed.

> +/*
> + * NEEDSWORK: The commit graph data slab is global, so a cached position
> + * is not tied to the commit graph it was read from. Making the slab part
> + * of struct commit_graph would prevent positions from being resolved
> + * against the wrong chain and make the range check below unnecessary.
> + */
>  static int find_commit_pos_in_graph(struct commit *item, struct commit_graph *g, uint32_t *pos)
>  {
>  	uint32_t graph_pos = commit_graph_position(item);
> -	if (graph_pos != COMMIT_NOT_FROM_GRAPH) {
> +	if (graph_pos != COMMIT_NOT_FROM_GRAPH &&
> +	    graph_pos < g->num_commits + g->num_commits_in_base) {
>  		*pos = graph_pos;
>  		return 1;
>  	} else {

Putting the range check inside find_commit_pos_in_graph() is much
cleaner than checking at each write callsite.

OK.  I didn't see anything dubious in the patch, but can others validate
that everything brought up in the discussion for the previous iteration
is now covered?

Thanks.
