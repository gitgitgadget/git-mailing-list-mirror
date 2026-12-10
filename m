Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796890085;
	b=u+jHwSjQP06xib5h+dvTvuT+kO0to8I4lXNkNRqWDJ6XzG+QM2XfN69/AaDxnQHMi2Iv
	 Cmbw6eZUl/UXKA1gGqyPJWA0zvltCZDhrvt712ak64ZtqgzZxpNDk49wexRme7pUD5PQu
	 zvtnk5b5wUWfgxTJrz5/kKcaCtb33KAYh2PlTrpbaJnIJU5k6lrqDaA1nB398CLQXhJsu
	 vfFPYV4e0ZvOdIFJaTk/GcJtDWLtBAvwN1JjrjluMDI9HtBrkE4XjtDwtdxLBB4Gz0ITv
	 olkkG/g75scj4NhuOw4JjW28Ik2KtNJuInS6Xy4IERTLTg9f8M/WKUOP/v2N5j4tGAA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796890085;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ShDhYkZyZNsF8cKXguxifDzkj+rZcxsT5gAoj/kHtV4=;
	b=l1Pw6yIr2ioLkhpY6rYnY0qTaaZpAuEEX+FH2+UbH6y/xNXRqAmtiNA88TGgOBnt5NpE
	 QVH7fveww4vAW6BQd4JEIz/uWIR4XTHzMFJBKklQDxuE2QUdonP4OAWGUzkTtdOSk8MSj
	 5lq5OyLk7BN1pcvPMSSk8u/D5a6dJNj0nluO8srm32sL0lXKuuorQZqnjUZ2tUiu6oFr3
	 0EFj+O//49y5w4Ke3XEpyykj0ZD7U0Hx7qIxzF2RpvNe+J/jNLP2MPo2fjzU1ObIS3SIN
	 OxKtX7d7W3GMG8okD1GEtq6JXR/oU442WW9fqwIMkIs/LgEPQ8Byv05BTidhOGyh4Dg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fpTv7PwT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=auzKkPwx;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1BA76606A327
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 08:08:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1BA76606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fpTv7PwT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=auzKkPwx
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 5B2A81D002FD
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 03:08:04 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 03:08:04 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796890083; x=1796976483; bh=ShDhYkZyZN
	sF8cKXguxifDzkj+rZcxsT5gAoj/kHtV4=; b=fpTv7PwTmq+qR4Dja4By098Y16
	9uTwsa/4FI/GFROZi4Ld5EnS3pZKkcN9GAUHSbWicH3mHsEfllWi100/0vV1Ngjq
	uirnD35eN/mzqcl44jwOvboyZcYTrOohcB04j7lnoG7svVL3UsnN6dKWAS0VVp4V
	C347bM8occB5n/swm2FLD5HInlYQ1SE49dnMqu4sh3Jv3o4S7Pq8zg8g7/X26Vvn
	Ic2l2/LoRa6JkOFYTHnUTrsp7AqHku6WzS1kFzDDAaiSl6u3gKYoxu7hjxYr1Map
	IzFa/mJYnCMLIblKxFUA9ZCcaF1CSVERQ3sa9fnK7JSQm0TKMSc3sX14ZgUw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796890083; x=1796976483; bh=ShDhYkZyZNsF8cKXguxifDzkj+rZcxsT5gA
	oj/kHtV4=; b=auzKkPwxpSMMiH7GTknEM4liLhVfKapcuoHRYDEmJYyouTtHpsc
	AJiLUIj8FKpL7c5apnvYt7JU05rFFhMKDOpNkETUvE2J6dxJePjcWVGp3KZtxsDF
	ap5svNtWZI7xKSovZapXamgb4MDmBkovLN9tmymzIIJXNG8ey1oqEsG2w8BkHT8Y
	IPcEsQguWuD/pE9HNUghQbx/ih6wtI/eJS4HImBkKcel64+Y4k8iNOjIff0G7URp
	jKlqSfR6CJ7XjvY1XOMDl9n4eXhHPCMraXIYx9ALLPtRIoVF5IsZwSICEcnqMFJu
	XE974oEYcs3mO40ql9v8SQlQ7kK6d1UpwKQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796890083; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:IX7ee8ik3JShaj3vJQRLi3rK4Jm/er5CldnZ5qYxuPddgQa
	lGsIkS38JdzJ9G5gJAjEvaBylu+9xGfOFtOJOXy43JRbcdDQ+v++12rUa8NiZn7Q
	76w9WFIJ04Fwc93YqiuwUUAXw+XWSsuavQSqt8/IbDzmZz71HJyZ876QVTp8Pmlx
	poJadkg1NImW5lSblreYUk8KF2vV/eKRnVPptNe7M1A7fogUM2iNPkzjPKdgWRum
	qvIK4H/Qm5QVPEjBz7k1JaOEgpAlvAw6VdiiD4s+lFsrmK0gtLrB9YDVOTLxBp5u
	FaT3HIvpIXmhFD+meHaA5kjeHjC/LUwvhcddiaQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:eoqW8qythpkW5LQDA0f57rnQAESzhSGC5K+cuZjzC3Q=:jTYbgm9s+a44yVbGksA1TDwOaS9Bur9kUJaPW2j0834=;
X-ME-Sender: <xms:410aa6DFNE_ViqCZ-brdrN0-hzOD165meVcyM_CzH3yfe_vYPBC9Xw>
    <xme:410aazng7qC2M-0WU_LJXLwFC-HObiWoeNiCIbi2wE5i6rnSg2Zodty1FA6kc384m
    oVcCdFS1bmtIAgYDSl2eyrp87r1MgRz0ai2wz4558T3L_yVg2gX>
