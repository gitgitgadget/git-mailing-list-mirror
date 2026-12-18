Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630078;
	b=m51aVqC5c9ZlY5lLwAmIu2BJaeLnecg6XcJC4LTqFqlvWajMUBTffPX6Vaw7woro431V
	 T6gTVxjL3RTr+CxDPRMp4wl6T79HdiFYENXEnfLYQ0tyjYSKo30d6Ls+XoLLN8WNtUsr7
	 n0lJ2+sXKyXrk9HczhW903aNJsO9QGvuowBxeUnaSBwjvlqK3la4kWJcaoAS3C3RrjWPn
	 dPWgZbbTrKGEpeebezaMOVleBHVbwiPt3rwWrjjwbVs6c0b9DDCi5HQLljztfoQcKeYMw
	 4W7YsoEGs/UYTDGTeLk9E9m0uq9Vu1SuD8zaE3EpvcfMpWhwS9JVcM6XBum0B4cESww==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630078;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dN0dgy6HhDMpPwdtrusCy0C/PTzu/l2StgK+yeNvcSA=;
	b=hrM51im153oq/dccqI4ScqumUB9vgQuKNPaNkyvfWX8yHSOFRHqbS8fi9n7hlMHVFoCM
	 FmrGXUQGkYEZEgGVLt+crWlcmlL5kypCavcphhnZ2tQWJI6f0xnk0RHTzNEDNcawgo82W
	 kZcKqBsFVxnPaD1ED3S91v7lI8Rtz1gfoVDIhinSrknGWS9d8JFEYIg3efBmEBK3Fx9AS
	 2s+LiOvcppbEM8lOAR6R6mmQJP6Vy/NxXdNBE/oOTtqrXCTGMQoaLANy/OvToC7yJ3Vr+
	 VgFFcu17BVFAyMGo1oucrPHRjOWrf0mR+QGQxKy5KHm5tb0781YcPoepsFFE5m3Q6Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=O81DLvc7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="BuOsdY/R";
	arc=none smtp.remote-ip=202.12.124.145
