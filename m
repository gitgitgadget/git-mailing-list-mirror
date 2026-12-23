Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798030102;
	b=LUMmPdi2X4fAH+hFalgoTVQMpZQNPHwUnfKLsrigEn1ckyw32ciM+9zJpFX/viwGZj2C
	 X9c8IQ77Z/SaJXtcqMbXlf+lOkM8eNJ5gou25KKeckEjn/zO80NHsX0yUscboEEC3FLXN
	 NdPVJ8pf2FBar//fM9dMRwhpJWC2cKotCNbGh4n858yCoiD9UAxRJyvqbQ2n1AcKk2mAi
	 CYQQSB3VT+8J5vW5u6iRzPWGENwXPcUQTbWwtEEmaiTvWK6j0vmthPFzu5Ti7nXmuDIqK
	 ROS9vIVMR8c6MI5Fwg42tZSB5hXLHEf8Fl3a6CYYHNegYpcZjJF2c9miAoFUUsRobAQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798030102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Sni4lWTzXBx3B6ncAMVP0t8MhoUEFdmBMhRVhWfxmQw=;
	b=ZcvPMKb8qSOMetiwfIRmoW3BgW10FvDHyd6Elt0OjP8foozAOAaFCgIS7hW27fRi5KNH
	 Vx/rGfdf74V/IZzIWNG5cM0IM1fPuPBrkJX924e2Psp3ypHl8lwmK/Wdr6uA/X9nTtg8S
	 XYXpTtBxPC5bur936xfMESv10oGepn6fVwxgci2sGum5A0AysdGrpVzKlmAOnkju6Hl4z
	 pzNYnl01DMHGYaAFpYTr4uAXtVSJkUHzydeIu3cH6yrnG1HhRC9t0hBWVV2dyozQauVXS
	 CTXnzVFJmP7fuV5eTnwLL6kOuSvdXf2amLszYFe9fiqUnFt8YyOmsXB9e3AZSrNY3Yg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PKpnqEb6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cixGgUmh;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3FC7C606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 12:48:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3FC7C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PKpnqEb6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cixGgUmh
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 7BA57140027C
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 07:48:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Wed, 23 Dec 2026 07:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798030101; x=1798116501; bh=Sni4lWTzXB
	x3B6ncAMVP0t8MhoUEFdmBMhRVhWfxmQw=; b=PKpnqEb6i0uQ1CVekWPq264QjO
	Vth8tnbG7R8/6OsevIjQ06qQJVs81Oty1yJjLfa3dvAcFAcgwixPIU+js+KicwWp
	yt53u/qpyIlLUq4hCugGRAh0pEjSIYOkZn7qJmATBLkwU/wb0FXryx85y2gQFSRq
	PYK62FcufIxckAy7AlWQZikkG/Yqs9QnEvQy8VovE3+xcTPZT3MLpzNy0zv5Jxgy
	+WtR6Y49KLMxQpWSUGnq0eCQ+HV1jSHm2HpGiRu/seDrlAX26q0kLzZNGVpkhU3p
	iwsVnFaT00c/fdBT5X4+AnW6bIOgcLxh8B2e88tbLgXWEBDmVaDBIrEc9JZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798030101; x=1798116501; bh=Sni4lWTzXBx3B6ncAMVP0t8MhoUEFdmBMhR
	VhWfxmQw=; b=cixGgUmhfV9y6ed8Rjv5WwUV5zY5W3hQ/s/JVwIJknEggbYSW/D
	SIROnYooUVgzJpsKVLqLO2BaRVG7oY5zzKpGRA/M9RS7E6spoQazVQ+LHZrJ0Wvj
	Kyimwx8aTZe2CriVSIYSRuUpeEr/0WUXCb2GVYofwFd0wNr0Yng5voScLZFI30Xi
	E4Cff9S37+oIAsKoxMPvWoeAN5OAWhFOIXJocOgF2A9VUtmJB5NyQ5msIXfwr5ri
	217y/qOGlTNSIWRxgzLcCnnVRCLuqNfMUM6s8dj/r+4IJ4E4PghJ/4RDdeMpCt2G
	TTSyr4+XCTcJGkhY7riGoCP51Q7zQS90vEw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798030101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:oU0BDCjrN5xS077nXlfbWRe4Zjv+iO1Qc0m1e2zht2BOkeQ
	yc/+FDUWcLRGzjsHV9Cb7ziQb8ag7eeU8kOlq7DMGB1fCYThKj0YWx3g55S4RQz0
	+oFI0g1ZjiDA0d4mhQRNWvt91F/ZuPxJKhA63sGDFEBGZbX+CuGZz4gy7bwLbKHM
	uNza6+r0FiGP9l0NgadbU+WddPE0u0hxl2/U9jya9uYTyd90UC2Nxs2fdo5kMQ/Y
	5oPeZn8GZ5MPCeH1FOOckzQeooLhzneF+nYF4qeyRCInESTwctYm9KA4pmY+2Ubj
	DJG0uB6ZhDuozU6qGyDkrHB4yOJM+lS7FFOHnXg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:tydGXYZSMbKcERPUVNkpJex48Db0ZMZZnkwFmwdBxGg=:JRkjhEAE4r0xoZdsAk7mZuVcsb/8TnaeSNFJ5EMWlyo=;
