Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797482185;
	b=y3gd5hms7yasCGXWi3gfh6wMaW0mjHwNMu9N3SSmrLRYJLHwddLhus2jTGsjVIL0YvLP
	 sVPHEHH+JsudG7HVjf88TdlkH5yxuIQVxuxS5/7Y30qP1O3peZYe0fKA5j0KvPaPgR4jT
	 d7KRLkdDbnVWGTP4ufFuAqyrCVVtXTSlbYmATpsAfBc+EAFMLD1Ko0VD4cRVP5wkIAUPr
	 OQiziS79YIJsLo5QB0M4nd5M/pZvlsu6JbaVTW9ta4yoUEqv8jd6sMbzeik0qYD5CLw0L
	 fKqK1R5pJqpqcU0vnkMbkDolyKY4nXdSkPWbYF4+aJlJMr9JdhwVrSY0YfTRRk4xHEg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797482185;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=tUJZ8pHoIL7MkivDFn8VMR26Z+JgGOSRslAjRtI4Seo=;
	b=oWEZY9mMfZPKjy8/eJVY+doEyfZ5+6UCw+xSnEl/0mmAoWnhEOVtJeEouIcP6MleLTQE
	 SiC9n1DQdHnteUSaF30kDmQKnKK1CAKatjVl593d0mAXJkZknSnqeHM4fEixkMdkdQmif
	 dtioqzv/x0LrjuaQa5z1FPJDfYlZVO7mZfndU4dc2QPfcfa4We0tkbmzbzwvltcEHGBCv
	 kDVbC0mPy9eepaKi7+DaVilNGqUaKmHreKhvb9IcVDZkp20ltvzUP5yjEn4F0fvMrl65Z
	 1LUxNbOkXYWQelz+hWnpC1r4dfpfqYqbS89jT2yozHasrpYnhMTVJY02p3fREASnoGw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=NUsSQs0s;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bzcdtvvu;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 332A6606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 04:36:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 332A6606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=NUsSQs0s;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bzcdtvvu
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 8AC061D0009F
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 23:36:23 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Wed, 16 Dec 2026 23:36:23 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797482183; x=1797568583; bh=tUJZ8pHoIL
	7MkivDFn8VMR26Z+JgGOSRslAjRtI4Seo=; b=NUsSQs0s7gd9HYRWL7gx4j2Ksf
	YJ1IJhhc4y56f/Mxt3eUCo7O18pqkrNSauQEIE4syHWApfkQOMPWEIvggiZzP5Tj
	hldlBJsez7ysTDWvpPyRVpp5364ebqQ75tFHEymq6L8oKNA6cvBJVihNUVLKSRv7
	rppegqlPvKxsvRxmZmSdhd+yB+CJEXZqwDcZxXK6pAmL6wk8lSPUyyL05BJ+HNy/
	QMpYZe8fG8m65fAhhkUtmdisz0Id9X3r5MjilUuWCc+RcY5sn62ObhkZCmi24jgu
	NAyRjbhRIwnocK3Rs6N0NJSLo4XE501vugGRkafZQua1jZFdOC3CEnouV4Ow==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797482183; x=1797568583; bh=tUJZ8pHoIL7MkivDFn8VMR26Z+JgGOSRslA
	jRtI4Seo=; b=bzcdtvvu6zxKtlya5X+Hp8b48DOVkm9m1/SN/8/TXuqOlTw+qEQ
	4w3NvSuZM6HXYNxfXJokVT5R4npyL0dGZBz8EWHoriu5Vye4VxW9HO7Jos2JRJZo
	BYeubqJJtRNn0/MwQmRxSLoyFXw6tBBLj338/aVMEhr+V3ZXU2pU1ETUl+f79w0V
	vMUk9WXnwjLPz+RzZe88LrYUlmw+6sGNELWX0szBjvGEZ1S8annIYGl/jb6P1IZz
	t30v2EMJeW2o/Td6W2Jj8T6D96CKHJl/U4Hy4AdQrt4b8HU4vgTdQ/mgvDEe4KEs
	XWW+rrcsxDBdnxR7sT17b4v2zRXwnizmqAA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797482183; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PKl9UoW4WvxlvcWoiLLKgm8jJKcmkAHmmOQFRKSNRDWf2Ux
	ocW8gLSGR4c23n/eCi+F6jVf9837BMpT3ztNcz3QA4TYEk7rzt4MhtZUPxCP/8fY
	DX6zeP9SpTB18TKoeWP6jiGOdz9lDYp78z0W0ZCA9Vwmz/7AFBq+BtqUL6nTFKaq
	YB8VnhX2XDiXqSVUbkEdxtI9DUUY1KozZTepvVQP8+RK6oE55ULVOc/hgqZnCQNJ
	C8DwMkPPDuyrhWvKZqubxyw4TtZHV5Ca0A4ddnTnj9okAsDn5xbPPPVgz29NcLXr
	b5HABplZupCIWpX1YL2CRQzvVeX2NbeoRAzhNWw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:J3jkk77hXNJyV5BP92RtpmD6p8g0xNwTcF3nbqjay2c=:msYDS1mJPQ4yBH/hTvbrvZxBUNES4dGoqElY0F8IvHo=;
