Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797804718;
	b=IsMpbF2HgWQCYS6djyoq8wNbO9Qu5G+njOja8/6WkrIFUCBDRJMvYwCwqQRy9VtHp2yY
	 vN5L88t6Yy/5NbEXIrsRfzdWmZN0Vj7sicrNaaQ5kxZZQ5kN7Zo2IMUGOOF3jYwEUZZm7
	 8Rhk87p0pSnZpFyXC3qq/qEpT2pVDwEKOVFxkNEZsrMSPIcMxEHN4M+XOJ//4iLQ1nN/r
	 22dN1HFEDVL2uSltdHn80Help8ljzH+jIQZytz78e78bU1VYYe0SLvYGMiTKOU9c/kiHg
	 GFIMNYXnM0EyyQ2roH93eXAiaftpjg3O4ZCcEocJfLlfGEVUgPN7ol5PMHIloaK3kAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797804718;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=FAMJiKMiyFx/Mzjb3vsOm/o3D1tosDxUy6IFcdhnR5A=;
	b=QH+/371rwH0dUibgxp15XfnYRWAruCBWNWkvS2VySJtO7GkQYSBX7rXERxGg/VPqnEkr
	 XnkkLKww/fUfMDd98z642Q4+3Glu1JBSITyO3lDqsV6Pd/UIt2pzOj05otl9rRbafWbHj
	 csRj3s15RQ+CNk/3NwtT3YkaSB+mwnrgOl6k50MULoaPBZKcZm4xgIrilemJqxhxzqmGB
	 D7o+7myGYGEpH9vqFrP8CXpZ+qR9RZbNtjnSlxrc4y7Of7VtGJqlHDVeapl2qo8BnbFVa
	 q4xmWD8xHo5Ke9TRLLqpqsCEn32KrtH5oI5n3whNu2ORjiNYAOn4bbY13MbytNTdWkg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pt6XwBly;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="h/4nroFw";
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 61B9C606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 22:11:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 61B9C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=pt6XwBly;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=h/4nroFw
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 70EE87A01D0
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 17:11:57 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Sun, 20 Dec 2026 17:11:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797804717; x=1797891117; bh=FAMJiKMiyF
	x/Mzjb3vsOm/o3D1tosDxUy6IFcdhnR5A=; b=pt6XwBlyuTT4ssILRK0eWFaNdj
	ui30Y/vTZZhxg9EmdXpKwJANz4GQDaPglNBveOfp3hOG8uDPL1rCnxMIfWVo7UpW
	AfF6EojHmTa1C4RL22jVWCHdYKTeyx2Fa8jmq/gDCw9bzOcxfhkA5UINeT21DHor
	Uf2+fgyZKGPUfhZ2UfG5TFVWW238wD+/dZkcb9KI0pn04DS/ltPruUzKISVPpsCV
	impAfWManfWx/b05Hw4rVMHDp1Ex1+0+PulpMVmFoAvPOF/riAcRPTcLqxpWf0Ov
	8s08V1CRJsvfIyPaSF4lo4cxoZbSOsN0M4sJmAys63aLoa1N3KEc2qDNFpaQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797804717; x=1797891117; bh=FAMJiKMiyFx/Mzjb3vsOm/o3D1tosDxUy6I
	FcdhnR5A=; b=h/4nroFwGFGX0iQ1Yn2/SJIwgoFjpLp0SfJeLnBrzjIv/Q6ey7y
	GcjmAEthsaTPv20Cn0YeekJ+VDuofN8lysCQuaXoRh/w4515j3v1IrUkHN3SFhd/
	LV0f4MIYu3lluaW5GNMv/gWjN8hjTV5CFsxgUSSPinsCNkpd3wKI0zzq9EiWJ582
	XTwOql2zf2b3eiUCQBk7ycTF6v11ojErW92MLwGLo+a3Q7KvwY64RN86QQZjmcA5
	GwVOUL+qPTQ2MWgnCGfI8Odd36LEshXh1Une4E7PfpGnGC/ni7hG/P8/LadOH9mZ
	pOuP+zTxhNGvBudllqP+siadXnyFNw1nxDQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797804717; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:nz6ogkirBqzrUuXO8Fi3wEEyekc/ANAKr+lAwFQ+ORD1jKk
	/NF4VjmVeivssF6w7FBSbo0I1g3jxffqyP/wrGUZAfsfK6NgG1r/EI7snHJEF9ge
	YRNUs6BZuyG7Gb1uSGvsC3bEaPEtOGg9kukh1MNClM3j4NryB1xEJnRs5u6e83Uu
	usUdvMy7FdkMYartJxxkJ4yhFWpZWfzAOJTIODpth2HXK7kw+ViP7deiZgvCVrYG
	uKmdKM2VhTjNwf6VFqCvxlwkvehd9DRaxggl86DXJumEsxuQVhnrXH7X1ikYPpdI
	dFjZt9W2zdZIulI8Re9FuUCboVbpaDo1/dPQk7w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:LBvwyxJ5e0CxN7Y4V1oywD52Eql9STZH5wwhAS2zgOE=:Nk2CJGiQyPyVSvkh5LWRB0gkLpExe7h8fXjCuc+tGdM=;
X-ME-Sender: <xms:rVIoa2phmr9Jp5Dejx74PDFgMMfjBpD9RfUp7YQxd2szZLDBiLWezQ>
    <xme:rVIoa4X3afmhf_ZMgqgnPZFC5gT4q_LxiyrFonzf2RhdxRHNxEhTyVgOfAqxor9E7
    j9DfOo5eYLGVuuasGIdF1A0mEE05FOp0Gyx7xkSw7ieyS-f8HIILw>
