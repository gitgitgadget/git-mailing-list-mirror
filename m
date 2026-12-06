Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598343;
	b=OfUbMIf+KHDI+M/BwLYp/wvOvmouNfWNrLC8rTcQfgd/NpHKrzBqVtWgph7arYA5skua
	 sHI0rLglywB49+ViyRRrtww/1QExXFy69NOj5eTxh4MUEDC4VbJEp4f4GBj83XQabBkJd
	 saLPYG8qPcPif/ySvlZIh/DQzIuErBPxPkWlgK1rTUT+Pjzh6v04MUoAgFFSL1iNkm2Bi
	 /3jygTsG5mk5jIe6z+dqgLiHfk9y6OzDkDQCuhVxH7LXwGwQCF1M6MpQ2X+YlWtWXL3aQ
	 4Ftcvjoy0AezKSEL3P4t5VF1i11LjGzmp3kPEd9L2pchslbEc788oDeMOg/idqc0o+w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598343;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=hcoFefBNVTWV+vMEkshLJXx6hVL6bIhfv/iJVc5IJVI=;
	b=MLa79hZUlljY+csNoGqDR62Nx0hejJsH8YUyjd0SUMPopcKmV6z6ev2l8EPmuqwhII2V
	 F9KQWZm99XmaaNfXorHybz+RA3RaZizya/LQY0rifSKEVpBpD4uP/ARn/Lc1Vaq0fs0sq
	 En82AZz4Qp2JkylbqV1T1tHhCSP2+pzOJ2pTAREVRzlRznV/l7MujPxnZzXyvRsHh1Nf2
	 JgF8Tm36gr3oLqB+8R05/S6sMUXXCcgdvbolxXwaqOpDh2ChNpBAv3MWgJQ5z6uZH5XKe
	 IL7iIfKpw+ynZAdbv8NlPSnf08S4hYSQYyGOvrHvKx6H771DbDlR4jag5tklmwgJK4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jXu6mKNR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wTItdPpf;
	arc=none smtp.remote-ip=103.168.172.155
