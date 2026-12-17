Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797480310;
	b=5fpY9GCBDuI6jGRGmhRDNo+9L8mBOagsQlFdlieI0+AN2213v4iBfVgrzZncu7v5l677
	 c9uCE6HBx3xMrSFJHOi4XeS14Al6dNGPZiUkR4QzvVnbUevVu3R5jpHxsIWCSQICevfEs
	 cNlowK0YemiBIsHIdO6tlhNyOwN7uaPFMqtKI3GZUlmYsK4h4s7XeSDeC6LkBog5rmFLb
	 PWkJeedJxRRbSZxv8KoOUdNc3Ca1AuEYKyjndwcGU5/KWoBbPZTmCLQKWI8nEwYXVrH8R
	 7UdZEeMRTFN2/jtwaUgP++XgVYE6YpvluuTqHZ9BGpKHKOrFufLqhzZleejZwD9IClw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797480310;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=vWyC03sYOIWS+R48Z3aSom0GK0/hYU9mk2H5P/FunoI=;
	b=xCbV48pGcX3SOh27auTOpzU6z0Q+i5dD5ClDL6XukgofFPm3sF29y+XObVXIdn4gmTuU
	 0ttMvuq6Xr+NfOpLHeM0QSInWZ03FQCSPdYIudHdqzXMDrbymlSqTanxliO7cgBD9ig+M
	 PPIjqSmKHaO9WxV3vkpRyK+vt38GCOLu25NGOrfYwLnx75CbHi5mHlS7/p/MDclttfMj5
	 si6BlkDObJT6Sufm1KQKEIh+a6Rm6TrDSVG0T4lOqyaREby6aigD4SzddMq5iijHe9Uks
	 vM2WrhtwXflDzd8Omb3D3e27BtKcomj+0GqgrsAH71gLrpHd8Vsay5qqfHze2FUr5tQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=M6vQ1ofY;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lUCCrz3r;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1030B606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 04:05:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1030B606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=M6vQ1ofY;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=lUCCrz3r
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 3601A1D000DA
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 23:05:09 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 23:05:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797480308; x=1797566708; bh=vWyC03sYOI
	WS+R48Z3aSom0GK0/hYU9mk2H5P/FunoI=; b=M6vQ1ofY3g5TIeVhyqLJKeVJcC
	Oo91xTG3Ip9NPDmJiLCbtGtT1FjQhn5Dyia/bSvdPQzn1hb5JpHxlUvAdb7GQvEF
	7TqGDu9RFtCdSLmdneNUUcKXshZZTWxBX2Y1Mwp/JB3f/dgns2VzpqTi0ddzLJ02
	brx6vaKW8SQc3YAwSanMtT+OerWfm83N2QHsPNBhuftXDwLf58/o31t6y4RIOllL
	AVK90+V1fllXeHaadRTZlWg959DG0m3BIZOeL4dqquyyjxHVVMXmBR+/sYi4lJAn
	0f85d9b6IURPIubUhSgDeFiG+31CPKo1o0ZiEp2tUGxMv3FBbiTWnThWHlRA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797480308; x=1797566708; bh=vWyC03sYOIWS+R48Z3aSom0GK0/hYU9mk2H
	5P/FunoI=; b=lUCCrz3r73AoFHPRwUXChLsvDIEo3SSy3pCLgrGT8DB5isvW6A9
	YDZlFvyxWbCZcbz9XuC5AZzOM3NX0BB20K3mmI6P/OIXGubekNw/TMPWLdDtC16J
	pTIQjplNR7BxqgqYMvJCXhtWoDteIPqsMwCAdtCDaL3SZSXjKYKOUrlEa96NYF55
	Hc1p3TWL1iD3NvJ78NYWJiShh3ejWR3SP/4nAq3bnQxAMdBbU0+DTgsyB+Hxpbks
	gN2+RbNnQZN3BA4N3i6OFizLWmnVAy3j6HqHAQQ1Q6KdNWmLMNW1HnmD8RrCVPpn
	tRFNlu1rQyvqtYVA3qybW0DNE6RlPnIggQg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797480308; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:fxbkBCOZg0qOtnwyEXwP7mct+Ai8lc7ukMH8o5DYgbhMEr/
	r6SqDCF7uPHqwhlQzc4frrcr9PHW4qQtaZhr4wdSXAuWcDSqBukXI1ufRnDHgHv4
	fQpR58SHjyAWqd0BGGORvxJVV+Xcs6b1OA9c9oiMo/bt010kxOw4ujCZwIA/5eX/
	z2SdmjMGSyArZFAycrhsSEXYfV7WIgPbX56XmsqT9wHSznTDqkSh4ZC1PVWoYBAy
	aC2Gamqnu2MPX+G7FvetbaiYSQvEXTbPdIFBcur+D8ZrJ4B1ENxBmx2v8xP5n89d
	Ee4n97f3JKOQz5Sv3T22s2WwNYVCQx5Cp+u7VEQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:0OV7M5YKlpLn3NUvhTAJJa6vTMICLEDDCphq0CPN7qQ=:cS44x1cV34N/gEzI9yf7dI5YpKnHlLPlMBOLg2bmBjY=;
X-ME-Sender: <xms:dF8jawOahMkPZ-QIRECcpIMqjd5ZAscOjK6sU-gNa02wxfd0PFru2w>
    <xme:dF8ja5NJZoPs85x_RptXghiGrJT8Bm6HkWkdCM7Gq8Or_nYq5QvL8CkkwM-c02xqX
    _MegN-t3ENBnR-MXN46LJbC-ByeO9ACn9X9zpbjbzK6u-HrY0Ca4A>