Received: from fout-b2-smtp.messagingengine.com (fout-b2-smtp.messagingengine.com [202.12.124.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3A10E606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 21:41:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3A10E606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=O81DLvc7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=BuOsdY/R
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 708EC1D000F5
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 16:41:16 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 16:41:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797630076; x=1797716476; bh=dN0dgy6HhD
	MpPwdtrusCy0C/PTzu/l2StgK+yeNvcSA=; b=O81DLvc7709gNntYY6wEZi/qqf
	EM7hjPvLyg2xLhr5fmbqOHu7pRg3cn3c2uWvVh0YHH+qR3t0+jfbzEKmciBb75Lx
	h2oqtZTNYtUOtw0jCKo1CIQ95KfxN9FNNsj8pk8KwySCTVaSZd0oWPXbtrSEfxPZ
	ALO2nD2vLG5v9RA7TFunDuW+gEqCvgqiV0Xifsh4AvaifC3l0isMlJIhk4+9iP3h
	GM3LNEqmga2WHLjcjsH2UgWY4OCacRw+HDus2HX5F0L4YzR2gjblCYKAodGfuYF/
	2SjQdn+IoeI+UcZNMKe7OV6JpHMPobRL1u3PklXrhhZNWAv/oicKkQWo6u3Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797630076; x=1797716476; bh=dN0dgy6HhDMpPwdtrusCy0C/PTzu/l2StgK
	+yeNvcSA=; b=BuOsdY/RWLm3jlfuUi2jWju/UvycFUf/ftSCgLXpnIcEf0sg7zh
	Pu7Y/p9MtPQV6aVjbtF0WtdE1cooI/ThlsmZFqAwrpcDzjL6lDON66A4vEqmUyp9
	ANB3CyegRZdtOWSlbTaewKmCxvBvLLIr647gbi69iTVWF+vmT0dB5kKigcPYC5Fr
	ZEJpTKNWBbd/DJszob6iglvpXpWqG7jKET4PKIWKRRWU4KCrqeyjooxvoewT67ZQ
	8746e9B5h9AYLUXoKvggRPMhCkjOV4t9aZJhNKVZH8tf63SUcp/nvBNG4SbXCQQs
	avcCAKYUooGk/DzdchZQ2Z5D6ya6Ma0YBlQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797630076; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:CYCCB934c2NMESqAsAns7KM/SMOlO/s3eO5r4QKGxTxsL23
	VSGzwvQAR5LZbjOHua4vQ+rrCVhaZTY3GVocZ+y77G6rcfUaHJ0GMqTZDxMUL+0V
	mNCV+Y3lFOgRipgMKTqZP7x+GSeZ2DtcCUrpOSNCHkF6fDfFGMHfMWDOr5IGZU/A
	0xMoDCySbpKp6Nh30ltqUxrDFKrKPy1SqJsoHNOn6iWwcgM+ZaKJ1yIXQS/Yogho
	gprjYfjkf4oRCVORMOesnmJAxu1A7cSiRn64oZGFJYqy3xSBgjcZMElBmnJOGlvI
	0sB+eXfU6IqmWZNzd248eRIGVKFUJJIYfbDPNig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:wLy3S1+n+kBnEb82F/beLivQMCzxL7BV0B84SgNUT/s=:cfIr37ojnmORVntee+EnyQxl9YSpUro81PIdvLRTU+M=;
X-ME-Sender: <xms:e6gla4NCgfa6Wk57VoXpnsqYkOZiUe3fkxseVggWKj04qSE24yVMrA>
    <xme:e6gla13quxxZW5XcPNOsxTMiFMZtowuSQLretKXVdTjQAzhIE5an6oifwU7LVSGRU
    EdWadRc5goIac9zu4klvO6cRl2poSxvg9GYIMTD43hwcsozZFmzCqM>
X-ME-Received: <xmr:e6gla3nqYGdJML85P7GfNSCaBp7O5nftu8ac9zskE8VG5a7EiWQ92PG76hmMvZQP-t8_GEgrZGuN-9Gm1v7hIXIKNhs0cpFaLw>
X-ME-Proxy-Cause: dmFkZTExslxrqAYFgNLfSxMhy8Mp0+l640QpYm6uN3Pk8qz50Fo7GbLk7h/inKJOXV5qVe
    WwAg5BQNsQTrCGNKeCisslE4lSPM/GnwZiHTxq3HXJOgr949TRvV57Bq0KHDVU5Bqu9vbl
    Pivf19nNkugE8iLCPyhcsUbGP2i5O8y5dI2wve72rosXyeicldwxAn5RcBVNpaJ3dpSYIN
    8AjRroQuZrYAbFQZP6pJpWKYcK7ZJ+IeipLlSeA2bLF/Painz2g0Kgi3YP4umsXGg9qz04
    xgUngsj4zXIoMq2nJzElM3YCA9xiRrpY1UtAPU8KMlpzT8Bzi/43PVRq4KIQM8IDA/nYdP
    OE4vZEhPRQAb/u2heIFtkGN4/mWRx8xkkCCJ3zby2YDh5kcuOo+i7mQ/2G8crJkGtWEqBr
    6FMwD6rPlnEuYTlBjG3RTJl7Nhj63rDrPOf8W0WGVu5sZb5lBA4CL7rd3KopEgjGA6Qzx5
    b84y1plnWAS4FhTyfTgj98ctPh+OKgNszK57i9/un36+NGc6RvRWNp9ttsy5mGfKFOa/Rp
    RdjQPzzW/ldn6Fd3YgJWQX7bLr4LleIkWcojl0UMSRSVmFHTx3cDQ5BTAQPIV/+TT1tBrj
    5wDAx2sdV+iPKzCAlDxmqmO4giV89a3HEibtnPGdPQ4yDuXUmVkZXwxlkocQ
X-ME-Proxy: <xmx:e6gla8W1GbL-VzffS0n2fYDo94KF3doc8B93IywPwk82Far_iFkDqA>
    <xmx:e6gla9sf84rjZDWLxEP-YpC6Wkb_zspL51CunsumNccXD51qgRv0sA>
    <xmx:e6gla_arA-SPIlN_txrvlkqaN-2iM6ZE-88i0MhRFrMXEYlBZ_YToQ>
    <xmx:e6gla8WDEJNvDdvcdnWTMeCYjIvbhcclkAg4fH3aB_wiUaRI0I8pxQ>
    <xmx:e6glawA3C2CvneECYCSz-shz2Vf4V916J81_fjnTyA6ghVgwRw2-fm61>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 16:41:15 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: ygm <ygm03@protonmail.com>
Cc: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  M Hickford <mirth.hickford@gmail.com>
Subject: Re: [PATCH] credential-cache: do not return expired credentials
In-Reply-To: <2j_1Ic6m08MFJn5FbrxrnH7Ky7sN0N6obz_ETQZ2RMaIaRVHZGcUEOj6uaVCvHGkno5miguP5NerYQ3YWGBMz0VvzP6snPw1zh_uawUi1cE=@protonmail.com>
	(ygm's message of "Fri, 18 Dec 2026 17:25:28 +0000")
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
	<xmqqh5gcttfe.fsf@gitster.g>
	<2j_1Ic6m08MFJn5FbrxrnH7Ky7sN0N6obz_ETQZ2RMaIaRVHZGcUEOj6uaVCvHGkno5miguP5NerYQ3YWGBMz0VvzP6snPw1zh_uawUi1cE=@protonmail.com>
Date: Sat, 19 Dec 2026 06:41:14 +0900
Message-ID: <xmqqpkuyp8qt.fsf@gitster.g>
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

ygm <ygm03@protonmail.com> writes:

>> Can we make it more clear what "window" "passing" mechanism this talks
>> about?
>
> Yes, by "window" I meant a window of time, since each entry is remembered
> for --timeout seconds after it is stored, and the daemon is expected to
> forget it once that time has passed. I'll reword it in v2 as:
>
>     git-credential-cache keeps each credential in memory for a limited
>     window of time and relies on the daemon to forget it once that time
>     has passed.

Superb.

> Thanks for the review. I'll send a v2 with the reworded commit message.

I still do not know whom I am talking to, though.

Thanks.
