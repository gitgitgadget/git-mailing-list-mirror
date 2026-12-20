Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797809287;
	b=OaSxJItyhToUMtXG7v/gTXRW5KptxJ56IyQWLunaArheqaSagnU+pPdc1mNV1mMu8Ex0
	 yCZXLGfmH/OsSbNWwtXrYYB9fHlhvUD9z+FLS1dJCQmt+ldJaHtPqkCcTGxALC1sY57fJ
	 n7KYdQB7jpuLQaPK/sEicw5bGJvpZAOKg6f81Kt6F0nvnb6GDqfymk8B+EZV6HMnjaqrv
	 qIKp1SR1Z9VnEBA6ig7OOOkdNzBdy+0xOKbFKaK0eO3Z+yvAdOonAmKc+j/Wis8WgXAXH
	 dNyqP1yp0a5KXldfzBoGHCczLnuNPpJd74iW+b4Pms4LvJKTCSoo/vw9RmhGwCmwYXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797809287;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=4d69m9ojzM6YII1YVjHAvejhreZR9S3UxIPlSh1+Ic4=;
	b=Bpj2KVS2ys8iy3NNGbakoQP75LOo11evn7086u9AsLaJlSXFiyQ2QldOwdQDhSCtzNdk
	 BsW2PopmrsxAmHKyzBDG6WmbNWoAWaOiUBwF7DoziZdW3i2c0IQPUTDArh8DtbZcNy3mL
	 XlZuzyo04FTqpatSzWtaZlGz7vMvGWP+m1AyMqpczOy3bTmPqYDl2KZMry0wxbbeLGoyi
	 v6IjAzpyrWzKBBd8H5AhQeQhVzeJqpmZZ+73s0ufSVIopzN+w6b9ITX7sMXChilbA/FM/
	 GKQF949Yw+63winbvG1YtuGq0hzPHBOd4VXs8kv3IsYeJ9lqXyf5w1QjzBD4Cu+5qNA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=U2SdwYcy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eOQJQMbF;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 79062606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 23:28:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 79062606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=U2SdwYcy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eOQJQMbF
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfhigh.stl.internal (Postfix) with ESMTP id BD9B17A012B
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 18:28:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Sun, 20 Dec 2026 18:28:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797809285; x=1797895685; bh=4d69m9ojzM
	6YII1YVjHAvejhreZR9S3UxIPlSh1+Ic4=; b=U2SdwYcyI+UpfaSI+8oPJsR+/M
	8K2KYQiy1kFmb77rKU6bK6QZSL1XJ+98efHTbRpTtXPwQSIppgRCm0fT7rehXA9V
	nkhH/3P5I9bT+kQKsukx8oR4H34iA/uXM06mW+3ulL5pOnKvoOD2+gLUgDX0TUyp
	7YqmvGK5YAG6XBbMDFgmTTMPYLmPJKdpguBt6hyAIA/EbAq9nigxXJc6lge9odTV
	ukpOin0sNtlxoWGWfCtLR/tnSCQKULPjbCrk3JWQJ3AOsJTc90Vqr4L5OvOC/GKw
	ofM5fB6SF34lEYXG7HXwxLE6qjyAN8NxPCEPpdtFEz/WLiEanzXXs/EerXqA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797809285; x=1797895685; bh=4d69m9ojzM6YII1YVjHAvejhreZR9S3UxIP
	lSh1+Ic4=; b=eOQJQMbFszoirNoz3wO5mQpe90l/S325aE80DZJJcRUbZHMrsy9
	vjjBWVotqXKu9YXKLuP2SAKT/V9Hnvh5b4NgHw0jU3nioyP2y3KH6FRV+NK3iSyB
	1ISJhxRpzFUmoO7iP8M/R5yo+Sc4oVhYKIKvQdk2ZAeEPNlieEV5M05BZAZhrSYu
	bDzef/y5b/D/C8zhoJwy/dhkLKXnARgxZFpDy4ItoB+5qFEbgKFYCrqPPMvqcb5U
	8TAH5R+bBzH5IvWOxdqi7A6oZ24C9BgCwXVioUFf733FoZopjdvoCGmgWtWLc3Zu
	4MeaYG6ZyJCYuzf00viJpG9VxlYbvPLrkTw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797809285; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZkY7zYv+KIZ7OamRdQMA8rWAqo3VNvw0o9/nUPv8/eEsY88
	Adt+JdbocAQNl2tk+aMFyYJSHemBpPueo1W5EX+Bv8MO2so/U746Ybyx5LUkaK6b
	Z6cU4RX/BDbrCz03wyJI7UcNa6FfcKSW1JqUxWV2FaEbVQHFg2fyBd+7juNOaZO8
	MyVaY/41An5Ftuq2AFDQ5ACtWZZPgWUPeZVLQ2PZojpMempbc9iZdfKgBjYTFTlz
	QdN2yxdc2ADpy7LQt6JTp0Xbge1JHU9NKiiOJ1ZLZCYLJ2m1nLOeWVspaexlK6gM
	fdhcQ0GgBboVVlT+VrDC72Tcak/qTmhrOcSLgsQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:OaXhCLrFkvIXdyZF+2XDfwGnTipYaOnqzUzaF/rGjRk=:U2Jp9ubPWT85r9yngeup0PY6xCi7wIrjSEvSoTYTxh8=;
