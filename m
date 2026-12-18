Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797630474;
	b=PdSrZQU6C1X0IosYXS0qxgaRrhAnoDgZeAiBLMT2wAH4aSdVBQQBEO9E50GwRnZpHPw2
	 /4rQg3bTw0aI38968zhgDdbFrJNCZUXU4v7eyZDBLf7zVPhx8Wo7UgT6POcNy9h9QZaje
	 s1UdEsp3zk6K8E2tUxXK5iceaC8wlw3l3oyjzwMBr8VJg4W6NernnVSs7cMwNzEr1Kids
	 csicv2qyjxRm3pQw8j9E0cjM6FCHJAIw5k+4YnzXFe4zNK4cpgh3X6CGal2+yeG1udsBf
	 f86Dhq/X8PucESu1wBMlv1XL/85KQZAW4ZNRbl1iH0wFUkqLHmRJU4/kNUM0PMqH2/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797630474;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=XstVkBnn+8IMT3sHhwqQyNgV87D1jQ5eSBZjPmw6v6I=;
	b=hDqsaNK0dlmERBv4aYbaGAFsJDLvoxzVhhMfQwDmdtq64pG0Vrc2OgpYQLY0/+7ZIqMH
	 TVxDlm+25hOvP9LbubDkZB4Lozyu2H2a0iCJYCI91+fsYHrPCXY3tyx3MYFUle8i0WkDc
	 vGawrJRk0n3kh2hLFfkqqQXbGx1eVuqq2uNmvOjMBe0Sk7s1ssKbNmENb9Odsso5WDchs
	 wn1kHrWr+/cNQ+bL4ChIjaEb66YjDJQsf94R167vh23c+ib1iwGP6gMiGXxMiABDRr0nJ
	 Kg9QBeb4rXRgjJdSxFlRLpdWkiJ0b73L5A+vJgfsMIOGraayPFPFxQ6B+Qk7ARnJ+Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pG11gtVa;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pTw2yPht;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0C77B606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 21:47:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0C77B606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pG11gtVa;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=pTw2yPht
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 45BF77A0130
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 16:47:53 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 16:47:53 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797630472; x=1797716872; bh=XstVkBnn+8
	IMT3sHhwqQyNgV87D1jQ5eSBZjPmw6v6I=; b=pG11gtVap9JRpxsEyNVRrQkg3d
	YCrNf1ue9bil9uvpnx6fYN/ZH/3cfhiqn1LVH8uvVbtprjLnanEd6h9DdL2YAEdf
	7D4oGFEHhRL0e4Bx9idMVA0roNDTqIuXehj8Y88FlMe6jDzIwpUiFvuJOqcMxxxm
	Pp4zRs4ljEowMtSdNpann7cCg8f58akRGRJwwrr7ivxF5DffVzKU5hX521iLTymh
	FmqitaG9K5Hx1hSVjhC1mqY8fRq8G6Mzyo0Tb/UGK11Wau7E7s4Yznj27BQvY6Ns
	9R2ucOvwlS6Vflpcqd4PowvF8l8NY3niybH9dqfUalPZQRJtvWJswGIxByQA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797630472; x=1797716872; bh=XstVkBnn+8IMT3sHhwqQyNgV87D1jQ5eSBZ
	jPmw6v6I=; b=pTw2yPhtXFIv+Pag3Aov/MmHDmmrsMP3Fd5L+oVa3jLJTsy7Y+6
	rdRdmudzpipPu7q8/E/xhpGQHQxxYAet8uRNUUdMsbjkt0butfENhyGg81QOkZE0
	t5QKJ8tYiOHmCfu9tnmQyZE4V8DlgoX7tNmG7Jfdp0sinMTE7SxayvCAcffkpUhP
	6JGpwEdirG0zYqN5oR39ue3JI3w89wQuyJbfbBSBPWi4iCwWCM1I6wycOq6bgG7l
	pWYQgZ39KsPdkiS3+TVBREHp5bXG3mUUrau5YlmDw0XNalaHA+8NlKe9iBUxQ6Tt
	6/HHILNKllOPmCdxUluZkMG+Rl/RV6hSEcQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797630472; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ef7M0Dtgwh/2AP8BJtvD5fKDcJLVbNhvS3SacNmfiuM9a9H
	eDryCOoaZ0S6Ynv71+9eNzcxYCYBI23KeCFadkHtWKNdTrcaRda8u68bBjyg+JJT
	TpeQOGyc0m+nFBX42Qpqhw8f2/KhcN0KpBnKmgFUyOhPW+1g6YH46zqpU5lUwMZh
	DvXj6YEjia8ClWHHnh2UvfHHjYY8Fm8DZtylD0mptoUni7/UF2o1uOjiFOyYJwt4
	Y9lgt+uvbEK44K2TePQtZOZ66wCMjbPj6wn2rK5WuA94nNQY6utOH6D9wfQrZM07
	Z3Sj8dANs37l5YMqHqo2s3DY0XHrXewdER0ZHhQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:8QTAiIC8hksCTRM38mUim+WMRSKNgm5tAXyFJX6ypbY=:SyQ/zudSL8sIcFSrGIERs8F9WyTUSDghwYXvFJvl1jM=;
