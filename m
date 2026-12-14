Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797239257;
	b=tNgtmGOOywf0iSdwJRDX6MewjnKc3mAWN4PKY8vnNzjmzReRtdqESdnZCORLJrDQFFhy
	 1WxW5AzvwLti5u1i6k2qMZIIzcCBccO4AU3eaIaZgPoyNOH/O7NfPFCX6g8Lfx00XpOej
	 huM62/j1hP5fyfxyt5GJNuhW2Y+eO4/1VyJUCGim4cmuiP99PGD5I2wjLQwvoqGM7ruff
	 bici2FDFTRKTWphw+yEUZPwN9peMPa9S7y5MD71M7xJUyDMSEQu5sNwQnlv5qZEV8Mo5e
	 gJqBrsbyADLkglYVAPjeS6pQqcuQaUuasSAXEam5Kc4ve8Rv074Ony1uyx31NubRanQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797239257;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=DEH9insenX0lCPVd7iZtl1ShcEMyKwzqrCygzz3Wjmg=;
	b=wLItQSSb6ZULKURmpUy6XelISPptQXr5yKP12JoKpbCEayKe4v3VywnCbtdgvxAsKV9W
	 DhMUtQqMLUVbik4VZUzsBRqw/jPpy2Zw6AMuUclff2ADIoYt/ddHWRc8URg7r+9vP1m4D
	 eAJEYRTEDtUTOdhvv6Ae322h+Trw00SL1PWiJY7Fy26JVDiTo8vdppOinwQA8kbmyXOxo
	 V9NfnpMX/JGCSxU54Dkp+DnllsTZql7rIWvFr4RpHQzbb3dS6sz9kcUiAC2L2mA2PoHTU
	 VZk4PScPFufmbDPfjPKjZKoKDG1bD+RQGsFyPjddH2aMzL4tTSi/C7ZUfWgMhJ3jP1g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aKrfVHHl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BHEMt2lZ;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B43C6606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:07:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B43C6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=aKrfVHHl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BHEMt2lZ
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id E2F5AEC021D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 04:07:35 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-10.internal (MEProxy); Mon, 14 Dec 2026 04:07:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797239255; x=1797325655; bh=DEH9insenX
	0lCPVd7iZtl1ShcEMyKwzqrCygzz3Wjmg=; b=aKrfVHHltimIc1EYGkDu3XKuem
	4/OvbckAOsheSM6iN02SCPlv+klKQ5J8y/f1V6u1kzUmw3PiA3VwSCT0WMfSQSrz
	KpbAD/XAkjqXPl57RAoPuD9BtMbGwXfh1Htcgz9ApZV35tOGE9yGn9/N4zFOr8XT
	80p5sBBVB6dwB1iFe1mKI/zYB6K7UqCBdxFAgbxM2SHKFiOcZZGAsZ7Y5r3ugrYg
	z+5U/3IPo2TTdQ4Z9PB3iGDddNFsaMCYDSC+IM4qqrPOLLE3A/v64MotzeHc8xJF
	zFZp7puR6eCjN5lsfNB8+7gGg8SUJJ1m4MM2dkZ+dvCkSwgDlV7dqVT5rgYw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797239255; x=1797325655; bh=DEH9insenX0lCPVd7iZtl1ShcEMyKwzqrCy
	gzz3Wjmg=; b=BHEMt2lZbdA6C1/o3r58VPelGg2qnWJi7MOLLwh1999XmSnPK8d
	cgMW1T2LODmjiQvduBZcOAz6rmE5vOe2utAm4sBZpguTjtZIt+9Q/Myk+v6MvFSu
	3s1Uaugk6M58hWkqWCs2rlqQC4GVMWXP1jsBFDhbA8wsnMfdIuZRmbmL1CHKW7ep
	Hs1nLDAHJ1eWYdXkh943kJr80l+Sm7Y3A1gBQSGt3aHLIQqEU1v5JVf6nduRGSmm
	erHwMT9ohHNBWD+aWPW9/unfxCh6lm+/RG633/Rs+Dc5egvL4qHy5/JXN6kGZ4tU
	O1G7SapbtRarjwtdsQcqeFIgwZXJ6Sa0KeQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797239255; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FMVlJMES8hTqOTsZcKgI/vIw+O+2Uzx6byO709J7d7asB6C
	xyKTB2qC960m/eB3AtjEZRgvxQDkga06qROdQfNtM9eq0NdBc4MJBuhgklMxiLds
	XVIvgHWlcjp/0HV3ZpHiSZ8Lmc/FrERbAwKWc/go3cLBLYQZS4dN1hbtRhSoWvns
	C9smMBprdw3d0gyGi2iKOXgUnUL1Ml6lGOBxysAFQhBYYsRNqkZz/AQCDSU3oLey
	LGkQHVLmybAW4Fvnoe5pIIHq7OZnc4Wau5gCD1UJkeH2782NbI0XlzIT+ogO/IOO
	JZQOqH7OLeQjn7M2/vgivE+5zpfNnGdEwOCUYMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9SIgld+DGQrM2rVOZRKKaA7Kg3OwImFglNRRPu9z73Y=:5UrdsKFPewmdjwNQlFk8qJVY4C6WGLEOyrLIvIjCVqc=;
