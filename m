Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796776314;
	b=F8f7KJ97X+LZyB4uZXmxbE4BZ8ZnhBtGXRt8cLzMjBDdIkWrMlV8EgAiDzqVfB2USU1j
	 z4bFnwPNIDq9j+36HzL4YMLH64VqhuVt5RnWFeRSGOZuZ1uDinzi7CsXFhrENrrWn2N/l
	 MER+BELZ3q2VoiiB1DnfOZvw+i4tg/ayT7aQWH1csmLSQjnc5yQKjhChv/qozTJJGZq/T
	 z5JlfUd8XAHjKEwyC1kzEtCfaqhTipoXVGImwWK/P5hNfZNYyaC+LyoNRE9UMpXyHClkn
	 g9selajiUHrKUH9jH7UAfWB14XkJdig9Zz9J/xqKPvofPZCkh9GwdQV6Clnf0aXzdKQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796776314;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=KxTUkSKJyccmKJfnLzoGS+lLkTcyJAJF3tQw5PcTIdg=;
	b=hvE/zXALDVfIYapgWcxlkgXsskyzVbcO/AdOj+G3I3JCccUzcUklVduIDWSKUZyfLQLB
	 WZVWqDooChxMyraez1h2VvqmsvWy0Zu1rq325e65mcjT3QfMljxjrrd/sKB7p5df5FTQ4
	 E23Q5s1oBYmvWuIc/xtAfgKIo7gfltEc/iErssFGgpEJSDVu8cTYasN8cv7o1dbISzPOx
	 gYHu0M6zGx/OZAPMa+/5oCpPfkhUEGT8R/B/R+jg765a+2j64IBiJvXyFRQCfjTSRs7yJ
	 i1xqvTq/Zl5Gwh+kKzheP2K8wATpWJH8aOY9FfUIMyrVsh9Vd4pffgswfPvdbIHK+Sg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=f1DNRIai;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="bsDg/1gv";
	arc=none smtp.remote-ip=103.168.172.153