X-ME-Received: <xmr:410aazxsQdkA2X3Ez9OZ8ZRusJAGbqIXGNRjqjCJIIutGSyEWfb__-nDPlvrkgrY5nfyRMesqEYZpioy0z0a_SFCUO9BnzJUAVks>
X-ME-Proxy-Cause: dmFkZTGRIhkjcnplTJ7I7QkifGK8Z5jjSCDJeYpKGHMYmrxU8Qq2eQYvhNTW6ZlTXK28LJ
    1xvwFPSOClWQkrC4sBKK5R6J/4oe8Y8Lqs+oVZ5PCQwcWp8gEu9XIP+r4+X4GTHy936tWy
    zNpd66dSuSrUECb2eA/G7INk5W9gCyd8XtqDqk9pnOw6USD3KXB3MtpApuJXXnzveYh0EW
    b+3OQuups8+k9ZTRH5hGe0qFjwTqU7uEz52iPNZF8QJoVAcHmGhNszOyxZqB2QWH2am4Cs
    lsANxjBipukFkd4SjG/pCHYML6WxRoLwPzcNzv5EWOR6/225mYuPwyri4MCpFoOP2wBpUm
    gOzy92PG/dXtAqLt/9ZnDO4XPlrI7a8xxjHuIM5GarC88U6tdL6SXUTRbNbglsK2xXZMUo
    hL5JgGtIn47fVMTy533m4j5FyRMVG8rHsRH6VL20mKUxcd80cayRQ/hwI4aGpX5kplo8aF
    OWTPy2dJWH0OjCGRvIoLIrJ4zU78CpgmSajR46uZk9ok1dNh5syX9Kx+Jq4myFMQebndgr
    N354lO/rGe/gEZ9WgRYAVDsbc0xni7YF0ou0dJRWVC/dvGZfFp6esLxCrrdyyjf5o+le1H
    NhIjasKMvhWdxxff7HG/eARg6QKnsKx217pqqeDvtn3ssJsGNlMFUpg/4vzQ
X-ME-Proxy: <xmx:410aa1QbUowi7S14yEkbCySQYt8ay6niZMuSAzfW8fR6r4mBifJekA>
    <xmx:410aaz-pMbXbzHpKzkGwbpF_gEe7P5QUVVGiAZDWTsl2ijTcdBivgw>
    <xmx:410aa7un_0yxj4YTmltK_Q0Gr8Tk6ICKHn86GE3UkNUUbaArJXn-0g>
    <xmx:410aazO9s8bVCpS_4C3lxn99IqQIawJChG69uht9gOQh6X38Kouclw>
    <xmx:410aa1oig6Op5cSWqY8RKddGhGs41_N1Y0jG5kDDvNiGQZxqkAvKW-iV>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 03:08:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Beat Bolli" <dev+git@drbeat.li>,  "Matt Hunter" <m@lfurio.us>
Cc: <git@vger.kernel.org>,  "Patrick Steinhardt" <ps@pks.im>,  "brian m.
 carlson" <sandals@crustytoothpaste.net>,  "Xiangfei Ding"
 <xfding@google.com>,  "Aniket Gupta" <aniketgupta3001@gmail.com>
Subject: Re: What's cooking in git.git (Nov 2026, #11)
In-Reply-To: <DN8BIR6THJMF.362GHKQUV0ZTA@lfurio.us> (Matt Hunter's message of
	"Mon, 30 Nov 2026 01:06:15 -0500")
References: <xmqqfqwjcly1.fsf@gitster.g>
	<DN8BIR6THJMF.362GHKQUV0ZTA@lfurio.us>
Date: Thu, 10 Dec 2026 17:08:01 +0900
Message-ID: <xmqq7bhhmuce.fsf@gitster.g>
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

"Matt Hunter" <m@lfurio.us> writes:

> On Sun Nov 29, 2026 at 5:27 PM EST, Junio C Hamano wrote:
>>
>> * bb/imap-send-openssl-set-verify (2026-10-17) 3 commits
>>  - imap-send: prepare for OpenSSL 4.0
>>  - imap-send: let OpenSSL do the hostname verification
>>  - imap-send: use the recommended TLS_method()
>>
>>  imap-send used to use hand coded peer hostname verification,
>>  which has been replaced with the native API OpenSSL offered since
>>  version 1.1.0.
>>
>>  Waiting for response for too long, stalled.
>>  cf. <CABtdbsnrQ61eJv4GhawiFSHkN01tJhV5tYj8MNQT8F3zf3PgYw@mail.gmail.com>
>>  cf. <atW7CLcWmKRk4sMv@pks.im>
>>  cf. <atW7DJZwHYK_hABy@pks.im>
>>  cf. <atW7EcdjIEodXMD3@pks.im>
>>  source: <20261017100956.529225-1-dev+git@drbeat.li>
>
> Is there any progress on this topic?
>
> Regarding OpenSSL releases, I've recently found my machine upgraded to
> version 4.1.0 and am facing function deprecation warnings when bulding
> Git - so, 'make DEVELOPER=1' results in errors.  I doubt I'm alone here.
>
> I started to prepare a patch, what was essentially a copy of patch 1/3
> from v1 of this topic (imap-send: prepare for OpenSSL 4.1), but held it
> back once I noticed this topic on seen.

Thanks for pinging and reporting your current status.  If the original
author lost interest or got busy or otherwise unable to continue, it
would be nice if you can take it over.