X-ME-Received: <xmr:rVIoa1A83zPSWzJSMNeuJvM2bnNWWlf9JUc3UP5S0jIgTyUYTVRuWBtXUUXaTO0ZDnSjTicH9CiUv7rU8L2Hgb7k21XZv_yHfQ>
X-ME-Proxy-Cause: dmFkZTEnmhN+U9s1aU9SlHeQ6KRPiCWhr60JY0gUpkTgg9eHVW+tNDxvF/mDOqJ0GE2ow5
    o3HOH2vsEVaqJ4HKxx/5d4ej0ePUsCslOaReRGH9R+LRri//DYxyvA58xg7KIQoI1/0dVj
    BTIVbrUPK7PfQQRadEGpE15l4ukzYU5I+x2ITTUBw2vwD9T40mPME+Iv8Dg9bzaDiT9kjI
    NMuT4/Zb/E7+0ZIDwFm5rVPWaEh4mDd+ezTUwxZRa8dUbB/dVLUACKINK1guKKc5KeNXp6
    2J8N5AvZlY8dyFHPwIDJkXtougdbiXb/zwgsbvLvvwQBlY6o5JRd4q1XKzaDRVhh7r7OaC
    A4Q9n+vB4NDIhWq2zlUG6zxqumufxgTRV4lcKpC6bIMS9V5VM8+8YFkWopKp59c1OwB7i8
    mzTf59I1mAhvDdhtlAKS6MH+Q5nbvEAzUTAWkB9BOi43wWSEkLhPU7mctca+XMAq6LFN9x
    TYJMRl4xfRKqHKYmvrwbf3DE9J2fBv2KpyLe4JOrBARK84ls18N3lBe8iXWJS/kamkXoWa
    SV+2IxFcZ7cpPt65ZuDc/VO09BbH8kNYTIRAELR8JhRtCzcw8NYIVyv2h6udVmftwGPJjk
    hI3OWWiwFZeL4UjtjC7HsVVqsDnwW2AqCR+5ws6JTEWVqWqXLezhzsnhfTDw
X-ME-Proxy: <xmx:rVIoa8396YMGEI7nnEtDvXjC3N0LfEVsGE2wKZWGuYqJgKWqd_MzJw>
    <xmx:rVIoa30NGYprwsEUZ8hEViYFmRdSn6N6GyZGW_WVgTQ5ruXngmX9Nw>
    <xmx:rVIoaxArNbNxoRoTJfk_qIQ6XlRFMfCs6FhviY4mSvN_WuKu04FDeg>
    <xmx:rVIoa24sHLNLatnwvRXV0xrTagX8Js9ax5deeY0rMc41m-mLQy8Yhg>
    <xmx:rVIoaz6x6fT8CcB_sZdndcsWgyPFCWKfPlMvGoNh6c_YZhaMsqfn3i1L>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 17:11:56 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "brian m. carlson" <sandals@crustytoothpaste.net>
Cc: <git@vger.kernel.org>,  Elijah Newren <newren@gmail.com>,  Jeff King
 <peff@peff.net>,  Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [PATCH v2 0/7] Git 3.0: restrict hex object IDs to lowercase only
In-Reply-To: <xmqq7bivmwct.fsf@gitster.g> (Junio C. Hamano's message of "Mon,
	02 Nov 2026 01:11:14 -0800")
References: <20260729233215.398654-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-1-sandals@crustytoothpaste.net>
	<xmqq7bivmwct.fsf@gitster.g>
Date: Mon, 21 Dec 2026 07:11:55 +0900
Message-ID: <xmqq5wwnwqj8.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> "brian m. carlson" <sandals@crustytoothpaste.net> writes:
>
>> As far as I can tell, Git has always emitted hex object IDs in
>> lowercase, but our object ID parser accepts both uppercase and
>> lowercase.  This leads to much software relying on hex object IDs being
>> broken because it doesn't handle uppercase object IDs and this can even
>> lead to security problems when people assume that an object ID has a
>> unique hex form.
>
> As far as I can recall, this had quite a lot of discussion during v1
> (or was it RFC?) but nobody seems to have been reacted to this
> round.  Can anybody give it an eyeball (or two) and tell us that the
> iteration now is in line with what was discussed during the review
> of the previous round, so that we can mark it for 'next'?

So I did re-read these patches and found some nits.  Except for [PATCH
4/7] that forgets to turn a few _MIXED to _OID, they are all minor.
Even though the same person reading the same thing twice does not add
much review coverage, after 6 weeks the memory from my previous review
has mostly expired, so it would be better than nothing.

Not that the implementation and its explanation were the harder part,
but the decision to take the flak for potential breakage of existing
projects that have been using some hand-crafted tools that record
textual object names in uppercase hex was.  So I'll make an executive
decree and declare that this new and retroactive restriction is what we
want to do and any such project needs to rewrite their history, once
this gets into a mergeable shape.

Now that I mention it, do we even have such a tool?  'fast-export' piped
to 'fast-import' may not cut it, as the referring object changes its
object name once the uppercase hex in the textual reference in it (e.g.,
"object" in an annotated tag that refers to another object, or "tree" in
a commit that refers to its tree) is normalized to lowercase hex, and
the code may not be anticipating such a change.
