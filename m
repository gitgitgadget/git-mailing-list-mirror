Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971905;
	b=M/S2EEKVKbnH/4Re6k9EfWIJvTFC5qE/0J34ToCQhQvuNXqDQzZSDCs05qtzqnkxg8mG
	 7BT4GKDmselWDCbiBfckVf++//YoCGCXdjQmx/cwN93KSVtaSrROVfhQ3nEEnCDNl+Y8b
	 9YalWCt4rrmaBl38ee4FDUIlYRMcWkuDEfBKbLT3YsnHTSJXOs6Cognl1AnFCxJDefoun
	 aegPhYRclW/BBdHxJ0N13wUvmPSUhZmumvyEmYXZIpZjvZ0bifR7w7KG8nmjo/YItcV9H
	 Feai/veltZmoZB7STCSK8wWTqNJwNa5GmAiq/vRPwHcpVinsHqPx87eT6gDKFoR5I2A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971905;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=lZIU6UuSDf6FszKlFP13cZmoaKhdU0/ksqTnDQTfl7U=;
	b=chUXOmBuPwd0LYzsGP/qgwz9TSpzFJq792yKe+60+xcihLM7bjx7S0+9+JRG7oldmwWV
	 KSSI2qZdJsqmnBYMrd/TfrHQ8c1Z8PiFsMEKSCTDgthrMVHQpTHiug3nlOfloemNzru+q
	 taTO8wbFFgYHq7pCdVzOMh6r8JiOHkmA4ysIohCNi4SsqnJFB9BxEbj/DN1cja07oDx8J
	 zzGacqHG3heg/VOTC3LsgeC2Ln0+RkouDMKKG8YMDoZ5jfm6ausxETnICVDQqZcTscBQW
	 054OELXfpIMTq+l8f/FJErvg0H59XLeOTZVAAOjMPfNTt4OwwS54mHjBGeQW0ympDgQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rOsKbl4n;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ccx1mB5A;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DD25C606A339
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:38:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DD25C606A339
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rOsKbl4n;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Ccx1mB5A
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id 32CAA1D0003E
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:38:24 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-07.internal (MEProxy); Tue, 22 Dec 2026 15:38:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797971903; x=1798058303; bh=lZIU6UuSDf
	6FszKlFP13cZmoaKhdU0/ksqTnDQTfl7U=; b=rOsKbl4nF3zhDVrO3YQ4OhHIZL
	L84MYfckYq8UTMU4A0bG78fuhfmFuBL2waJQSCa6bYJBKUI1xqeG0vG4zlmKfJXM
	UQI1bBP761sUSGd0cdTDXoGJxwnqzPKVLHcqHd8RS0O4hRqxNhdXOmtwO68FtOiO
	PG0rVLY54hOPPkTwYw2F6E5BcI0qunLn45N0VCUOBsdjQ9Vg/zXx3Xhcc6Fr5zXw
	sNC8OyfNGdJZ5IHLqzQtDyM426vS4fYB3fTR4JXpS8WRmbDCG6yeKh+NsJXt7QIL
	8Ppyvy6w4re2/N3v+g3NLmqFkMj7coEzSsA9B8Hhw8Tx1NqoOWKFnmh5Pjvg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797971903; x=1798058303; bh=lZIU6UuSDf6FszKlFP13cZmoaKhdU0/ksqT
	nDQTfl7U=; b=Ccx1mB5AWGU1XPJTi2FyzMSnEGBX2D9er1iC/NSZkW/j/WyepH4
	FVusl8pe9nivAqTgkPJHRTRlSON/jegYZDIoP43d6YO3mUGEiLTH+B4eWjxs15qa
	MKtM2n00ky9pmTt1HfywqYvHA73ed2o+A38tja4Nhnm18yItAXWqX9+IZaL5Grh5
	M4t501xP67MwGtzWBTrkBU/trnnDCc+uuxw4Z2oSxvqUiw971TIc4tApaytnApYy
	f5s7cBFXrbgD//WTFMA98Qqnv7Va5Nd7ybGRKk8cnRUeESzaeVzAA6fuadM+0hfi
	L+fpdQ0eUFd6iqiqF93Gu6f4fhebXuV9Spg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797971903; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:jHjTxOpsgJiHVAb5rRByLatfPgzSsOcvLFjKZNiiigNWgND
	3zFBSRHO3hXCIY5MMfIjYFCCTgrZDFVH/X7sqJImi99MBCYAgrP6AcB35mAu0G29
	py/v1ZbJXPGF5M6N3WBu6qSxtB32p9u3Y0Ulh+YbSVg+VOpWGpBxq6QhmWbL2Ed7
	KhjGCU/aekHmqBLPJsx7x2sHLjbqYC9MQZGZxe+tOVU7JTryudhW2El6Np6WNAYf
	Hh7WYDuOrnBJQnrBFCTMBlq7Umxi6oLQ7WylG0Co8vDHIOyV1GAU2Bku85B1oGzO
	ZAgv5DtJm5cCyBNBjCHIU/lDMQBYyxkl9ZhreDg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:t5AWjdUHVCijuKN4iFFyO+6lc3gLJL8XVO9tQjxb6xg=:sqWdULq98DsSPQAu6LoJnw11ZNaVLLBuDF+GTusB/VE=;