X-ME-Sender: <xms:x2Yja3nGRpRlvf2bltv_rChLYsIJyv_S69jQ7P5-2kZQZxF6Pb6_uQ>
    <xme:x2YjaxseLLkJdaEO6Dn-KTswr4L7wbo5sqeK_oNYRxlcKATY0eHOXR3--hljfhGO8
    6KmnE3X5TBtzV9vDVTNsJCp91curOOt6ATt_tqR198GeNMihqOHHKM>
X-ME-Received: <xmr:x2Yja1-my0i_gOVAoOh_nA4Ptuk6kPcMD7kLSrzEtQXFy63aVZN6hk1HcX7c0HIvwAQwCX5_NMwUn6xgWrtAVsNgJ85HGYA_Vg>
X-ME-Proxy-Cause: dmFkZTEZZuuVGWW3xOFsoCLM0H80hnRmCPGQ7+gLN0Ft0K2BRCYuG4kNSFpxKDOS2pcnZr
    cXkb0goridT/uUlvU4ZVNtJKvhhybwe6zmKlhpscFgW0fAld58fVjiB+z/Vjwuz9ALrmjZ
    GpXy68pLEFcpwcfDx7peZjoiYIaydHSSPsM68zExO/uLXvjAa2Po04MYFxYwvuBSw+PuyI
    sQbjp6X+JU82wjb25JJx8Xe1pRCxHu6Y144bq0a4sjYi8e1czlD0AL/76GQ2Otx+sqxoft
    msKlmqmYvWONYuyC6MKOxLH8bAgtPBNdNR3FDqSUVlCS634Sifvq9mvsh/nE0YA95j55CW
    Ql1ZWBjyiLRc8DIsRQ24FzpuPAmNbEjuPIi9YxX+zG4dY5FlxS1H7ElU4UBmRilGDr1EsD
    VFhetNnIXPvBKS03TQTAlHYCcG6zmQaGOlvvGsTYC8NIRAEYffjh46oB8k1mKq0XQ3Rnnc
    dJCyi/Y9OkMowI//bJJHnVYVCsslIZffSsoA04QYXk88aU0zmMMFu4Y54yHVsl0AYfzhJ2
    Jrx8benDTerD12ecELxU2/kN95C5sYJjd1p9OQFck3AQDAZHa1dc+0Ud4U337PSm1X/qjV
    mpHXW/0TPXwa+rmT9fihiStc3zeCq4XgKX4xq7tzVvCPRQ7euXon8JNveiew
