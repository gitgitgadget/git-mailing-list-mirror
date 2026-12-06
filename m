Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598347;
	b=njITyMbioEi/cQH18moUt8JCj360B1mZJbt+cfbi8zggRAtWog6ofoaR1RPNn4Kr+ZZT
	 yhaE3P+zCahdhAePzWwmzgkkfvitH6vWcP3yI1P/Qn2KgTSmUY25vSiMudit/HCPYJIfH
	 Er0nxFH2th2iK4MSKi1pw6N8ohv2hvAYhe56ZfVtixP1XgAJ+PO/okjztdZt2CSENRDgT
	 w3kNVOjWD8tDXVNWJ9+P2zHhmczWtGFJjXA92Y3GWIJCgrFdWcL743uHI7KkVyT0AyYIS
	 JSCnD9z1Q1ln48ncUr1Ysbj3nzP8M5YSws5jmy8wUCeWa3YOiNUfET48E0llKwhQfdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598347;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=aYmfAjiygMvN/UWJCpJGE3tMRsV03yaiMIbDbfUj4+w=;
	b=QANVuu7w4GPBDT25uVucaZMKEzEefPjk3z35nY01iyYheGrpdGKkum/bi1LJm9j55C0k
	 OX3+8+fhhnzrO4vkGr3SciFToDGCB0pTcH+8Ls7bUj2QbGgPwTpdXhImlKLefD8lT+/Dm
	 sUwXAgWtrnao/KpwLvz7PLdOZBTuxG+y59FCzQuW38fPSXBRUtGQORt/AoRZgL+R0/gjC
	 3Um3BTfZC+/HFOr52P6/Quc0ChC/w/KfRpdk7DXt243HSM+jN/UxhOKmucEo6BH8F70Ev
	 UUnxJkAvQhNoIipFHLbTV86WEJnC0yn66iWFrcK8mbbTsIchZOHP42Bw4YrAQfZlKXQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VTwWXLvS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tJthz02x;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5201760A3839
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:47 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5201760A3839
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=VTwWXLvS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=tJthz02x
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 8E26DEC0311
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:46 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 18:05:46 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598346; x=1796684746; bh=aYmfAjiygM
	vN/UWJCpJGE3tMRsV03yaiMIbDbfUj4+w=; b=VTwWXLvSvG0qkMRDqevn8Ntxv9
	Tdo3T+4v5dWN9z9pOWOccFKOnltj5MhvRBMANMVoL5NbDjQuXqTeKwYk35oDNeew
	FteKx4jo+GLgWg87y2z41F/kqVEv4b/iCg94NGCnzWhI0Wn8IjgdFUizSCd0dz9P
	FHffIneQgn7J1sv80KBkMbKIdIyu2setP36EUMS8sIqkc7TIjHKz5efGnHHUYcwS
	idxOhTSsqprxd11/WNzJuwyjXl2Nb7povhSdHW63rbQIwUNDg1rlFFpO1s+sI5/e
	Yzeuj7+d2yq6L+J09VysA2lBnx3mAyB0n1JCwvK98J3e1SAG5xjLrcgabf4Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598346; x=1796684746; bh=aYmfAjiygMvN/UWJCpJGE3tMRsV03yaiMIb
	DbfUj4+w=; b=tJthz02xMnqL+0iR49WjcvrPvRkboxa3++ZZEhTZ2W35CN0pfgn
	UZ6NPEdbp3tq0R9PqSPLhtThkFl98sqTuvAUfM889DlHevH+hMaFHC8o/cib2ChM
	fJjo2V+2BXtObKVqUi9iBy6yzOXBjI1EPsx0XsXSCYuZR4ubgx//Xp7SF0zkeUZ9
	vW/VpS7xhZNfb1TzTB0V7IVZY9B6HB4xwv5PNDnzmY6ingFVZs5FBHRdhEfdE81Q
	x8f0aYXMELnnEHL/IOkWWnFcqe/geRyxR/N+X3HA+GTbHz9S7MXn2z/5sIp7748y
	KX+5fdfbb6JCpnpT62lvrKaajRDPxXNdroA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598346; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:PU8TlqoLaOs95OxsQB7JbcCoybbsstNZq1aPya/TqO09vWz
	ve+VFb4lWydMTII7fhG6rz9jWN3NZnMzzewrYlfin20QA+N+wJ82YczALzwlEcmv
	MDjZJnn3uwjUc2P5G6gqAiwp4+KJ5XIt4WRYHxn6UFzMbDawFkN1gOEvHmHu0iDO
	9xYQ6TPcpKxdHh0itEjGJzDMTpX5+wrgKc4EIO5qOEiykUxWbcKmnvGMqAPysExL
	o3ly+Ms/1y4YPMeY63BwAFoX6iik+bLIzlA6vBrglc03rkQfi10hroFvRgqNqWMQ
	yuVdFz5kewsb3/8BD68aWqE/1PZ7eoCiYv8SUyA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:YQgIqxKgF7pTl9KAOdGerEptpFKYBARiVrpfIpdD04Y=:LO97C7WMdpjq/1FUDyL2D7JNwn5maeSjSAiZmHHkILs=;
