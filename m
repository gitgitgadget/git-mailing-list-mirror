Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796122704;
	b=oExDA0WEvd0PcaCm5rpcB3E1x1ExMW1RbrLvAdOIv9uWXEiLmwxQMiV7Jeug1ius0kfH
	 +7oLjWqouZ2Ty19Bsce/gbLGeV0qCU/5VLcgV5+7JlKVA8XbalQG/8xrKoyp1zeAvHDHG
	 vIphr5B4GynqF/UPsgu243qfi7lANJKyfcaD4LK7imJJHwWb6FTy0nFqeU1XyaRuGXGE2
	 9LthCwPwQ/GO2tXJUhkOSXWKA0tevjNtcmQIbgFiwyjdoIDXqTFDevcURhs3jZy0SmrK/
	 GCd3q3mEe8RZILJkp4km/KRYy8uVVH/9nnl1y7Nt2uppoPhzcSwkMk36fHRUxsqGhvQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796122704;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=kJAxw9U1eVAAxonhCh3dO1yK20sHkYH6gniFZNCcm9A=;
	b=Ff4GNpVn9FjiNlgvlf60la9FLKwG9IA9zhzRvPMtUScgPahKdwOIr0nrAipaJBVQM85Z
	 c8rSlI9sqBK4xfMrHg4oYUkvokHuBL+3YnmBdYZQyZv9nskBFmZQFjbhhOb0wPpvI22uU
	 KbjLEScbScELSaEZ21VeC5b63fXgJIfMbJD/VMj0F9OfvMrEcet+bSGrdTfFyf26aNDDu
	 JrjnyXnXd1QMWCc4ja1MzCPvcSftkwMsc/cjGvl+F8akwPofASG0MmzsNb/HMuYaWxfdZ
	 vCL2ejkm1pL2WHKd+36kID6QM7q3sE0W4ik276Zc00MiJSXvFkrzgKdYUZFvbXhL86w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=pXQjnRLN;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iZFf+npO;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8DC2A606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 10:58:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8DC2A606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=pXQjnRLN;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=iZFf+npO
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id BB6F51D00012
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 05:58:22 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Tue, 01 Dec 2026 05:58:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796122702; x=1796209102; bh=kJAxw9U1eV
	AAxonhCh3dO1yK20sHkYH6gniFZNCcm9A=; b=pXQjnRLNAw8w8AsMOxamRGco8w
	3AsnxII65gdejC4OhfsAI8rgfaYkHTo+GDzsXopWkTvuNoHWWB1F7FqvMzrjiHsL
	zY1iY1rrE1HL9Prl1Z3i1mA+lt36TC4AjhdgRALwnDcHTyJ5/DVg8Y6DhIt1GfiO
	IWkt7HCylOX9JmQPdFIkg1mUMJof3yJyMlbKOCheaYzaZZoGRArFJYbt3Cg2dt6K
	M3Kv2xi8phz1YeJ6K0ULQHsjPKDrrvRCIXhNbpuRY6cblFGdFeZcMmUAwLcrqhk+
	SV3IjeX0iNyz7Tvw40KxKgoVpeb7wmCAs5zlL6vDZ5IUGUSs75zuW7O2tB6A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796122702; x=1796209102; bh=kJAxw9U1eVAAxonhCh3dO1yK20sHkYH6gni
	FZNCcm9A=; b=iZFf+npO4fg7do+LomxOGflQa7W165n45jhiz62bfuetpPhZRaE
	yIm/IiT7G51VXtbZYmOCFvUOedfnnvfAOI7/S/ANOxZ6AuNMzaep70Ycb2sZ4Wap
	zWeJepzyt3QPmpojkWtprRFldtoyxjl2PJjb7eueaGJS4seeLnM7qgKXOEqvQNZz
	cj6iuXAQZ3AGdkCiX8ZJXjdrnxfusEEYJNGZV+sSwvOxJ4TXXUCmy9xZ80q8AiBj
	L1UAVrKn9/F/hOZRieW2fQjmNBAXK+b24RUG8dXyPbI9CN7aYZnmFNzSq/w5ijti
	wc32WXkcsG51XfzJQRC58dsxKeN/75CITpA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796122702; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DxV578DbBhdoMrhtaOLatUQXTxVNBcDV/Nu1ztyi6HNG3Xl
	dBWGV5TdWxZK4RDZp90DJ2PytrA5RhuFSQOpAwSTODi/4JtOvUVWOk82BNWG3tq+
	4+OLe3U4H38rR5SVf2kakm6SciK4W6XNpMExEGAB73kVWEnuYsBG489keGYzbfmY
	BJBeeU2/ZydeS2DgiHcRf2q2o3lik316q+ZqzfPhqZKS8PenoJrtT/wiEaCx0wDH
	DW25uKn8Y7Onj6he0eVCtRad+CRT9IItycySxJXYi0mHz4Z7FIL0GG+EtBk74rQu
	+FurKeT3Vru407AZi0P3kGzdq3q2V9QcrgRyb2A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:gT8p8pkMWf3/3gIUlcO0trGwOQj9vGKJegvdk/Wdn3o=:kJAxw9U1eVAAxonhCh3dO1yK20sHkYH6gniFZNCcm9A=;
