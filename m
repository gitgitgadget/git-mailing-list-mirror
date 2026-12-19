Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797683397;
	b=qo3RF7Wu5Dhy/DQJ/n0HmNE/ETo1Fv/zmQSgsyrSdLWplKFc7tc9XQJ1iruMenW41YXx
	 K6tyeNjnyPViwfo11jRh04wIXfghn9dBpfHJI5KHsZL0mbxBG2yEJ1qj2UgOoyjAllN8C
	 QfJBGgkRfPPwEXTXopsbHSbU6DqmBfXesG/cEkjZB27VlfRqPSagYtcrXkPwwiiH38nDI
	 GdrtMS+eRZ3R1hjeK790v+CwmvfkKM0Ow7xrdrmj+Kwrk2DggJx5uDBotx2Z79+NtsxC2
	 8LIGYRJ0ViPOHN1GOp+b06eWsP81qslroko8tBTkYDHcILA+7rbQ5iuRQ+QuEL4sRqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797683397;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=i56mdmMnjt+Jt8XCHY9/De8qjGL2N790hCfpIVN0c1w=;
	b=PizC04LQntE3hJ6tMCkGAHV9N7V/eUEp86DEbM0y4bGR/4Kx4nDI53rmME71IIN69Pg9
	 NsPorwnDkMFOQZs0j1lg/aQLd1LpDrBK+/ya+OyqKr3c0Y0K6HjAqe4cBMHAAI/FT+hbw
	 +Xaneqlx6eEoUfDvKEAtbF4vFGGsH5DCrN9/8VLu48JJXubS4HajnhO7pDyw6wE1jpeQV
	 1GU/KJh3ipeXWgEU80T5IRbwg/GjeQN/UZRogJ6G7ITNkvB+sDYKcvTVTm/y/T3wBf1xD
	 rnktt3kPlngfRSMxOyJc0VBPnxjTCTJks579aYNBHMilwllpcpqWYDE79eBjgV+rOXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Mmp37hqm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="1qiW7/x0";
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EC966606A332
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 12:29:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EC966606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Mmp37hqm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1qiW7/x0
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.stl.internal (Postfix) with ESMTP id 5A0BF1D000AC
	for <git@vger.kernel.org>; Sat, 19 Dec 2026 07:29:56 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Sat, 19 Dec 2026 07:29:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797683395; x=1797769795; bh=i56mdmMnjt
	+Jt8XCHY9/De8qjGL2N790hCfpIVN0c1w=; b=Mmp37hqm3DjtyVdZBpBViNgHaf
	5vgf6XSm6i1KcxlvjTz/7GrcM1y3q68K9DDDPMxGxsTz6zYUpn0tyg+7+UhO32UN
	k70T/aRFoq+M3BVxFNVjuzPG0sfts+jPlrdDU+p6BzLXiUx6RjX07twDtId9rVpD
	ZGOUJHRe8Tk7GDEQ7pcJ1qpfjUc9KNjC9WVpfbqVe5C51sVfaPwYsZUxgYrupvb8
	cboq0iLfxPeANsMo04gjW/j8KXQzm7CDrCP05T4n7vHPKwu102DlyAPuz14PVhhh
	D9oyfJx2ffXn9dTPXsEMTkLDTnn53x7tBRvw7pzT02NBtb08CHouKufcK5kg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797683395; x=1797769795; bh=i56mdmMnjt+Jt8XCHY9/De8qjGL2N790hCf
	pIVN0c1w=; b=1qiW7/x0moAQvlcM1XdQfU5fwDj0N24hAKAcGZsUpq3uTlNdyow
	gO8mPCvwJhdjAgHzt6PpmzEx4kAxpBnxe/Rez6uVSytNCT+mtt7E5DWEo+23fy9k
	NaVsVsYYM1B3tYjHyBZuDIDgN6bkSy6V5/hTPOK26iP79uJzL7Vb4hX7HXVQGFnw
	sbqQsy00pZXR99i3RfuQed71m8Bh6Fcx/szCdf4DtUd6T9egPl7PVaAQ6bFCNiLS
	rUKkCbEbClc9rH9Pbs67/zBIFz5FwfvMIVvyLQjxH95yTO4bkZEtWJS4R0YGoPxF
	4gc5UUtScB/Ig25QfPOaQ8/KLYp7+drtPsQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797683395; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TKk0alEUcQv/OiVMj1EhOzAKwwmxylhJCljx+3ikIieFuU3
	GmoJwi5nC7MSwOjRT9TvThhRkLaaKvS5EN0nYejWmk0jcL22OSZZ+upzQRVWJK4+
	FAu4fUWtwbQ7ZcnfwREycNd5+aEoIKZmpWDfkqoEKcz5BOKNKUmX2kF9UtAxrD56
	yCZMnIYDOAzEZ4mIUTrMOc0IyQKyqkhT68gS/X8j8D1oHaZnmmM0kBkqUTsxv6PL
	oOpgblhe+vQewgrLLj4li4yksmc/Gh+/+MQmKKT9epjIfXluY4vRamVZcHJeG7Ph
	OYEQiv5+uEvd2xpnGpWx+N983I1xP8UuVPImqYA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:a2u7eVcnGJz6DXxXzy3VGGGgCH4W+Z3o2s5c3yd7mBE=:Jh8QzuaBjXsiMMzwxjMb5XM4h+ZV/351+z0ujpoD+bE=;
