Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797008092;
	b=xkNiO88lud4hFX77MN/G1JVFMLB3tM35klf0zCVLM3ZjWJtzKvzBbFUA+fOBH9jRMqQl
	 hiTLPeKXz6N7YOqTXmbbAN8pdGDANdoPgFlAVF4QRIESm33lHN6vyl/22SUZyotSiWOB7
	 qnYbSUjI0hlGy/MCebS/ScIZ0hsGJeWicGXWLRr1T3jGUnmhIP0JtE7acQNz554739qzC
	 UioMQjbLYWL7CaY2KSu9oXClkQ6ZbEka2YY2K+VWjg0su4domMhK0tfMzCcKaQh8QjtfR
	 XQDot8zCo5vB+gsmlrVGxx656iGMo2fg4mYvJ8OZ7o7P9a2hOcf42+V5ChZs4UGfdQg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797008092;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Thop1x/X4Vty2sz8QVKyHBDSy2BrpBiBxvQcpsrU+5E=;
	b=fwxH2I6kDGYqmoIQSKO5X8yvKAXjyP3mMXCTtHsLk463vdrONoxg9qKxs+cgTbc3nkvU
	 gYKwa/PqYSzfYMr427gYxa/WlXK9G6QLuJtyBWRcjd4Uo/Rky5sZ8QUpmWQOmaBc96e7k
	 9Zb22/HB44Eg4Kh2WwxLLNipgVSJWWkDOZgUrJfBmftX14a7JV+9hqWM+IZB9iWE1TnAh
	 tu1IgBLLiO3RHnbmcKjgPsS3WORTEebhoUgyJGUYnm6tLE3YzhcoK4NBQvX90HxmT1GlQ
	 0DP7pxFsyeUoJDlsUeJEJVOiThQFkxX47ZqVW0qz2lp80XQ/aIeeMyZUoSSuUYgTs4w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UILYyyM5;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="2I9X/3Tc";
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2BCD4606A327
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:54:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2BCD4606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=UILYyyM5;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2I9X/3Tc
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 66E17EC02E7
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 11:54:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Fri, 11 Dec 2026 11:54:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797008091; x=1797094491; bh=Thop1x/X4V
	ty2sz8QVKyHBDSy2BrpBiBxvQcpsrU+5E=; b=UILYyyM5nQxmr1kNY8zvWKQXO5
	CX9CwBQ9lKIRffZ8OcIkTx/lIHMtIFBH5nO5kEvh4nQrhA4Qnn1b2eSlPsnozFXj
	KF9YoPCVQRVyp3OtjBsu2nbQjtLGHhEIHlCejuva7fsfLpJPbeWYC/8Onz1fC6IR
	xGgkHY6d5nHPrkx9ZcbcRb3VvQg5Y6KjOp+T4oJiMFdqP5Q/nejyaiefv20lSvh4
	+na5rffXr7B0er1abnR7zXhdL0gKYBexT3nQwFPqpMjjZ7FhFQXkkYExspY8on7V
	OkNXxVUSNZpq3rc8oBeXrWeMgZ57kWyjb0wi9wgokWFjW+jpmSYVIxTdCG6w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797008091; x=1797094491; bh=Thop1x/X4Vty2sz8QVKyHBDSy2BrpBiBxvQ
	cpsrU+5E=; b=2I9X/3TcBcxXLeVTx7DpYZ9OsgBsVBNLWZZtmmNcNoIjQ3zjxNz
	QfCWgj9Ec1IAvkj18up897YQ5lh4ENDlAhvfK8d2DCBK8n40oUdeOTwXmxsHkvZX
	+fKhN12nWLYwj76adoAQ078mN+DftxdcdRek18Ry+3vWfi/VS5C1Wq6rJIbCU5ud
	xMsw1XuvRVXe+UF/dQb77J7QSDXD9DJeC0d9EBAKHYCQi8Q1PfVkj90/i0WqbUf8
	1VHHaJVBXCMBske07I5wTsGYP1rLiwbqdr1nC5Zkxn0kkiwfxspOPZaDAWxYTb8E
	0I9Fb3V5ViDnmeVcRhJifn112MVUBEVkMJA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797008091; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:pUyDdXxq2WuUAqLIK7wWd9LF6vQeHK3mchLTNuOHHkbVA8R
	6gt9KkztOQptn2jP3MBZZTQKJOVk/VxFMPkxXh+a1mVkJ4RbJfxDRKu9U1jlTFoS
	PR9Ay2dtvMmxUsP7jpA4yC1cNZTvTBO4yCmnu1nGcQToHjz6kQYg9vidkuFmtL4J
	sJpcXsaPc6pFlAQEVrw69z0gtau9O6f532501ACd6ElfK2/w2ClVLYPeZLSX3TuC
	G3t61SmqgA79tjC09ZOo8aZNhn2e51cjCvg94uRD3m/8stDo7/Wa2jwMQiESfr0H
	OJVpSp62MDJdAff2vNEsTbCfrnV5NGY6QlXsWGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:7YeuioUzkeVtNEYocNsr+g0c1tWyuxdl1b3MiAf7AH4=:dRt2DwY47NOA+2Jkt4CNBTZcNLidPsVwDl7yog2aA4U=;
X-ME-Sender: <xms:2yoca68OwIOcijOX1hKLJPOoMrFQ1yxwJ2nEKAzwcZv_9HAZMuSQxQ>
    <xme:2yoca89-GfDepXEQ_jwoqxKtdSoCCrsLnIRuhp9VCNfJPXhOFBGiymWZM8uyGi3y1
    pKXbgitwROpSDM9PbBuuZrH88mDcUmy0JvBFPhlyaRymZjM6KE_JLw>