Received: from fhigh-a2-smtp.messagingengine.com (fhigh-a2-smtp.messagingengine.com [103.168.172.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 874D4606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 00:31:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 874D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=f1DNRIai;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bsDg/1gv
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 79BFA1400050
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 19:31:52 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Tue, 08 Dec 2026 19:31:52 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796776312; x=1796862712; bh=KxTUkSKJyc
	cmKJfnLzoGS+lLkTcyJAJF3tQw5PcTIdg=; b=f1DNRIaiWj0VMe751zzhFUTzCj
	4qcbqtLmLz94t9wdM2tDYtb6XqaDCaSTc5KtJhst14h2Fzy2V6Y+k09O6r+Mfldo
	evOgIc24WvA4mk4OLRR97+zUK14JYAXONJzmn5NuI4tOQqhydDR5vrGfunQ3xjHf
	pCvP6+gEUoFNt1cxUxljuvAyVtv2dexMwFnR64+bqWwchWgaXbFWp0Z7nMNundHb
	wvGIT5NDk7NfiqNsAsjUy+uea7W3Hm8gvOGLgCj+OgPJ7hhtl5pQcY0sHYDmhqLX
	JNoen/jaqRtuLezshZTPCCQAI425HyeXZxKGULFaT5MHt2QpGzAxnx4tAYaw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796776312; x=1796862712; bh=KxTUkSKJyccmKJfnLzoGS+lLkTcyJAJF3tQ
	w5PcTIdg=; b=bsDg/1gvswc5IAjl4YyEuqj7mFHCpzg8a7xGmRDfcchj29SYU1P
	vFpdO1186AUFI7BgCsEeemG9DS2lP0HD3vOr6d7Pkyt46cYIXjo1rj3wJnlX4vHP
	nG8V/dY3zaeAtM4as3fSg2+DUxrFcqIxV7TlxWGkwXmamHs6PorOz/gwRlzixnxZ
	qd4cHV2ay/XWwv/+QQ1MO0sXTlA9dxAqzynPLNddYfx+cz0+c8gUJ/jXqT3tChu0
	tdOhuOkkELEDN/vC1VwoNFWjDZGHlVDwWR4w4kh6wyWK5K0uHSkDAgI17TJpM362
	afo3/3PwJSXGY3926ft1zHDJY+FTXRHulTA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796776312; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DW68KJ95hjQomkXs/vQ33k6vGMWRzAPWmi+YY6E4fRy6Ma6
	nzATtcBZxymygb51tzBqSJvfVxE8EP86+EIx2wupjoN3aSWCtGWfLT1vOmVZ0LXo
	kQ7PNiam1U9YPq46oCd6mMWBWmNjKyMGow9JlVxhiEZhe/HDIkCRSLefXWd8tfxW
	bRx8Fnmo5X9t1gQvZfCgoNlVDDvpOpMHBnjx9Op7uS0/wdTPqrqNQrsmlVLLuvf/
	SclYmTj5HDtyQ8D0DZtH8gNoABgSskrLpfIrcHtNwrhNuVd2FK+6i5chqdtPcNyY
	D7tFnDMfgAUvNyxwrz24OyJs5S+bMm3DE+qw7Nw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:IXBD8asyE+crRnNtUaikgKevYIYKUBcDHlr4dXBumS4=:yJ/wlkGAnTdhx9eUio7C02k+16YbKK00gJFLuHVOBJA=;
X-ME-Sender: <xms:eKEYa-BjhwtLJKudZJgs2n4b3ejcuDZxUs2DnjwU1EbNgheROSofeg>
    <xme:eKEYa_iGD0IW3GiSYlX5f3xIvWXQLAorhO7Xur-W0vh7EriibCjIG7mDjNDXktHP1
    hHKfCrv0Hd5c9MGtJTpleDSfVrw1GTkKI9T4yAMtIErKM1WHhNwtz8Y>
X-ME-Received: <xmr:eKEYa2lVaf6a80OGUnMAiL10DId5Qi-5Kmr8KzAdGQhDnJT7NxaFnTW4s5P4qqA7bap7YrUCOCQCjSIdTZXYmPkjpPS89rNsBiyt>
X-ME-Proxy-Cause: dmFkZTGjCCq7VyjcBXV7fjEeamZ0hFUIC3xeR7f8M9zcVAaAtVxIIwlmMUkTZKhQpJFp5h
    KyN5ke3QqOj5bkMM5DMx4KtFmqYSFYX52ajzDEI/qFWfs/dwJwwY/SbsT1UxWPzwQsgkJG
    Kh3A1L3Yy5upH1vL9VfvemfSaWhRRlPoiIfcaAnpaC0ioQRbwVxn7uRG9Rl/+jNB813YHB
    n4Q5SIr+FFEFIT3FMlOkE2m8tt7shrzfhmbgHm14RlDuPzkzy3rBXA3oDx2IF4w7ee5/ss
    TT9Xmi0FpFSaUyDTtpDO4cg/9gPGRgcT9b8cXBFCIvTLWCQBWhQ0uSru3kTIkWRq6lAZU1
    nDB4iHqlfTU2Jr0fM1ZKhy/1h5mQodTPpJnBRY9s2S4Ax3F0RBLNEnLYZDK5L71Sd4geRG
    47t4NmJmJHE/AUfIuk8AVsaYqHhGZ5Uwkt2BUsC8qB2r2GpiDBwOYdxwDm7RFV0eHiYIkE
    AK3s199iL8+05s9rk8tIPMo3UOJTTFJju/jRVmvx6hvaaX82ijdxXDMC+BoANMei2EY01k
    ydwgx9Xa0sUX8IKeF2iwa7ymtlkIj+ZS1kP+hT7syblPHH/PTNOty3dzDAwkHML2CHQErA
    SvmmPQCFx1DdL98w7nNeHKFzSRWiGoGHLwp6Ir5317MedJaaVlZinGVyMVkQ
X-ME-Proxy: <xmx:eKEYa7rBgZnX2encUWSim8l00Gb6vXd-7ez2K7EB8PNBvRkGF_AdGA>
    <xmx:eKEYa_HNBYHAcuj-L_jO6Nk5Ghj1558zWTQfKTsLfqlT-9WyibGVEQ>
    <xmx:eKEYa3yDQU2ukWB-oKkeEzCE2BaFgral_xY6A1Z7jYMYEEFXEg9_TQ>
    <xmx:eKEYa0p3QQfiKrZlhAr416LHiUianhD5QYewgM-4Fom33AgeQBLvdw>
    <xmx:eKEYa-H4_BCbWHFIaD1mlXzITG7JRomxZzh0jzQHmQDRByAf2XgDQjGJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 19:31:51 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Cc: Yoichi NAKAYAMA via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org
Subject: Re: [PATCH v4 3/4] submodule: store settings in worktree config
 when enabled
In-Reply-To: <CAF5D8-ukjOWPbXiT3GM-D23n-6hbG1C9e3h2EHysomST1a_Yog@mail.gmail.com>
	(Yoichi NAKAYAMA's message of "Tue, 8 Dec 2026 00:25:31 +0900")
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
	<f5d3f717488009846965f5e759bc40115e15053b.1796245612.git.gitgitgadget@gmail.com>
	<xmqqecbt7go1.fsf@gitster.g>
	<CAF5D8-ukjOWPbXiT3GM-D23n-6hbG1C9e3h2EHysomST1a_Yog@mail.gmail.com>
Date: Wed, 09 Dec 2026 09:31:50 +0900
Message-ID: <xmqqh5gnwayx.fsf@gitster.g>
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

Yoichi NAKAYAMA <yoichi.nakayama@gmail.com> writes:

> I'll add 'git submodule add' to the existing description too.
>
>   submodule.<name>.url::
>           The URL for a submodule. This variable is copied from the .gitmodules
>           file to the git config via 'git submodule init'. 'git submodule add'
>           also sets this variable in the git config. The user can change the
>           configured URL before obtaining the submodule via 'git submodule
>           update'. If neither submodule.<name>.active nor submodule.active are
>           set, the presence of this variable is used as a fallback to indicate
>           whether the submodule is of interest to git commands.
>           See linkgit:git-submodule[1] and linkgit:gitmodules[5] for details.
>           When `extensions.worktreeConfig` is enabled, 'git submodule add',
>           'git submodule init' and 'git submodule sync' store this setting in
>           the current worktree's config (`config.worktree`). See
>           linkgit:git-config[1] for details.

OK.

> I think this is acceptable. We intentionally leave existing entries in the
> shared repository config untouched. If extensions.worktreeConfig is
> enabled from the beginning, these entries are not stored in the repository
> config, so this case should not occur.

OK.
>> the copied config.worktree.  Minor style nit, 'i' could be unsigned int
>> (matching '.nr' of cs.list), though this file defines
>> DISABLE_SIGN_COMPARE_WARNINGS.
>
> I'll change it to
>   unsigned int i;
> because the type of configset_list::nr is unsigned int.

Sounds good.

Thanks.