X-ME-Sender: <xms:w3gma4h6agTJzy8AfvWLpxCyoXQFjzquxz12RmFpNoacdugd2bJ7Pg>
    <xme:w3gma0udPWjMZSuHhZnzXwde_hG6PjJif-3wJ4gr6_egfqFi4Ch9SBMfkw3BLKJuI
    yGOfdl2YR7jD-y6X222qXViEOBCSbw9AOtGDxSuRnIx0YMl1bLJHu4>
X-ME-Received: <xmr:w3gma561dBFkbaBA_7MN1IK2x891-fUmtbQJn9W-Vto-dcxwWmY-n69iDP-L0CitzP-buYdh2bdi0zP2-H5oLcdngJj948U9Kw>
X-ME-Proxy-Cause: dmFkZTG2BMprNFG9vy9j2X6PGYNOHd3k68dwFc+09KTXBtAfKetCB5cP3M8yXOy4mZfYVD
    MQgV0tKGs8YSfOIdYPItYOWZmc3dtI80fXBzBh3kCK8vGsBz9sBn3BMMIlc6rxn1VAaMDA
    s78qd9TePBD5xHeT8Wn+niDLrGy9WWEIMxIS5tLByyDpjf8rYEKe1HibKdcrqMM2TFUX5A
    if7foLi2wddpjTq9NivRPSU9m9WF488D4AHGOAMrGNTglr/LxF/48rKneH2kGpuc/QnGlJ
    mxAknVYtpaPD9fDKhEV7+fbMd8TLTqZ1VPf062rv76VaLwEu2vTJtdenaht+Hzwbb0dHGe
    8i+13WLuY8Vhc8w4uypyDLW1kIHu3Mo2xNwfdtWKm/vrTB/htOu0vQ9d8jE1vbGlPVC6FJ
    qqTe92IUvaa/YHSyCkvQ77PgTO0ddGZ84TARmml2pt1paPamnibCOXqUzonMWuEuloIysS
    0a8eH3y22NdUT1qyNZ6VG/hfpctq6A/JT4jrt3dBkG+FQf5RPce2z9ZknkNoODy8Nmin7L
    UQdBt8krWy+0NRupatsCf51AVTOBnupK7PSnTxnOjns+nkHpA4pfbVXczpoJpWI6JprGtP
    rA+A5sMSHfbJhZx1GmtXKK5+OQ1JynFF37qnrJvshe6p8LZ5MCvlfwlfZs4A
X-ME-Proxy: <xmx:w3gmawO4cp-0xs03Wnx3yLvsY0HHQMnCseEqYIihs7beSt4nRZkodw>
    <xmx:w3gma3vaZJj0cWLkxvvjbgaulfRrXIDU269IHyqJTfeR-qgOg_NNNw>
    <xmx:w3gmazanzyHsGVRsqqya_6LWoL5llDStnjStnpdiTEfKQ0jNeun1Yg>
    <xmx:w3gma5wsdf2zPybW8CYm-e5U0FjJCj_Xd0oQakQrel223gSVsarVOg>
    <xmx:w3gma2FGf2zAzxnTULGr-WKsOpfWcP9LMmr7WFdnE6fElAkEBVsiJRXY>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 19 Dec 2026 07:29:55 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Christian Couder <christian.couder@gmail.com>,  git@vger.kernel.org,
  Tanga Joris <tangajoris@gmail.com>,  Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PATCH v3 0/3] Allow merges with results over 2 GiB on 64-bit
 Windows
In-Reply-To: <ayPrlD197AuxpLaM@pks.im> (Patrick Steinhardt's message of "Thu,
	17 Dec 2026 15:03:00 +0100")
References: <20261214165047.2377520-4-christian.couder@gmail.com>
	<20261215130518.2584405-5-christian.couder@gmail.com>
	<ayPrlD197AuxpLaM@pks.im>
Date: Sat, 19 Dec 2026 21:29:54 +0900
Message-ID: <xmqq4ic9jvwd.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> On Tue, Dec 15, 2026 at 02:05:19PM +0100, Christian Couder wrote:
>> ## Changes compared to v2
>> 
>> Thanks to Patrick and Tanga for reviewing and testing previous
>> versions.
>> 
>>   - Patch 2/3 is new. Without it, removing the `LONG_MAX` check would
>>     let `git apply --3way` silently write a truncated file on LLP64
>>     platforms when the merge result is 4 GiB or more, as
>>     `create_file()` in "apply.c" and the functions it calls used an
>>     `unsigned long` for the size of the file to create.
>> 
>>   - The commit message of patch 3/3 now also mentions `create_file()`
>>     in "apply.c", and refers to "the previous two commits".
>> 
>>   - As discussed with Patrick, removing the unneeded loop around
>>     `write_in_full()` in "notes-merge.c", and the `ssize_t` return
>>     value of `write_in_full()` itself, are left for separate series.
>
> Fine with me. It might've made sense to document that in the commit
> message for those who take a deeper look, but I don't think that's worth
> another reroll.
>
> Patrick

Sorry, both, for not noticing that the review of this topic has
concluded positively already.  Let me mark the topic as ready for
'next'.

Thanks.