X-ME-Received: <xmr:2yocayTU4HYGvUlnrnFrreXkLzVSWPucsXZ0JU9TWpR1kOSP5llrm5_n2XCxVJMIR0kk-rAFUpmRT6NYcQFasfOArYnzUSwxcCDC>
X-ME-Proxy-Cause: dmFkZTFaSgrlauvnBUiwynCruM1zWZ0HYcNgRtGHUnfUD2+aAMcXvqOw9YGhs4/VWQ+kwL
    sB+0Tzh37/oM+s6fzcRqV1gQ/lf27hwNjaSDdqmjAQGuh4yg9RwpjRFuRMcjPs4AhV9ryG
    TWzSURC+eoaTZ/+OSBd8xCGlh/oVa/5HGGns/oyuHusvKVEcWK6Ag0cY31fvOEPN1n1zEq
    ymUmKfadJbyneg2e6ELVQvzNHPCbS2ZA9pin4urJeUOx4czZeZyXHDrmHiAfQv5Qruaprd
    DWEjjDJyUfb3QoiRmWH8/Q7dazSrAr4w0FtsmYGkd5zamvsbVF2qtOeTjSVhI0ndBuB6T3
    zVukmVtxbQ+GjK4/F8Haa0i/aHCQMSqjCMs8vHMfnMbwp+cB4D3OZkD9PsG4goLZE0l4EA
    P0cE7v3wvL7wwJcoo1cJEIOFTgIt7xn6/mXgXR2Dfb13BFRE1DAEiNIE9UMZYA+TgkmKnj
    SvxNz94MPWkNpqyPtoaPVSxm5wzweKaR322zoK3A1DPX3YgzENC0piHyxHMAooDd5sKL9a
    hun15byWn0aaA9S0RuMwODWv07WfJze+uCHEUi5MIGBQzxc/W1CvAEXhtlZFoiLYoBav6S
    5mgd6GRQB0MWSMT1/OALzf7qAFfWCok+jIOzmX21pdaL799wEHYeJt5VktFQ
X-ME-Proxy: <xmx:2yoca4cZMvT8r8h2U7bngGMxizHLMo0eXttkBi_GKFB1Ga_HH3xHUw>
    <xmx:2yoca-D8bN5-q8o0zSQfP59y1zusoLpdODdZMWMLGI-9AWknGr46gQ>
    <xmx:2yocaylLZlAD-3Bq7l94qib2vqFQex4pPkLhXNULDbIjbV0M3-VaPg>
    <xmx:2yocaxcyu24dqV_mLXgQbzuCzsMOFFiiVUiQp1z4yubvX6Bnmzh9cQ>
    <xmx:2yoca-nU3skOlwSHUt1EdUxINgTJKF0ax7ttt1oFXdp_YOlTL7iri5-W>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 11:54:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Elia Pinto
 <gitter.spiros@gmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v4 3/3] grep: keep tree name length as size_t
In-Reply-To: <163aca9f0c914b9539bd43f2fef298744a4a82d9.1796918733.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Thu, 10 Dec 2026
	16:05:33 +0000")
References: <pull.2514.git.git.1796150994354.gitgitgadget@gmail.com>
	<pull.2514.v4.git.git.1796918733.gitgitgadget@gmail.com>
	<163aca9f0c914b9539bd43f2fef298744a4a82d9.1796918733.git.gitgitgadget@gmail.com>
Date: Sat, 12 Dec 2026 01:54:49 +0900
Message-ID: <xmqqbj6rahba.fsf@gitster.g>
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
Content-Type: text/plain

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> grep_tree(), collect_blob_oids_for_tree() and grep_oid() still took
> the base path length (tn_len / tree_name_len) as int, truncating
> base->len when a directory name is 2^31 bytes or more. Take them as
> size_t, matching strbuf's length type, so recursion into such trees
> uses the correct prefix length.

In builtin/grep.c, tn_len and tree_name_len hold the length of the
tree-ish or submodule prefix before the tree-relative path (for example
"HEAD:" or the superproject prefix set by grep_submodule()), rather than
the base path length accumulated while recursing into subdirectories
(which is old_baselen, widened in patch 1/3).

During normal subdirectory recursion inside grep_tree() and
collect_blob_oids_for_tree(), tn_len stays constant; the truncation
happens in grep_submodule() when a submodule lives inside a directory of
2^31 bytes or more and grep_submodule() passes base.len as tn_len to
grep_tree().

Also, the proposed log message forgets to name grep_source_name() and
collect_blob_oids_for_treeish(), which are widened here too.

> @@ -439,7 +439,7 @@ static void run_pager(struct grep_opt *opt, const char *prefix)
>  static int grep_cache(struct grep_opt *opt,
>  		      const struct pathspec *pathspec, int cached);
>  static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
> -		     struct tree_desc *tree, struct strbuf *base, int tn_len,
> +		     struct tree_desc *tree, struct strbuf *base, size_t tn_len,
>  		     int check_attr);

All callers of grep_tree(), collect_blob_oids_for_tree(), grep_oid(),
and grep_source_name() pass 0 or a size_t length, and every consumer
adds the offset to a pointer or passes it to strbuf_add() or
strbuf_insert().  This part is clean.

As a separate note (not introduced by this patch), inside grep_tree()
there is still

    int name_base_len = 0;
    if (repo->submodule_prefix) {
            strbuf_addstr(&name, repo->submodule_prefix);
            name_base_len = name.len;
    }

Because grep_submodule() initializes '.submodule_prefix' from the
submodule's path in the superproject tree, a submodule nested under a
2^31-byte directory would still truncate name_base_len and hit
BUG("strbuf_setlen() beyond buffer") at strbuf_setlen(&name,
name_base_len).

It can be widened as a follow-up if needed, or fixed as part of this
effort.

Thanks.