X-ME-Received: <xmr:dF8ja5hBbxEWPigkhSAM6b_p_sJSz904EIXUCpJNy-J67AfW-3KuKqNi2v4Hm03E_xLPxAe1mmLq3ZtWbhNQIxU45HJYm7dKVQ>
X-ME-Proxy-Cause: dmFkZTEJMTKqRqAy2+Ha86Ldrs/tNKuXxaihEPvc7LG73AONNoeFH3GdCfcQ7jAyQW+CkF
    rc3fU4KmfbWbHIRHbrWUzf5BT4AhH7pkBa87y+6Vx4aZalHvrKCa5ZSX9HVNjrHf11C770
    LBePwm0qzn5lduY6qNdBtiPK8eT9+3zPSrmZ+Qu4+yS3SgjJSx9HuT52pImmK+y2pSPi+j
    N7PL7LUEsa6ueY89EKeCBLB6ASyh4Mdn7wPm/Kub0NqvdIHx8chwmJ967QWFpPadhlqPaU
    N3rRDz8DRDbxqjqUIndaxWIVxBwyL1ismX0aWj0pMowXVf2MctD5GwCSc4wfWgvBEfK+c1
    Eb4JAbMzxneYMx+mbzslp6v4oSStv/4QIn5/g5BHo8hcsVSBOp/mcCGsIKPlRV1uuY/fk0
    SqGwqFV+aWaaKUtILunadtnBUziNodGRl1fi4d376i0QcoZ5KhuyKAqSBFya05eUwIzTR+
    j2RSfWiGH3WAAa6Jh8BZqLega0QONg3d22dlcCwDlVB9GgYNwTBYqaNzS4HAKfxCVdNpDZ
    JVLWYgsNvj5ChQZIoKgriPwNYDYVy+IwU+Hg23Ck5vvaawNK1RxKA7RgzqDncTZdsRx263
    YHR01yQ32tX70pEexgPcEQmnfK+Db829nE4vF0DKS3FJnqBjrfp6qo2N9V2A
X-ME-Proxy: <xmx:dF8ja-vrHDir_L-w6jMDrhu_c_XYVi1kYusvs6sNlEi71PaELzbs3Q>
    <xmx:dF8ja3Rpnm5MoUC359qNIA4mztWS-wgklawEiNK5fKcVEtSmfhVAVA>
    <xmx:dF8jay1-bo2cdYW3226a2MRzLBd58Yh1gfUS_kuHlh146XTGqSx8aw>
    <xmx:dF8ja8uCvkhtR3rb6a0-px9_oNTbCtynWYe0KqEIm16yoLEYDzcm1g>
    <xmx:dF8ja-0YGcaFWEPIf0ZeDcj9-p0fQ1tXMB3rsHLVsS96bZgzy_MnlIGd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 23:05:08 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Kristofer Karlsson <krka@spotify.com>,  Harald
 Nordgren <haraldnordgren@gmail.com>,  Elia Pinto
 <gitter.spiros@gmail.com>,  Alessio Attilio
 <attilio.alessio@protonmail.com>
Subject: Re: [PATCH 1/3] grep: keep name_base_len as size_t
In-Reply-To: <ceb84834f55a11532a52fd4387ccda5f06a05894.1797244413.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Mon, 14 Dec 2026
	10:33:30 +0000")
References: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
	<ceb84834f55a11532a52fd4387ccda5f06a05894.1797244413.git.gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 13:05:06 +0900
Message-ID: <xmqqbj6kv9fx.fsf@gitster.g>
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
> In grep_tree() and grep_cache(), name_base_len holds the length of
> repo->submodule_prefix (a strbuf length) and is later passed to
> strbuf_setlen(&name, name_base_len).

One small detail in the phrasing here.  The '.submodule_prefix' member
of struct repository is a plain NUL-terminated string (char *), rather
than a struct strbuf.  In grep_cache(), name_base_len is computed with
strlen(repo->submodule_prefix) before strbuf_addstr() copies it into
name, while in grep_tree(), strbuf_addstr() runs first and
name_base_len records name.len.

> diff --git a/builtin/grep.c b/builtin/grep.c
> index 765438f444..b89e124c02 100644
> --- a/builtin/grep.c
> +++ b/builtin/grep.c
> @@ -537,7 +537,7 @@ static int grep_cache(struct grep_opt *opt,
>  	int hit = 0;
>  	int nr;
>  	struct strbuf name = STRBUF_INIT;
> -	int name_base_len = 0;
> +	size_t name_base_len = 0;
>  	if (repo->submodule_prefix) {
>  		name_base_len = strlen(repo->submodule_prefix);
>  		strbuf_addstr(&name, repo->submodule_prefix);
> @@ -620,7 +620,7 @@ static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
>  	struct name_entry entry;
>  	size_t old_baselen = base->len;
>  	struct strbuf name = STRBUF_INIT;
> -	int name_base_len = 0;
> +	size_t name_base_len = 0;
>  	if (repo->submodule_prefix) {
>  		strbuf_addstr(&name, repo->submodule_prefix);
>  		name_base_len = name.len;

Among the callers appearing in rest of builtin/grep.c and siblings,
grep_object() still keeps the CLI tree-ish argument length in an int
len, and match_pathspec() takes an int namelen.  Neither is related to
tree-entry nor to submodule-prefix handling.
