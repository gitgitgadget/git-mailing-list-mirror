Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797464992;
	b=EnBxQ8gdbGCpn+OqGA8di0q9Lm+dlhmDo2hdEQWH7INZsGXW8HVL9m6HZNFL/cEu5IO4
	 bTyHb+aHJMlZIl0meZSJn2uhzJXGJjpEJKDsqXZNSbgIKF7DqRE447JifLKYQzHAfx0RX
	 s3/OZip2IW5jGQQ4YtR/ogjbMortE4anGQvw3Eq5TkWbp/hvld+yYUowDYeou/2QzH5O0
	 y9Tqi+SJs/KO/ujnVyhmYquwZCvYLYd3JrrMzTybeqJM055uq45jEXZne+BfyC8n2pJQy
	 Hj+YsQjwrtgbRbxT+Vzy3biNw58LGZoqMjGT49nkxfVgLmN+H3g8FNppc314VIHlW6g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797464992;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=LmQhoEdq3qafAtzl+YBBs+gJHFlk6FI1MlTvgkfLN4M=;
	b=I+lt1G93aXFU6EUpI6TA832t5/UVp+j8Y4PPS0WS295bkf/8M7hYxyaxc+sYlA9NYMZp
	 bNdbY1AoE/gQ++OwviM5NWfz7gMXEL7dyXdXN3DZ907+QoEQnca7S6Emgp2cn6PcRbMPd
	 gE1uEDtnd5r9+iCHqDABcNiJB1ELS6GCLkOvYEODVdW6C+JKck4d8W4Tl6rBXYldVfN+a
	 1NyYBG4/KF7bZPIcF6n/Exw7x0JzvQwHnBSMSYhLURqIH9oU9uzvemaTSgb7vPe5119v6
	 2UT6qVZ2YXUGD6e7Y5KggIub9/3BkAtVUt6kEbXndbASRsYROMWA5HU29Fep/VuPM6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=lb1lYJ5o;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=n+phhoD8;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 24329606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 23:49:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 24329606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=lb1lYJ5o;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=n+phhoD8
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 540037A00E9
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 18:49:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Wed, 16 Dec 2026 18:49:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797464990; x=1797551390; bh=LmQhoEdq3q
	afAtzl+YBBs+gJHFlk6FI1MlTvgkfLN4M=; b=lb1lYJ5oAcdWTQlBzIZ5WPwFMO
	YGIhgmivYIMrwt/yUEUBW4PQAihec7OOGRjriWxHDrxEhPWH5mOCsrnZxJAvfgU5
	liCxZFFlKsY/A1c9mFrYQiF4lbJDYBvdfDVHbGuaMLUrm/2iam/R/UrYLX5M1J+n
	mYB/vh0X4TaxH1aEbP26LcnxKsODMhuQ3uWEOq9mzGMNsYIffLRaNlV0OsMmJOSR
	lK9Cpm8Q/4x77s74a5alxetdMMQVOWG6O8D+m2mLfpk6v8l4CFvC1SJpfBz3pR43
	1jkNXQyaUWNitITBy+lxOjrJBKGUj9sHSlTqiNF5w67u4AzyTLaqtgdM7nkQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797464990; x=1797551390; bh=LmQhoEdq3qafAtzl+YBBs+gJHFlk6FI1MlT
	vgkfLN4M=; b=n+phhoD8M1tGKET/YxPt47ZsRM+v6uDVAgdsfc3kxf4YeXYfU6L
	NoQGL+n2peqVYtU/cwzulTeq1WyyZJeJ3CDPK81B62tP5LXcLQaF6Z5Z/sRFHnmO
	rFVYnYDv8b9oCCieB4ton+9QT4x7Cu871O/2kQ6upUxx/vDYp9xf0NohiFY0OnQO
	Jy2k4fckr32tyvvEa95xd+oIhUUgbTuYTWROqV4IQSgL87998/8kIv13yA5NApIp
	bY2zRxgWx4r8Tr5FAIHYiMvPHTjhznwvCHHUoKDh4lVxoQUlabsh99jTadOEmR+j
	FbVi6+5G3MQbwmnkqEG/B4ldzmmMx83GDuw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797464990; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DYI9gt/WimV/480shPuMI8hBCbt0+0SFk9rlLWeZ+E7TohR
	22mHa35ENyB/Zy71bpiblDp3xTuXEmCLwKaQmIg6xVY3ULCx9nT3pUEm6XN/we23
	ZqUFQks40DQN3SYol7tB4J1DuDee3PsoijbhfPwoYVFMDd8azLRRdNELg4vymUr0
	pWlappuKRIAeObD0bUOlhGVa8us5fR4lol4GAUDLUHT3zWTlBrRl07wT//oBqPfm
	jb1gQKciQW7JhHPTEtG611YWJPRyeG6kzwdcB7y/QtSWUv0p8J88fgLOpU8SlerL
	REyHBl8Y5sB5OBXQ5Cp7No8JeybYHJeHAG6qikQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ecsBPkbHTMLa1pVX+erWFDxnyVO+cCA+M5V/Rsg/WaA=:rLQJHt5NZN+u2ZGdI0oAyRCv2WmvkJ0MbHPaSlnGr6o=;