X-ME-Sender: <xms:SuoVawIp0iet_1niZe3bm8a_xeTPNZsUadX9RULwYI0wvUmdRKllEQ>
    <xme:SuoVa3ICWrJRKsof9Jl_1KbcrYuxP1OVT78Tu01_uaxP1IrWZw1u1JXuxs8JSbMHj
    9M6ll3aswjizWcR8QBpaTANuCtBVI0BUrDPtlbivRhqCJcHMqFQQ-4>
X-ME-Received: <xmr:SuoVa1uEh1nP1j-oxyplRf413WNfXif0KmRFj6yOC_2sEF1jYc4SymikUj9MShLDiWsCtzQUuN808rVGgrrTigfwxUYiebe30yTp>
X-ME-Proxy-Cause: dmFkZTFLh8rWea67suJVFXLxWwWegCSpCTt31Vp0MPmTi3F4CnFPheX6dO6m2axxOOWWOB
    thrV5cCmXB11lvMtEPLvX8I9MCArfGnYmHm6P1jO5Or9ezXQjbH1o5TcdNydc8yUVkuItb
    qg6bcFO9V5YahjoYAl7flQVMwltHei1Ua5p3aMekn64KSJxbvUze2UTNSKkALhQ/WO1mbz
    CxdYG0dEOxYAaKNGLL3kj9O2rYFo+nwU+ec2bOkntphuqLolB293LnNGWX/SnqTUg88Ssw
    9nu+HH2elkadUMviESQ3ZOfzKj+EItpDiRW4mERSZCf6jq8Zs5Je0BHKWaccv/QTA9noKE
    vlVZisSS14ycRMiY5dU9rg+XLtjnGnU8uvjhq+HwTluyB+aICfFkdUSha2rhvYWy2B1Vqi
    9mr6lucQ7PvebhN/OKgNKrCPHILK3kGIsTP/wZMozhSNpB95873MaTdB8PM5mtJ7K4bCTE
    AVrYAUmseIGJrJGmaNme7hFt3ZGPLUdEa6m9ULV0AcQFFCngmNB08qN1YnNbzKG27W7yUg
    7pBsAiXsTgPRP6GCUlQmotvFtxmz0ZtLM4kISOQClNpeFmfRG7L6QRKZxjcGkd5mP8lDBR
    1OWfxCpmD7yr2xPgSt77bKS9c6sTo6x8oOhq10mldG5U2FQ1PKUxqE1icPlg
X-ME-Proxy: <xmx:SuoVa8QqoabohEaCGT0SEoTjKkXVZMdvHjpfIMs75ReD4u8i9l4hDQ>
    <xmx:SuoVazOD_NBgygSm4EOCxKOF9oiqYaG8tTT8NPldYmAfoOIbtkk2vQ>
    <xmx:SuoVa5b8_VQws9w5fJIeGmxbEa_N3Bi9Pjt1Jo4aXmm4oTuHgH6-qw>
    <xmx:SuoVa1xjRte9YSkX_mwGIhrIpsXC5vceWdEoHMOY9clrHwHf8tRVmw>
    <xmx:SuoVa5j02RIZ6tzPsrSsoLKloQoccJoJmnRZ1jWTlf61tEO-yfd-V0iV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:46 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 3/4] builtin/maintenance: only consider
 `gc.reflogExpire` for "--auto"
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-3-17b2d6dd4867@pks.im>
	(Patrick Steinhardt's message of "Wed, 02 Dec 2026 09:45:50 +0100")
References: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
	<20261202-pks-reflog-expire-performance-v2-3-17b2d6dd4867@pks.im>
Date: Mon, 07 Dec 2026 08:05:45 +0900
Message-ID: <xmqqjylmdn7a.fsf@gitster.g>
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

> Now we could easiliy fix that by calling `reflog_expiry_prepare()`. But
> in the case of auto-maintenance it has the big downside that we now have
> to perform a reachability walk in the foreground, and that may be quite
> expensive. The whole point of those auto-conditions is to use heuristics
> that are fast to evaluate though so that the time we have to block is
> reduced as much as possible.

Dropping the reachability check in favor of 'gc.reflogExpire' is a
sensible heuristic for '--auto', as running a reachability walk in the
foreground on every auto-maintenance trigger would defeat the purpose of
a fast check.

> +
> +	/*
> +	 * We only evaluate whether the entry is older than `gc.reflogExpire`
> +	 * and ignore `gc.reflogExpireUnreachable`. Evaluating the latter would
> +	 * require a reachability walk, and that's simply too expensive in this
> +	 * context.
> +	 */
> +	if (timestamp < data->opts.expire_total)
>  		data->count++;
> +

Makes sense.

>  	return data->count >= data->limit;
>  }