X-ME-Proxy: <xmx:x2Yja7NaZD0KSm5a_XyJFeNtk-2OiuXDOXYbErzK4OPjGmC8MPlA3w>
    <xmx:x2YjazEtUVkxP1QOrQQThCaQW-_qLMGu_DBWGDN20ktxr48cIg1WdA>
    <xmx:x2Yja5SdUiFtG3Akqr3knJGINA73Q3SgAJPoSOhgY6P2-gj9JbW95w>
    <xmx:x2YjawtYaVwIDauXmqgpUDwW5pCak0fo4FBDFpntveEHKp4w5LA4ZA>
    <xmx:x2Yja_p58NSGsy9FtxGosBKiojx_lor5V066TP8mslFowIjVb6F9_FWx>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 23:36:22 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "unlinkedbyte via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  M Hickford <mirth.hickford@gmail.com>,
 unlinkedbyte <ygm03@protonmail.com>
Subject: Re: [PATCH] credential-cache: do not return expired credentials
In-Reply-To: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
	(unlinkedbyte via GitGitGadget's message of "Mon, 14 Dec 2026 19:03:19
	+0000")
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 13:36:21 +0900
Message-ID: <xmqqh5gcttfe.fsf@gitster.g>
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

"unlinkedbyte via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: unlinkedbyte <ygm03@protonmail.com>

The names used on From: and Signed-off-by: match, and 'unlinkedbyte'
appears to be a GitHub handle/pseudonym rather than a real human name.
Documentation/SubmittingPatches ([[real-name]]) permits a distinctive,
non-misleading pseudonym, though contributors are encouraged to use a
real name when able.

> git-credential-cache keeps credentials in memory for a limited window
> and relies on the daemon to forget them once that window passes. Each

The above can be read as if we have a window of a limited number of
slots and as newly used ones are added the old ones are retired
automatically, but if that is the case, phrasing like "window with a
limited number of slots" would make it clear.  Or are you saying that
each item is remembered "for a limited time duration" and the daemon is
expected to forget it once the time window closes?

Can we make it more clear what "window" "passing" mechanism this talks
about?

> Make lookup_credential() skip expired entries, using the same
> comparison as check_expirations(), so that lookups check every entry
> against the current wall-clock time and do not return one that is no
> longer valid.

Hmph, it somehow feels wasteful when we notice there is such a clock
discrepanthy that comes from hibernation, we just passibly skip these
stale entries we found, without expiring all of them for real.  After
this loop in lookup_credential() runs, those skipped entries whose
expiration timestamp is in the past are still kept in entries[] array,
instead of getting removed, right?

> Signed-off-by: unlinkedbyte <ygm03@protonmail.com>
> ---
>     credential-cache: do not return expired credentials
>     
>     gitster@pobox.com

Hmph, I have nothing to do this patch ;-).

> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2522%2Funlinkedbyte%2Fcredential-cache-expiry-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2522/unlinkedbyte/credential-cache-expiry-v1
> Pull-Request: https://github.com/git/git/pull/2522
>
>  builtin/credential-cache--daemon.c | 3 +++
>  1 file changed, 3 insertions(+)
>
> diff --git a/builtin/credential-cache--daemon.c b/builtin/credential-cache--daemon.c
> index 65cc619bec..4e37260cfb 100644
> --- a/builtin/credential-cache--daemon.c
> +++ b/builtin/credential-cache--daemon.c
> @@ -35,9 +35,12 @@ static void cache_credential(struct credential *c, int timeout)
>  
>  static struct credential_cache_entry *lookup_credential(const struct credential *c)
>  {
> +	timestamp_t now = time(NULL);
>  	int i;
>  	for (i = 0; i < entries_nr; i++) {
>  		struct credential *e = &entries[i].item;
> +		if (entries[i].expiration <= now)
> +			continue;
>  		if (credential_match(c, e, 0))
>  			return &entries[i];
>  	}
>

Skipping expired entries with 'continue' rather than returning NULL
right away handles an unsorted entries[] array where an expired entry
precedes a valid matching one.

Once serve_one_client() finishes without returning the expired
credential, the next iteration of serve_cache_loop() runs
check_expirations() and clears the expired item with credential_clear(),
so the apparent inefficiency I mentioned earlier is not an issue at all,
actually.  After these stale ones are cleared, the 30-second wait window
for the caller is armed to store a fresh credential.

So, in short, the three-line addition basically takes us in the right
direction, but the packaging of the patch leaves something to be
desired.

Thanks.