X-ME-Sender: <xms:17Efa0-mkNWhfRDqxrpUU4swKh3Uxiq-d9BqEcNnTuhYB3ulk-wYbg>
    <xme:17Efa0LBp2i-QB2tN-CwF4zi3EaWYUXiztYQcWwwlnlFxjsYDCTj1UoHxKJ3UUpq0
    6BfHAXnwL9Rd8wgiF5u9egDVgST-ky-2RkDmB1stixhJHGNlveMW9k>
X-ME-Received: <xmr:17Efa3adZOBb15rLE77aTRFdKxkcLdRhgfZtj6soYG-SAIQHqeDz1Q>
X-ME-Proxy-Cause: dmFkZTE1GQuLupyMSZB8PITZOKAOinyod4HK9uDt5PuSSlRcp8mHiQIOShct8nnvcxFYTQ
    nUPl5XF/Jv7uqBZyjqnKHrviwvbY8X6IFtjQ0Ti75n/eMCkLp7ZrSS7BeIgk//fRi02qz3
    V5F9zPI6B3J2GjIs6o+VQLu48aYW2xNEkZD5UcbERHwoIWO3wHwuvzQRS7n98tbSiZPoTA
    qYMEi9lu9Ti6RnaonCEQzO0Ji/CIB0whWuT/DPrl1Qwm3zplT8na+qPd0YUe8/a6956tE+
    El1wQpmAI/VLv+FzxSiNgo1qxJw5b4kjOuPsktfmVYb+ALz5FbCMICsERtRWv3KrkbqVo3
    U8cg66GCebJiTrddaychPjYrsNC6TCbV8OxIahBJiBvD2h/bnFkEgDMYvewZK57QwaF51e
    B5LztNhnJtOpOiYrS5koof5/eRP70zcJfUYgwRATMjYf01lqvODF5l/y8OYeqF4pH0ZMIm
    GCxIA/fWbZVlKDnawgX8gtKgVNnLXagUteoco8zDamSw2ukOFGbQWo83C58ASJnuKjiMlM
    nHlXHC6dztGhh9JXZ08YhVFJNU4uf1RSZZ8RlFrA8zKz3Os+GcL7LYHQPpf7HJJJYw5vT8
    IFHHXZ7cNFsGEzuagvD7P9J+sgDJfolvVD2WUHHhE1v0vLg1dgeRaRj7sx/Q
X-ME-Proxy: <xmx:17Efa-KS4VVY0Bma5okAOMjcFCSMo3XS0cHYwfuZ8lonWpYbahpViA>
    <xmx:17Efa9ARvAn2OpKp8zo4BA9W_L7Ta8uqv4e3vbGTu2O03Rsp6_FSKQ>
    <xmx:17Efa7r2ZfNJcgnzeepyLpY-1ajcmDBTho6kGThPPNgszvfxQ4WMLg>
    <xmx:17EfawgzYGuAjv8jnYg7VHUB3vEjrHpul1w3-870kFpfw8w6-hwJ3g>
    <xmx:17EfawLSGOOCuRUELFa5JaGcKgWV9ngOFS0bq9QCUwGzUDe8P9Nj5uUp>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 04:07:34 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id b1278830 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 09:07:32 +0000 (UTC)
Date: Mon, 14 Dec 2026 10:07:28 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v2 0/6] object-file: move logic related to the loose
 backend
Message-ID: <ax-x0AkqaGf3QXyk@pks.im>
References: <20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im>
 <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
 <xmqqmrq8iv23.fsf@gitster.g>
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
In-Reply-To: <xmqqmrq8iv23.fsf@gitster.g>

On Mon, Dec 14, 2026 at 09:07:32AM +0900, Junio C Hamano wrote:
> Patrick Steinhardt <ps@pks.im> writes:
> 
> > this small patch series moves logic that relates to the loose backend
> > from "object-file.c" into "odb/source-loose.c". On the one hand this
> > makes the backend more self-contained. On the other hand, this also lets
> > us quickly identify exactly those code units that still access internal
> > implementation details of the "loose" backend by grepping for those
> > files that include "odb/source-loose.h".
> >
> > The second reason is in fact the main driver. I've got two more patch
> > series pending that do the same for the "packed" and "files" backends.
> > With those changes in it becomes trivial to do a quick "reality" check
> > of which subsystems are fully backend agnostic and which ones still need
> > more work.
> >
> > The series is built on top of ebdc087dc99 (The 13th batch, 2026-11-01),
> > but it conflicts with bc/restrict-hex-to-lowercase.
> 
> It applied cleanly on a more recent 'master' but had conflicts when
> built on the Nov 1st codebase.  I queued it as ps/odb-loose-cleanups
> based on 566b6997dd (Git 2.98-rc0, 2026-11-30).
> 
> When merged to 'seen', this does conflict with the HEX_KIND_OID thing
> but that is relatively minor.  A much larger conflict was from movement
> of a lot of code from object-file.c to odb/source-loose.c as
> object-file.c had quite a lot of "ulong -> size_t" changes in the
> meantime.
> 
> I think I resolved them correctly.  A tip for those who try to recreate
> the merge at home is

I'll keep the base as-is for now in that case, but let me know in case
you want me to rebase this series. Thanks!

Patrick