X-ME-Sender: <xms:CKola-JwzqB8sEpbaT7xaIiXDMTHunOvuEfTt9Nxc1L16BDmWI0y9w>
    <xme:CKola9AC1hi0TIScEC26zBLg0-9zDlPbHvRgohmfcgGW1WowgHmQMBCSozyEw5yqv
    -CFc3lQRooTTw_vQmBpXndXXwJvS-DyY3J0HiwwvN1Hjs_eTcMadAM>
X-ME-Received: <xmr:CKola3CleHT6WWGXoiqz4ZO14Hbh4_0LU8bsSrunnz2Mz-WRALXP_nC2GkfmY6HjB7ulH7zhDMiUQq5PVxh01MuzvF9DWjyGog>
X-ME-Proxy-Cause: dmFkZTEQ49+Tasqx5ZQmW9cuqGDWMLNwyrdtTbkPC7hnt0SMz+44dNqldyva6igx0I7Mo2
    MMxjjX+vIXRQF+fKjwwJNCVMj7ZFcjawUuSwUKbHIPdO5TtsHhw6nVwsOpY5ZdxVzPQ2h/
    2A42/FbWPnxoKSQksgPchZp/qCUIqJkNOa7EqiHxEis7JnvuSaecpz5nOT32I0poOfxdeE
    1YLdNovyE2VHkUgPkcN9PDAqtbe9EURjOEpAan0ZYDbqKbYgX133lHtAyZE3H3i9Z/jT0Z
    gCcTIE7YJSI5KgZrGig/SFhooTm9EEAE6bxkediXmbEHAdY5kt7/Nqku2eWFHllPGOYLVP
    urQPsElFXE7WeQwi8n0WKfx8kY33ws8CpbL2SgrMijAG2W6u3u7Nyfm/acg15VlKtG6+3b
    fd2Lz6JJo4TSnkgKTEQ4aw6jAUjMUofU+HaxhHl1Uot4CPNSxIm4m/gI0C6Ejty0XFmSa8
    aRHtL87Jhzht4ReKzYzCiBJBTjQXyvbvFjTzRABLUTrQpjHQmEPFl+uS6u4WNdeOaDHv7C
    iYg1PFt3kd9xpMjgy84woN8uE6IgR1yYrehvYQSox0IT4kMtfbs53ayrJPFkfXrRUtREEC
    uDgmDQ6xyniuNw+54syGlaZfrL4ZE+NKMzTs1HmuYuIJnjW8xhNU5ugiAonQ
X-ME-Proxy: <xmx:CKola_A64iSxfvkAc4rEidpiqaawevqoorvNWzujttzdmfx3hqQHVA>
    <xmx:CKolayp1nJ9ppZBHJR8phGG0LB4FA_I8f4BV5DePWGCR6XE87t4F_Q>
    <xmx:CKola5n4lfl5IGTIEwnFI2UY684Tl_aodMo5fGBMzMBlfaRUneL3JQ>
    <xmx:CKolayyXeTObHmt3OZNdo8woP9IYgBpcq3utHNBSRB34v19Ne3snhA>
    <xmx:CKolayajjRKiKqVqktl5otDACmMPi9sWeBw8KlY_i1MVqKBMMX8423ju>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 16:47:52 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Miklos Vajna <vmiklos@collabora.com>
Cc: szeder.dev@gmail.com,  ps@pks.im,  git@vger.kernel.org
Subject: Re: [PATCH v2] log: fix -m --follow=merges losing the history of
 later parents
In-Reply-To: <ayWfKQ3s99bHtJGo@collabora.com> (Miklos Vajna's message of "Fri,
	18 Dec 2026 22:01:29 +0100")
References: <ayWfKQ3s99bHtJGo@collabora.com>
Date: Sat, 19 Dec 2026 06:47:50 +0900
Message-ID: <xmqqjyl6p8ft.fsf@gitster.g>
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

Miklos Vajna <vmiklos@collabora.com> writes:

>> Checking whether pathspec_single_path(&opt->diffopt.pathspec) differs
>> from path before calling set_pathspec_to_single_path() would avoid
>> clearing and re-parsing the pathspec unnecessarily.  I think it is
>> already done in log_tree_commit() when recalling from the slab?
>
> Indeed. I've moved this check to set_pathspec_to_single_path() so all
> callers benefit.

Nice.  This explanation and the actual change since the previous lound
is probably a strong sign that I am talking to a human? ;-)  Non-humans
I have seen tend to duplicate the same logic elsewhere for some reason.

>> As an aside outside the scope of -m, in the earlier merge handling of
>> log_tree_diff(), we have do_remerge_diff() call
>> 
>>     if (opt->remerge_diff) {
>>             ...
>>             return do_remerge_diff(opt, parents, oid);
>>     }
>> 
>> which passes &opt->diffopt directly to diff_tree_oid() and returns
>> before the loop.  If --remerge-diff is combined with --follow=merges and
>> try_to_follow_renames() triggers against the remerged tree,
>> opt->diffopt.pathspec would still be mutated before log_tree_commit()
>> calls propagate_follow_pathspec_to_parent(), no?
>
> Yes, I can reproduce this: with a merge that also renames the file,
> --remerge-diff sees a rename from the remerged tree and then the history
> of the parent that doesn't have that path is lost. I can look into this
> separately, once this topic is in a good shape.

That is a good plan, I would say.

So unless others object, I'll mark the topic as ready for 'next'.

Thanks.