Received: from fhigh-a4-smtp.messagingengine.com (fhigh-a4-smtp.messagingengine.com [103.168.172.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ECAB460A382A
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ECAB460A382A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=jXu6mKNR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wTItdPpf
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 27D08140014C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:42 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 06 Dec 2026 18:05:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598342; x=1796684742; bh=hcoFefBNVT
	WV+vMEkshLJXx6hVL6bIhfv/iJVc5IJVI=; b=jXu6mKNRZBshxsh/yoe7QPqVQF
	w0Utku9XMIbRc439SS2f9nKe1dIr+CIC2e0ZZ6HhbzGs/p9+oKi8sHe9ZPGFxikT
	5p+kKipcFX547a8uVpzeyxadpFzqxz5aNzQEa1B9mlC6ez2/IWPHC9XnhD56kpaR
	9s0RP1Vw3PylvgheH2NyJRmQnzrbuCkJPYz5sq7Haou4cQyEdtIlsfdBMhz+AdIP
	UPk9u+kylTbH+W0FZWS1LWQh7ZUd8V4vfu2s3+23ifxM5fvNlUREN40Rb5Dm7Y1x
	B+VzvVCnyW+3EqLbPb40ylwMJJHVwczYRemYTiHgN1AazHQN8+LL5QFaXCPA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598342; x=1796684742; bh=hcoFefBNVTWV+vMEkshLJXx6hVL6bIhfv/i
	JVc5IJVI=; b=wTItdPpfWIQWBjhDlRBXz/bR3UpiCgh/uwaZWED56zvA3J7vjAt
	Hk5U4kOXFrz2AmautpqiV4mfWffTJwNf1byrtHRILQ1ERBGzFlICt8UUHADZYm5R
	Fkh4oLy8eFL4XOhz2tmILFnSoIPaISYjdaYkN4OhZR+MvI/u9VPCqU4QP0RhCt/R
	Wpy4JfwKno3gnEXlxnOhwBsN8Ai3yyPFdixq/G5EqV5LfbeFYvqsbBwvHftLkqFE
	dt72XALHLJJtwfvRDAcjcLQEpwIrg+ThaL+yxpw4UueQiMpY/P3ACaVMIIXKeiUN
	OU25FruGriV5gnNJ2vtDHUBo+3GPfOlGEJQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598342; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:QHvn+vh2UPysSkXOCvw9pHlw2yzFYzeE8qSfQbLzUzpZLJl
	k5bbLglJtAduKKBa8OMrG3EJ1ir8MbHbbqDG2Tde2AlwZjk7N60RDFAqt4G8ES9J
	M49Xu+dCTlZNzIXhFxGFVYE3pKE16/MyfT12FYM6iUN46/qh1fIbvGF7rlmoWv5v
	PzlaQt5DH9FV7OqwnXdyRF4NMRXKApXJ+y/JG1i/yvcrkXciKN18KOtHmuTNmo9O
	ojSk0Bc5PmDQAEejFTXvqCxQclvxgmcibEXgGozwn1TZtJ/s2DCMlsXkW2BqHgeC
	IUybNfaUp49Mc1of24+V4/hFI9yOOFYrQHjnExQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:bO462wtntGH9C4a+lAH9p6T4AV0Q+OO4NfdA1AnXUJk=:8ys93KSQfWFHTvYtHE+y7KzZ67Gz3VA+xk5dK/zjX/I=;
X-ME-Sender: <xms:RuoVa1LU31q0wuyVWzWUlSFcdOI5jSnKoARrwMBPwNjbnrMjNXPrjg>
    <xme:RuoVa4LT1QRjfTInXSWgpdcTrPVZiginpK6opjP5ETn7BRAWMqv_oI3ERKkCBf2cT
    4nyJrBPi9VZdRnK_xfgtBEsGhYk-PbvXYG65azQOTTIzofS_VG_CuE>
X-ME-Received: <xmr:RuoVayvo01Dy9wmzV280-HRsbc6XiHhVBoRbEHpyYRm-0d6dfheoSeg_oDlPexIekzgehh8RKqVlOG3AHxRMuZz4qj5TIn1-wSLi>
X-ME-Proxy-Cause: dmFkZTEjg/KTicn3PQ1JhZw/ifEo3bY0F8X1bAZ3qqNFsvhvS40wa5+d9CIS0FC2GEEWUN
    0X4rPGqMFkIwFkSnWggGj9szzsIk5eOrOpRAG/znVZhYOIB8pzZAfinEJq+t+wXRZKUqQT
    EvMauSq2EtsxOKngKt6mfgsscH0/Jwi7A8iXVHpRLUhmUic1D/DNHhp34BxzqxEG5vHu2l
    l39Z0jjHkcXKMElGSg5VLJZhuYVm8cE2+jDmzEoXk5iolS2+/ZagrQG/zgX6zHxFO8eC2f
    Y6A1Li25ESQgtJA7UGzdHuGDCj7QOi3k7/IytAF3jWuRceBoFcbuEDltlAJS6IGvdDCqX8
    RDD//7+SAB7UqJXJKWFJBcQKEMLqh6Xo4l1hElIOdbDN66FzxOqitwf2jEdmJ3ADVyqcma
    BU+zg1X2JFEKgdgMqrp4Ea8Nxqw4TP537eU6qEhxS2ADShMO1pkWyKxuduaq3tsheUTMmx
    rPefC5N0t7oPEp6jXZuxmGdrTzTquvSt7FsYSqyV/Zu3rAkRhqpbx8GZgffbcOayJN8QNs
    tIZ3URXpNfA0c8nUTXD3SmgmfvdYpS94owyISM6catdsP/4WCIjEZbwVkoDtAUy56NbzFb
    dS3SOpvVg63iiSYpqtrH10m/lJMkpR+LMXL47Z9PddugzoWoVunwITpb0TzA
X-ME-Proxy: <xmx:RuoVa1SKlPfgeNA-twuHjACCauMvz2RcQgnM2qFoFC9UEcENKumE9g>
    <xmx:RuoVa4OTN-klRbfCRSi-BhFNtvrRn0ZYh1uspUe9H4civ4kDhhaViA>
    <xmx:RuoVa6bOiyDRPexh3eKHbEHilgo449GC7IMuwb6ooUWXjCLwpW1HKw>
    <xmx:RuoVayw0I3RbW8JCjx6r9oUtgp-Vz8PK074Dx5TctFzQ0gWxF9zSKg>
    <xmx:RuoVawpESmRIdgTdGOdouAHzvqqcC_sJBXKleR5rOZ69-DFHUDMx6kbJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:41 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Toon Claes <toon@iotcl.com>
Subject: Re: [PATCH v2 0/4] Improve performance of reflog expiration
In-Reply-To: <20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
	(Patrick Steinhardt's message of "Wed, 02 Dec 2026 09:45:47 +0100")
References: <20261118-pks-reflog-expire-performance-v1-0-10b9263566a8@pks.im>
	<20261202-pks-reflog-expire-performance-v2-0-17b2d6dd4867@pks.im>
Date: Mon, 07 Dec 2026 08:05:40 +0900
Message-ID: <xmqqwlpmdn7f.fsf@gitster.g>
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

> I recently noticed that a bunch of commands started hanging for almost a
> second after they're essentially done already. As it turns out, this was
> caused by auto-maintenance, which was blocking in the foreground for
> ~800ms.
>
> The root cause of this is that the auto-condition of "reflog-expire"
> doesn't properly evaluate reachability of reflog entries, so it instead
> considered every single reflog entry to point to an unreachable commit.
> Hence, all entries were evaluated against "gc.reflogExpireUnreachable"
> instead of "gc.reflogExpire", and thus the auto-condition significantly
> overcounts the number of entries that we'd prune. So every single run of
> git-maintenance(1) ultimately ended up spawning `git reflog expire`.
>
> This is fixed by the third patch in this series. But I was a bit
> surprised that a no-op `git reflog expire` took this long, so the first
> two patches optimize the reftable backend to be more efficient, too.

Thanks for fixing the stale reference from v1.  The progression from the
reftable no-op and dry-run optimizations in patches 1 and 2 to the
auto-maintenance heuristic fix in patch 3 (with the related config doc
typo cleanup in patch 4) hangs together well, and the benchmarks tell a
clear story.

One thing I am somewhat curious (but would not be curious enough to
demand you update the patches with) is your "I recently noticed".  Was
there something we botched recently on the code, or has your set-up
changed to expose an preexisting issue?  I imagine that it would be the
latter.

