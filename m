Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797550122;
	b=d7iszTzJWunkRX2qQWfR/Ej/8eIaHBwj9yDs9nXN7uPx2ALOEvMwIDGMo5MOoFcEkGYC
	 gw0KpVRJ7N6xhRQTJIxRz5pw+t4faGeV6M+CUMXGE0X8wcqpjSetXAayIMcCIkI2nj+5Q
	 mqn5PkODhq0IukfBI6eQMv4DnygJj9zuPK4dubSFs8oDQvZGyI7RUcweRh0dR4kVl0VDK
	 ieUM+usM+s+gMsfU1iW54VAeOPaNYBfjQ5Ypje8DCANc+blZEXPDlcVm3H5wdfhz3uv9P
	 LL7yTcVEZfg8M920PdYbxWcXXUMr5mAcM+3p0mvsaNfydbMpZ6Qe2W0Y2Ps/ARef3Hg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797550122;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Rtvh+BrhzPrRhHtwr1tPcKYPlIlFRMe7DUCIAqW4E0A=;
	b=BQo7jyeEEpBKQzGvhWekmVTKjI/LOjEKLb5YbGHdRYsS0cV3JkbD1kZ4Yp1SYNIDNtOx
	 EIQ9vDsIxgbvx3amy6eTJrV/M1f0zS+5GDhPFbxN9+yk2FAa6OLkaG4+aJa4elWjT0FFH
	 wMS1hSjnmKoQfkFLfAe7pjoxV2iHhaBDNIUDHTM+6ciVD+M+vo1MGQ/SFABIeHzCwOkKN
	 6gbcgIpxpc6GvoUFY0lkwGVcksyxI0axoLOQ0ptxjqvT+oNOKc2grXfG8I3IwjDfQHe3/
	 2vFFYQYUQgnhwe9AmFmOdUk2FudIlQ8IiBUbGzNWC2iHTYOSSJg8xTmyp7pX5C9UNJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RH00KhEf;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="m77/kTm0";
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 304C1606A323
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 23:28:41 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 304C1606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RH00KhEf;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=m77/kTm0
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 704371D0014F
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 18:28:41 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Thu, 17 Dec 2026 18:28:41 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797550120; x=1797636520; bh=Rtvh+BrhzP
	rRhHtwr1tPcKYPlIlFRMe7DUCIAqW4E0A=; b=RH00KhEfPWZzrnpjafYKzGLykz
	uO4H3e/nAcHunu0atx8JlaBLCz0pooLtv/R/jrR5bPYx/euFJUQ9AN3LUAZ1Qclx
	v5/hq0P4a0AuKpabAdxIMcgaEOTml1pDOmHIyhbLk62EXgr8nujqIQ7B//ju+kfC
	R9UjkgVcj8x+E9f29csuTHGxk0270vt5sArtdHrwfVN/AspLm+Q7e2lBQSRl5FkJ
	yQS0/Yj7pJr3R3hslIRvcWfuGIiNvao/LLzQWjH5za0JDJxETSGW1VqAc9RGhufY
	K3dOnXKEHuGDxJ+5k5RbKr1mtfHPTtYtERO/bEwJLv5c2JdjIGJyBPlkEaew==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797550120; x=1797636520; bh=Rtvh+BrhzPrRhHtwr1tPcKYPlIlFRMe7DUC
	IAqW4E0A=; b=m77/kTm0EOOoTgJ/Tyl1IneDIf7tZ+4saABIEnIKWOcvJV5IQUw
	qEwQ3Od8ZNPYpY5xLuDaljfmSBXjxSSlJsbXJCaIV70Yj95FUHpDBZnEt34lZMoe
	92Kb0LDTEkF63VWl5zi9ShWybaxUcYQ//aQ5+YWJez/XFc69MsxLQlSYeKEVw3Oh
	SZ3kFV3BdCB+Qu7MpFBimORDtB5Xqk+BM2QanZrdqArXXfWUXHz8lGu8nKdlIkXO
	Zg/KfBKe+BWmU1wW3NWl6xg9kQpGLXD90pdmrrEoqkUKfc9FL4ttSjf1knjrh750
	+1ds7eIQngxmtwbdGvdW7F438dKgz5tHe2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797550120; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Eu0PtdBNrXgMY46fRxk1Nf8OHN6dsr9UitbfGFD7K5RfkD4
	I0g/cYrDOMsGNVBKANdOMF8GtK/VCJOoTYzT5NU2OKR1eM9TQ3lWxDARc8h9VqZ9
	R0PdRzPLGKJNQNCLV+8/YGLgkpLOzV7xMgPh6uRs0SoZNyIlAIEZmq6elC4Pg7fM
	Jr4XAulEfCEanzLcx2FwQmhiFOGxGPZFIP7w4IRKNsU1zo1/EYW4tg2T/MV+98Pp
	rDDowFf+1sNw672QTOUOU/9xE4PyAwsDZPsY9kNnF7HjUL20rQXBtItGW1K+fmvt
	lSU9rTzOoVMwJbQsqeyBCJkEknYlYAx0VsaCiiw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:0ajnkGPu4a0JbpiHenK6iiCtxUlXqcw0OmHvrttwbho=:gwVeZtDwRFI744Zi/MEMK1jYia+XwdvfRxqIbMm0SNA=;