X-ME-Sender: <xms:hWQoa8AYtGu2ZVgz0WFs4xs45xhIt5ImmT0toIo9TL3Znc7iEOZ2pw>
    <xme:hWQoa9kEVIkpKJjn9nxNZZoYaPTBSuFwYASVn76UhVggYA6eLAcCueAm6WP_pYDxt
    vANdB1av4bDhV8FSv2qKxRi7QmvWVhUyjDktRARmCVH8UZmd5hEkgE>
X-ME-Received: <xmr:hWQoa1zEuS6lVMIDb9bUG4F8sReZIoNRT1jbbf7LHvKX5thzW_M4qWNPKyfB-10zCMnmL0jfk3Z34DCE7TutKNVJNfcCkxiFXg>
X-ME-Proxy-Cause: dmFkZTEOBkqaSWBeMpTz/w1d7S45nmwO1AnbVqypUpAXNh0IyHGc/rnpOfTFkHVpuCSE6F
    AZTla9Pa2iR68XUwJW773LaJiQX8B38aF/KqxCIerbYjhaQ2MlXg+sY5YoECgCP1KBtkSQ
    mEllsld9ZzMICPZbPaWlxDSEQOZYde+Xq6Ge5vY/XYWZQwPAoBbQKwJ3C+N0Xn8/aHY8C2
    zbcf5YPggChAmet6Psir6STkl70zAxreLhkuHLNxG74YscM/2Knrga6FXKEG+bmN0ZLY7a
    KhJ5svTFISV0Gb/eFHMNl6PtknzxGonUqWXiTGoCZuwJvah8vasZWSb6rHXhBoEIEldcDo
    wy+nUXwBCJooQ5CG89AkONzP5DKaX/mTTK+P1onIK+yncARq+vpg0lKke1iREiNQPnpiK5
    /rsanM9YHmarDvJLFf4Y+GhmqG5FKVaQXHWDl9P4K9qAM1SsATBIV7cA3n7E79l5r7CxTt
    uwCKoWIGRMTos1jT3SzLimXVKMjJaSztFI+Tu9PsIKZgRv0NoWLdYapZD9c8pJeNTXRgbP
    00/JA6Xsfct2x1Th46+QRtKf8BCVThdCDUZq9XJ+TG5ctVtftHI3QMYdC5zc068UKNU2uS
    U6aTfzMX+XUIVCJuTuBqarCPNBJ+DtUh9nfvkHqYxAblG5KjfngtcVtZtNXg
X-ME-Proxy: <xmx:hWQoa_RgPA30h6UR_OX5KyjLncdm1ko84UtRa_pDUv1ciec9F8BpPA>
    <xmx:hWQoa18O_wKM19g6HHOjheaYyTMwYsuXJzRNf38eeashklvZ-_HdJw>
    <xmx:hWQoa1t2zu9_ftr6mqbqCnFvyUHjhw8QfNmfK8lt7B_pGZz1dV1NBw>
    <xmx:hWQoa1N35SEuQm90gzFgeD-hHbzioYx2_NjaD4SC8xN-fsEyDFgLMw>
    <xmx:hWQoa5v-Ny51rFHHH-5LJZFaxuY9zzVn2Mxs0ZryIrME7JF8cHoB3md3>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 18:28:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Phillip Wood <phillip.wood123@gmail.com>,  "D. Ben
 Knoble" <ben.knoble@gmail.com>,  Matt Hunter <m@lfurio.us>,  Kristoffer
 Haugsbakk <kristofferhaugsbakk@fastmail.com>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH v17 3/7] fetch: add remote.<name>.fetchRefmap
In-Reply-To: <937e756a39fdbb659c0e0f50d4b2f8f37c3a4543.1796046376.git.gitgitgadget@gmail.com>
	(Harald Nordgren via GitGitGadget's message of "Mon, 30 Nov 2026
	13:46:12 +0000")
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v17.git.git.1796046376.gitgitgadget@gmail.com>
	<937e756a39fdbb659c0e0f50d4b2f8f37c3a4543.1796046376.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 08:28:03 +0900
Message-ID: <xmqqwlp3v8fw.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Looking up the remote-tracking branch for a remote branch, as
> @{upstream} and "git branch --track" do, falls back to the refmap when
> remote.<name>.fetch has no match, so that these work for such
> branches too. A branch excluded by a negative refspec in
> remote.<name>.fetch stays excluded.

Updating remote_find_tracking() so @{upstream} and "git branch --track"
work with fetchRefmap-configured remotes is good, but there are some
places like "git remote" that also need to be updated.

> @@ -540,6 +542,12 @@ static int handle_config(const char *key, const char *value,
>  			return -1;
>  		refspec_append(&remote->fetch, v);
>  		free(v);
> +	} else if (!strcmp(subkey, "fetchrefmap")) {
> +		char *v;
> +		if (git_config_string(&v, key, value))
> +			return -1;
> +		refspec_append(&remote->refmap, v);
> +		free(v);

remote.<name>.fetchRefmap is parsed into the new '.refmap' member of
struct remote, while remote.<name>.fetch stays empty for a refmap-only
or destinationless remote (such as the "cabal" configuration in this
commit message, or "--limited-fetch" remotes in later patches).

But builtin/remote.c:mv() pays attention only to oldremote->fetch and
the .refmap is ignored, no?

Also builtin/remote.c:get_ref_states() (used by "git remote show <name>"
that consults the remote online) reads only states->remote->fetch and
not refmap.

While "git remote show -n <name>" calls append_ref_to_tracked_list()
which uses remote_find_tracking() and lists branches tracked through
fetchRefmap, online "git remote show <name>" reports none of them.  At
least mapping destinationless remote->fetch entries or tracked refs for
get_ref_states() may be worth considering, or noting the difference if
intended.