X-ME-Sender: <xms:niMja4HhExYal2JMr90938fYW-4SL0msZf-1Ak-UZRGQjTHJadYPPw>
    <xme:niMja4PQKR8x7KFL8rz6qlARloHbakxcX-_LhVLn9dU0Iv5Uut0i6AQKP46OGYQBl
    to4CdgtXoP3w-R90PSP6p4GW6AZLXxIcoDTDXakyD46OM9seaSGGlE>
X-ME-Received: <xmr:niMja6cM-ks4H9Y3L1spBp8kIiN4QGyuI5w6ztdPDg4oIxt9KrksI5KM5ewVRXVI_uAYlWPJWd--iAGkFZJ3EI9kjKC5hECz8A>
X-ME-Proxy-Cause: dmFkZTEFnrLUF+QHuLPASMZHNoBmYXgcA8xtTfvVQ8pUQ8y8YjYB/C+zRDNybRiRz3mfWE
    19Mm5PJZR2aYfTWWuKpukWLfzDC/lYY6UAm14Hn+w1QOcvMP4jGsynYlCsvi0C2X8rZ1wc
    jKNy/Sj1LdTMQCNUPsKfsB3IE1j+Ns23GTww0p7H0YdBtOM0To4YzziIQ6BbuIQQVqA6it
    k3bPsqbG6qXL8vvqiOEMO8sDfVwiTil+xEaZbyRWR11Wt2Bhj80QOlAfrQ69Hr7PRur6zp
    jjmUIlL5gWMSMrJnuf09xn9Wbn9EVjR7WcGojgBzxlCPCNx8OZARyWcgUbGz9LwR3WtZJo
    aCZJSTKOA6Stc22YUka8nVHMJ1UshthWmXe5bKwODZnrCGHMSmMZTDhURVtz90ELq8Vzs8
    E/hADz4EvIUKBrYx1mRQrfjowovQLE2+ELVxmdTln/uzlu4PlWXtAaAdKuRNh7moTvzOO6
    1fpe01e9SvsZ9azSIqA/IBbLrq/gTZEswwg2glWfvh1Fw0avwnIVlQ7IcE2zgO+HcKglzi
    q6ulnzTUkPOuBcRSbDPajYA/mnwfJV2h2jfwgQIt5hrXJ3eTyugKWAgrTLxDYc3jBlnkVQ
    I5vSalRMQuIc7D+fdQ4DaM1P8bg/PT4IRfXtApDjMdHAXGLmxcLwB8ry3Hpw
X-ME-Proxy: <xmx:niMja1uXagIz0145_MgBRmkjjrY0Ssvs7EpEoN91Y_yW06Mc71zFDQ>
    <xmx:niMja7nwV3KnBMAR3JkmZgRsOCyhehRm5c8OvXXc_44xJEV6CshFeA>
    <xmx:niMja3wOQA6fp4PdZm1SpyVM5_l9XsopmPzL2XTQnzEl25u8DLtXLA>
    <xmx:niMja9Pa0tbqoZu20GW6i0b-sAselPCPRhNEMrHiTZppsPqVjDdRlg>
    <xmx:niMja4kKVVCHw_UA-a5uFkjMOKZMHxlA86iFjdJL0jKZyBncB1KqRzOY>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 18:49:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Matthew John Cheetham <mjcheetham@outlook.com>
Cc: Matthew John Cheetham via GitGitGadget <gitgitgadget@gmail.com>,
  "git@vger.kernel.org" <git@vger.kernel.org>,  Johannes Schindelin
 <johannes.schindelin@gmx.de>
Subject: Re: [PATCH/RFC 0/3] safe.host: limit the hosts Git connects to
In-Reply-To: <VI0PR03MB1163473F612695606577F2B94C05E2@VI0PR03MB11634.eurprd03.prod.outlook.com>
	(Matthew John Cheetham's message of "Wed, 16 Dec 2026 13:04:17 +0000")
References: <pull.2329.git.1796901180.gitgitgadget@gmail.com>
	<xmqqzeu8e7ht.fsf@gitster.g>
	<VI0PR03MB1163473F612695606577F2B94C05E2@VI0PR03MB11634.eurprd03.prod.outlook.com>
Date: Thu, 17 Dec 2026 08:49:49 +0900
Message-ID: <xmqq33rwyeea.fsf@gitster.g>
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

Matthew John Cheetham <mjcheetham@outlook.com> writes:

> I should have separated two questions:
>
>    1. which repositories may be fetched, and
>    2. which hostnames Git's built-in transports may contact.
>
> This RFC series tries to address the latter.

Even if you did not say so, I understood the intent well.  And I already
said that #2 is not all that interesting.

Especially because #1 is a strict superset.  You do not give the
"repository" you are allowed to contact in an abstract way like "the
repository of the Git project".  Instead you say "either one of these
URLs".  The transports, hostnames, and on-host paths used are all
encoded in the URLs.

Thanks.