X-ME-Sender: <xms:FcMra_lIAo2IYl8GPbt1QL3QQxXLl0anPLlhX2AdiSnQe_x2DsIJlg>
    <xme:FcMra5uuQWYRD5wgzZcXXDKcKFsPcdc_o9b4UkNxwZtdNrtZAkULrDJMzPjfNIPcN
    f_iAQebfsIAysNPeZxf8AL-E3R8N3m3IRUiZeNX6pGiuIjBfF3LqA>
X-ME-Received: <xmr:FcMra98szZA5y3MC0tnJ8U1Ei9-Wg3vbDaOXiZ-ENm7xKFsiRue6qHnmnyCFeIG1immQKAodR5g9Hg85Hw18In4IbmB5EzwbYA>
X-ME-Proxy-Cause: dmFkZTFcj6+LWtrxfgO/DaPJs48kTprzoYZ7GLSQ+Lj5iviD5BL2oMT9/ItTOtseutTCpO
    3Y5hdIqmB51gX4x84hl20fEr622/TrrzI5+LKWf+I20F16N9fCVtuQ0Hgt5WJ+A1bZKJan
    O+CVuh0igqBx4mr9yX3OfOvLSp05fY18Ch+MTLcOm/26WfWQQ3xlAWZ/zHfp2ig6/XQ08C
    3pxbNB70bPPDhoCBf/KHKNeigy3loCMDaogjn7yut+YLnzdHAhLJT0r41GePk4QbmQ1wfT
    UX97R7dDDvnCke4Q3SACFnvjFcd3FsJ4LQIYN+lOCxXkV8jGdA8n+9MGAsvfKG2viLDGMn
    qHgInBFUKqVAk4iP5VPwLkGsvEcVlmfz9OWBCY0ogu4pWBDeU0j2ifD00H579x9chHlW5Z
    NuGNDiY4d04TqiwqlL8gtmKKeLS0V7cKc0Nkz2mo71ppgkCpAxSDIDl29y2o4Tcei/c05e
    5Cul/dlZeLhpgf4Je0mHc2kT17e41J6cxvt2H58zygRrfm3NYhuw5pSr7X1BxkCNMR2FSk
    S1j/D2l3iUJiQTblkr6EztqrmdIxmQ5a1r6xbe1Xsr37WvFMqt7nF4vyRkM+t5RrLAad7b
    SpP/x6Fmg7p79AaeB5Rvp036uZpQIwM+w2Hmdn7a7sa8eolex34VsQ4+iOKA
X-ME-Proxy: <xmx:FcMrazOf4UJ_ttgUscWn2XnDLqhHpcW406DviRgJIqvEZ0hupRJNtg>
    <xmx:FcMra7FXMmGiK_cJPLHNvYAYBkOSOPFKwje8PgoxKp_mmB30GVN6uQ>
    <xmx:FcMraxS2YPawdjSaJZ2OeABfcbk21J1eRVmNk5tVzQydjA7Aie0MmQ>
    <xmx:FcMra4vGbFP4oL_OgrJaagn_2hyj1nbQm19CgdbbHdpCizO99Qj9Hw>
    <xmx:FcMra9ikldikQTwKkjl9TiAwWyweGKCbYZ4CqB087x0hVaoGac6u0mVC>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 07:48:21 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
Cc: git@vger.kernel.org,  avarab@gmail.com,  claus.schneider@eficode.com
Subject: Re: [PATCH v3] t/lib-submodule-update.sh: use test_path_is_* helpers
In-Reply-To: <20261223071716.80395-1-divyanshuchandra9027@gmail.com>
	(Divyanshu Chandra's message of "Wed, 23 Dec 2026 12:47:16 +0530")
References: <20261222063429.74690-1-divyanshuchandra9027@gmail.com>
	<20261223071716.80395-1-divyanshuchandra9027@gmail.com>
Date: Wed, 23 Dec 2026 21:48:19 +0900
Message-ID: <xmqq33roduy4.fsf@gitster.g>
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

Divyanshu Chandra <divyanshuchandra9027@gmail.com> writes:

> Raw "test -f" and "! test -e" assertions fail silently, making it
> harder to diagnose failures in submodule update tests. Replace the three
> standalone "test -f" assertions with "test_path_is_file" (which reports
> the missing file) and the two standalone "! test -e sub1" assertions
> with "test_path_is_missing sub1" (which reports the unexpected path via
> "ls -ld").
>
> Leave the two "test -f" checks inside "if" conditionals unchanged:
> test_git_directory_exists() expects "sub1/.git" may or may not exist
> and branches on either case, so an assertion helper does not fit, and
> test_submodule_content() already reports the more targeted
> "Submodule $submodule is not populated" diagnostic.
>
> Suggested-by: Junio C Hamano <gitster@pobox.com>
> Signed-off-by: Divyanshu Chandra <divyanshuchandra9027@gmail.com>
> ---
> Changes since v2:
> - Squashed v2 1/2 (test_path_is_file) and v2 2/2 (test_path_is_missing)
>   into a single patch, as suggested by Junio.
> - Removed the accidental blank line between Suggested-by and
>   Signed-off-by in v2 2/2.

Looking good.  I only suggested 40% of the change, so while Helped-by
might be fine, but I don't deserve the credit.

In any case, looking good.  Will queue and mark it as ready for 'next'.

Thanks.