X-ME-Sender: <xms:v98qa7QwGnjVUJplUTx1R1UbRTONR5Ksyt63Tcr-u9ZsiRp2dd68iA>
    <xme:v98qazw1BwyLRamwGLiZ3rJ0TvG2PgLMDE9nPE79bnkU9Pe83vgo8fR2_fhQoeySB
    XFns2OGnTvpAVbiTAHvj3Vl_9paEggA23pHwwLl2F7tIaReWKXbUos>
X-ME-Received: <xmr:v98qa12gHyJumw56dJguqZZNWrbHKQckrhULvJuVxqmcextOoaRf0Upz25MTNsKOA24sY8cMBaOHF5v8GdjHp61IUPBxJvGdOA>
X-ME-Proxy-Cause: dmFkZTGdXVkOvkqaKKJgEQFAFtjLpv7w8mca8gFl/L+Iu+mqegKvHc4cK2wsZI+i3KEOd+
    Sh/0im+mmne+hklC9dy5t/JVrchBXwOe2b/by7DB0uxeUtwTm2YXxkAoV00P2qN6zN9AVG
    4Rf/5CJjp/1tsVkrc+gt9UpOwNinf6r+0xrF3Q2gWlvctGhN6OGybuzByX6ESvv4I9pp1Y
    NZxFzOqMIsi13ewaDJCqKZIyTzc3i4GZXu4c+M2LUBoM7o6qf9y492Ag4gQoBhVktvWe7Y
    /UmxEeM1fNk8JnS4HpXPLUG1eolrdbdcFNHMSIiybMp4KXzOR6ahiMTHZ0hj1PiqP5Yngb
    BxLIIINaYcAtNz+EZoIQxXJmfkriaxG4CjwJAOSZBxrBR8YUp7bXiQRFNII43x3Ot0Kd5G
    WCGgOK1Tdf/fqTxPK4EThHCl1BpMpcxBg6xr+xPOAzL+hxGA7NR8OqV2ZDIl50C+AvxsRa
    m4Z2koKGdzKtzjco2sgOHTPnOIaISnmh6WxjnZOdDH2khLCic5a1fgvmBCX1NFYg9Vte8G
    uLS57E4zFB4LP873qaYGUMJrm9g3Uc4xL/QtTtcImKi59CoR0ugfHkMZEIe5TI4SFKnN0N
    NB6gG1LDsuvJWlqDA/sPQUOngxHcFVhLAKHmXQ4FoZdkWQawU+UOAH9h2hOA
X-ME-Proxy: <xmx:v98qa57jZkYEI75uLSJ5WDMDOtpeBVBxdoFnMFXT5pPzGPfakembfQ>
    <xmx:v98qawUUOPG4cjrU8UavFfONWRZdA3NMGWHVu_DXlEumGez7PaORCQ>
    <xmx:v98qawBSDzDzlfWTkZk5P7FN6MIiYcTxAV4PJHKuPnDEjC6S05SivQ>
    <xmx:v98qa379HFrbJCN5sQJ_qSP3qlK4MHA51q8Cs87moi5FnDB-9eqv-g>
    <xmx:v98qa54TyeGbZpRJZF16NeeYrJmF3kXrxor65Fx6eVMk5ZlnKaWtKw2R>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 15:38:23 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Theodore Tso" <tytso@mit.edu>
Cc: Patrick Steinhardt <ps@pks.im>,  git@vger.kernel.org
Subject: Re: [PATCH] Introduce guardrails for agents
In-Reply-To: <ayoLAxUmXeaYsXz2@mit.edu> (Theodore Tso's message of "Tue, 22
	Dec 2026 00:39:26 -0500")
References: <20261217-pks-agents-file-v1-1-23270b5811c9@pks.im>
	<ayVr0njYSN8fzM9-@mit.edu> <aykKiEGJg9B3LQ7y@pks.im>
	<ayoLAxUmXeaYsXz2@mit.edu>
Date: Wed, 23 Dec 2026 05:38:22 +0900
Message-ID: <xmqqmrpxt5j5.fsf@gitster.g>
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

"Theodore Tso" <tytso@mit.edu> writes:

> On Mon, Dec 21, 2026 at 12:16:24PM -0500, Patrick Steinhardt wrote:
>> These read sensible to me. But I'm hesitant to pick up guidance like
>> this before the Git community has come to an agreement on where we want
>> to land with the use of agents. It feels like adding something similar
>> to the above would encourage developers to use them, which is not in
>> line with our current guidance.
>
> It's not in line with your patch, to be sure.  I would encourage the
> git developer commnunity to consider that if we believe that AI is a
> tool, then it should be possible to ask reviewers to use the tool
> responsibly.

It is just not in line with with Patrick's patch, but with our current
policy described in Documentation/SubmittingPatches:[[ai]].

The contributors are expected to certify that they know the origin of
their contributions to the project and that they have the right to
submit it under the project's license.  It's not yet clear that this can
be legally satisfied when submitting significant amount of content that
has been generated by AI tools.