X-ME-Sender: <xms:KHAka5XOFzGvj0QNJSv1OgLeQHAkpTmJlGNOK8Ydh8YMyYzUi4bzUA>
    <xme:KHAka73X5vB1oQr-sVW-Gzx2Dm2lBg45-7u1OE6yzRLrW8ci2RcNRzZTDpaaPMa1m
    E6yTg72HYxZmRfRKQJSLjD6mpRQpSbbaU5A3E_DqWVynXMU80ba18w>
X-ME-Received: <xmr:KHAka3qFnau9CMZMQG6Jg1zu-NuSZ5nP6-H4rFSffC93_jYIYydhLFXg8YG-bgNztEeg8V3T836YLoPQo4GqsOFx9WRYHqebpw>
X-ME-Proxy-Cause: dmFkZTGrlvsFZt2oaxMvXjgNsHr01x6pJAlRjjXgeJhl7kNlWKnNbLUzwvp952MAgUaObI
    +TPP4bBaLU6AyvW+vhAuctYxsUoIL9xWoSi2Ts+TcZN4tTVmbK9WFsDqFe7ZZ4rpFfG/0g
    uyluHEDIH9WXOcblKeR277WIYC8UMTf8fUgy3W9OSRpF5nSFS1jrziBCg8A+v9jeBg38SH
    3i3G7UFg8BjfLi4O/jtgCo3KWFnUd5on61TFrIeC8+ROtcO8p5K0vE7m5fDml29QJ9iqi9
    q70FJh4EWs/j00KcUDBM42sLXByfbHBZGkmM6xS8zpJWRvj5zFrY/+I0pm88yWc21/UIri
    O0MeAqlXZmb4o1Vy3zql+lUvGM0hswTR3kLYg62V3DhU0EgwWTuZQKnqESAcDrvyLmk5YZ
    jG2AkVbGenpOEt7145LZLfIehEMCkuS1WjBOaedKiwMmhslBxDVPk1G2XIP4Ls6RnkYEYk
    W/qQhEhnHKXmB27QObkGfuicsVHWTC+vu80mIU0ky9IDVuY4zhIFRsZfMlqfhY9fUO86cc
    zGYCkiJV3uGDzv1orZ+DRvvs7kUA3yPqmmZVO+eu6hnfAo1tILPWlhmaqDpE++3CjzjdJB
    YhCKCU4FjHgYPZvbGXrSqzRDzy+dlAdLItzH03M3lUMGfzgsCFu+aHeoh13g
X-ME-Proxy: <xmx:KHAkayXfJP-lkqKTybQNBjEKsQ6QlUSYIS9OOBol00hqF11dU5InnA>
    <xmx:KHAkayYV_9YQ1S_fdKZCNZZZIgvwOEWwxH_SkkLqbzzK_B7oMtJLwg>
    <xmx:KHAka_eE8XxVocbUkuAZrUbSNucNwpJvDRxpvozzXaFIGyxIrBBH1g>
    <xmx:KHAka83i2Wm2EttU5TPltmkHllkUdxCgmTuJzPJ_zG-NMfdhNSYFLg>
    <xmx:KHAkaw5iOEyeQkOotZBdUWHrWC9TCZhyr6ioVIJlTDOMdW5kEHakKSx2>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 18:28:40 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Orgad Shaneh <orgads@gmail.com>,  git@vger.kernel.org,  Jeff King
 <peff@peff.net>,  Karthik Nayak <karthik.188@gmail.com>,  =?utf-8?B?w4Z2?=
 =?utf-8?B?YXIgQXJuZmrDtnLDsA==?=
 Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 0/2] fetch: document that --prune-tags needs --force
 to update tags
In-Reply-To: <ayP4_h5Xfm-2gKv7@pks.im> (Patrick Steinhardt's message of "Thu,
	17 Dec 2026 16:00:29 +0100")
References: <cover.1797430656.git.orgads@gmail.com>
	<cover.1797497491.git.orgads@gmail.com> <ayP4_h5Xfm-2gKv7@pks.im>
Date: Fri, 18 Dec 2026 08:28:38 +0900
Message-ID: <xmqqwlp7qyft.fsf@gitster.g>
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

> On Thu, Dec 17, 2026 at 08:51:43AM +0000, Orgad Shaneh wrote:
>> Changes since v3:
>> 
>> * Renamed check_child1_tag to child1_tag_matches_testrepo.
>> 
>> * fetch.pruneTags in config/fetch.adoc said it keeps a 1=1 mapping to
>>   upstream refs. Added a sentence that changed tags still need
>>   --force.
>
> Please make sure to also respond to review feedback individually before
> you send out the next version. You may refer to MyFirstContribution.adoc
> in the section "Responding to Reviews", where this is documented.
>
> Patrick

Not just "respond", but these older iterations must be concluded by a
discussion between the author and the reviewers to achieve a shared
understanding on what the final iteration should look like, before a new
iteration is sent.

If reviewers were giving prompts to authors who are acting as their
agents to change this and that, it might be OK to just give a next
iteration.

But that is not how humans work. These days too many people and AI
agents are more eager than honoring such a simple and basic way of
working together.

Thanks for the reminder.  It seems that we should stress it by repeating
it any time we see such a reroll without conversation.