X-ME-Sender: <xms:TqgOa4iW8GSZ4SC9Hu1dAgrzUW9wIngPFf-bxxT200a04Ko2cku-3Q>
    <xme:TqgOa3Dnoa8bM5vot7tcMg8XREtvmJSoLRWZxIKmqlmfQfqKe_GVjaNiPv0aQIHBB
    OmVe6HvML6pDEqUEWXV643yd8A8LpeZN1kwgUb2Q_k4cLLrsXPRYg>
X-ME-Received: <xmr:TqgOa9sgZ-2qyPRp4fqpfTVDqLX5Rd1vJfpraL25igDhxCKPm1V4DD_qsEnancNJB6WJlA>
X-ME-Proxy-Cause: dmFkZTGl4/tLT+kFgdzpZt43HrG5610tynZGllbT0pYz8V9ADXsOX7zZ3ouFJkXX12zmS1
    nFlLuyX9u62CyO+QzPvMptzQ1AuJgnoAkWtOiX88vgClHeP7C1n7WZYYfTvLMJZCdKLgU2
    nGAAUMkOBSmzS+jyoMcs3/je2X13HBBYm11Mq3n8QIa2COeQw/yq7aeC3RXZjJjvo06IqE
    bxfXRGLUkDdC0R15EhM9CGwEhdAGr/+DCS+T3aIe+/hGKjaXEQRgv0qWRSBqEcdcK1sWAQ
    6zkgiJBpRyAiLtApZ4BnuNCB1Wc65Y/7oobdY9qP82O5AohGVowtODgEIHvmgfeeKqwRd+
    WuW4ArRIO5iljrMe94MkYqHAR1dBc2LlmSTCf6Vd8YzBzJ5MnXOEf5Gq/r28r8qb/2OCSQ
    +ojtVSHxPYNusDrQNZ/doOdfCOI/yk1BOf57Xn/Te8QQ8dRYbqPEOQ/jokcAKzxprfjvV/
    NokDjTPONywbSCeGRlbHI07tzXi1fEP3/+IcWE7/+3QI5V+e2AxY7jZNjzFXRtL5ztBl80
    BV599+gOhf5wYZ9ldKUvsVoT5Ffh2m8d8uSRVtCguj0uFLRIslamLfMIR0uuSloSJAB5Rq
    GKWHy1F4apa+uOmYct62h2do02BlcIINACqekZFfbGTKmbaT5+afXhpLpSMA
X-ME-Proxy: <xmx:TqgOa0YILBhTk48d1ziLjr5CxNBW6IIYzrd6M7tIyM5UR8tnbi2tzA>
    <xmx:TqgOa4XnfBgnpnHfQC4uvT0Li0qkv33Nlzgn8QApIaizl-r2-bmmLA>
    <xmx:TqgOaw79Ywe8Tf6yO6SbKKupusdTgF8YSlBxZkYgE8bMwYZulgAheQ>
    <xmx:TqgOa7gFakODJ0HuFqXQbcs_7YMvkDaxa4YJ6ZV_oJJnCUbH_Ko4cA>
    <xmx:TqgOawS6D2tapmUvCIdpn_JtkvcGr3lMhpc5HwKb5Q9umz8EoVWr3_LM>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 05:58:21 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id a7358c53 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 10:58:20 +0000 (UTC)
Date: Tue, 1 Dec 2026 11:58:18 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Justin Tobler <jltobler@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 2/5] builtin/multi-pack-index: get rid of `the_repository`
Message-ID: <aw6oSl_-1eyDrMYB@pks.im>
References: <cover.1796075503.git.jltobler@gmail.com>
 <673945d65de346762178b675ad6d0de9606cc6ca.1796075503.git.jltobler@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <673945d65de346762178b675ad6d0de9606cc6ca.1796075503.git.jltobler@gmail.com>

On Mon, Nov 30, 2026 at 03:54:58PM -0600, Justin Tobler wrote:
> There are a couple of remaining references to `the_repository` in
> git-multi-pack-index(1). The command cannot run outside of a repository,
> so these references can be trivially replaced with the repository
> passed to the subcommands.

Right, but only in the case where `repo` is not dereferenced before we
call `parse_options()`. You do pass it to `repo_config()`, which
(somewhat misleadingly) accepts `repo == NULL`.

> diff --git a/builtin/multi-pack-index.c b/builtin/multi-pack-index.c
> index 1a27d523c7ab..8528f4f513ef 100644
> --- a/builtin/multi-pack-index.c
> +++ b/builtin/multi-pack-index.c

All of the conversions look fine to me, as there are no new callsites
that dereference the repository before `parse_options()`.

Patrick
