Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796790368;
	b=MSaeMrZAlbqLB6MTbJPl7pomtiukFvAezeCdmaKTRfp5VkY2DH9Nj+FyaBBkG8ZJ+Utg
	 VG/X4CODK1J73Jr1pjm9LnB1o35cRSEE+y2t65iSggIzORn/QchEuIvT0jVilkK+l53fJ
	 KmcCgAcug31HpwBpbeMyxHGonCtyZMBnQZPofOXd3RmoaNSWJG/D5rJKq7wKkiIyaBLlS
	 grZ6tj5N55WSVhzW+aRCSok0UrBndzb8R1yypbflIGe8m110xb2c13vO/2nHK9G7nYz/d
	 SnxBRBCx28JOChGoc6hM8qkLosbWXY8hg3i6SqGzJLTPwIo9zafzOeDiL5jyojKo0mQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796790368;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=kwf6u/r0WnASvixzXvVXNAMbYcz8u0zx23C8YRVJoqM=;
	b=DxKVkjmdLjFiYKE2KLsfnPLklxY6xG7Hi02P5njvEwmAI48qJax6BcsweK/S9I7DP9vW
	 uB8+BAElC7tLLA3hqJ1wTT5AzQ7oBYITOpMFidc0FIeq5ZweGHPb+MRilaa5QLZT6YuEl
	 XmOPENoNXOGUettxpSZ8K0bfKwR0ySWEZuY89avFxiO8aIMB8lJYfxqCdfjoPf/C+nPFa
	 Ee9w6J1INJc1vp5oakUmrAS/V3JoDIH8OmRkuV0Q/u5T4QyzXZUzBf5CCF0FNtuo27Vvf
	 FnGgMIvf7Y8CvmfHrPKtJ0ha3DLFG3L8r8RYpzOgmIGfOActwH/Oj6fBNX4daSZMR6g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mx9XVrDy;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WFmpr0Vt;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6A40F606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:26:07 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6A40F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=mx9XVrDy;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WFmpr0Vt
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 35A28EC01B7
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 23:26:06 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 08 Dec 2026 23:26:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796790366; x=1796876766; bh=kwf6u/r0Wn
	ASvixzXvVXNAMbYcz8u0zx23C8YRVJoqM=; b=mx9XVrDyMJFI6Zy0dLdyg5fGt3
	/iCiPHSRngpem8pnvpCxNyjxJ2MC2uRFf4IYmAX+zH+VB38IgP/ZTlhGR8S6EJx3
	VvbbMj4JhQ+5K9S6rQplpXjwexihUhzZ0pEEhZeQ9Yi5wbJqZ3nVZYETWcO2Obhy
	Vc3OuDg80jTbcKnTQEK3G4JdCOIceJVrqEBRwVKCQdOsBsYPKF3Jbofsz1sb9lhu
	ztmrKbHCfIlZbcXKvYpAMW9raOkAVbtdDNWey8uaLRXbx0EXr+36Pt35lwLsj2Ye
	Dek8wwTf5nSG7UoBiWmMOHISedszVGRrv6MKvj6FSimQJjjDHMDTXDtWlh+Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796790366; x=1796876766; bh=kwf6u/r0WnASvixzXvVXNAMbYcz8u0zx23C
	8YRVJoqM=; b=WFmpr0VtbE894Qsz+95qUjOzl1EHkXftBZMucSkOYdxo+lFW3rv
	wr9ZCY4vudN0QfsiXrCeJBh4IIRVrYd3oUlOv3XV0pY8fiyEC9rhvlptVUJbdzXD
	Lgnb5IRkBchatM0IHFm5dpAMJaxCrntzIO3MTllfgJs69+exlCPMAIK2jK5uYSGp
	jtDgAZsDwc+wYrhpMnPOsVXa+I3kJYdwn1gAvrV6VIf6Zp4YQMfZ+1DJkGmkxj7q
	dNj0SQpl1Txsc8DTMQYJ2feyC3rL5oSA7dyh4317txTJhj4cyJjPeOaXtM4+NZnK
	RdYwKRnLAiuTKbd0/lnP+A0iGW6CxUikj+w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796790366; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UAZ17NENYQA+Vqr5LMno0bzBK30FWjUeIEp0HSrvWlyKnMX
	zRaLQ4EEIO8kcTKme3fYDwfNwu85z+8XXwCnNqOFpgNuvmIafftgiH+mblBr+GkI
	fyLICAnty+llYAkA43Ik3NzZGuQItJln8cfzz6cO4lUnJUmBmyaqp+O8CNUVLCi9
	DWBMQ7anb40xxxGAPAtfN/e0xkZg3wTkTk8q8SK6UstUNEY0Zx/JBt4aJpHYlrNZ
	HhOnq0PBVFBuR23zOzuIYE88hmp1CJRNFy0Mo35PEhGwTWuLwUmZ8dyHE8RtM/GW
	ux9jLRYRMyCZw2kmS4PiLn9pJ5NAon1Z+K9j4wQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FXEouP4HCFvDoKhUuqb8uC+ErXJwotfS9uHhw76bLfY=:E7LRG826jpmdUpsXHAFkr/8Y+LpaHxhc9N5J0Ojdro4=;
X-ME-Sender: <xms:XtgYa4roKFNLs-lkaufOeSBcciGKC1XLXi5wlnVLXDhVQWxton0fgg>
    <xme:XtgYa1q_vZeao2SN9bVXhRC8oWqdIv62pTWhMsRkjviDfQr0bIHfHPHITqpa3XmSj
    FHD1juXzUX3lEALgHrrHTPo2M5hPRk9070mPJjV-eEBypV_Jn2KBWU>
X-ME-Received: <xmr:XtgYayNjl_b2so_JnB_kiipVdWJP1Z600wwzMsK5Ar36EClw3ci43w7sShKHE3rMMoIsFc8l_euMmVDSdXuec7x3cSRXahORQgyF>
X-ME-Proxy-Cause: dmFkZTEeiSJ3PLJrVqrXaIrRmNme4BS4G3ZJ67mN337rP339vFOZ1AQl4BC4yfh+R1XWBF
    raWqvwLSbCucAqc5x/16Gjo6xfRN1Fy5RI1e60uLXtrMO21tuy7k/4T6ooyZFRU/qVp4tc
    2drRgzFH1b3VE9lN6a7I9LSj+JlgwckgT2Q+phctiWtyehnxzUzsg59XF3e71NqCs2YBC3
    xbV+eknT7SZvAMXcfjjbmmaYceY1tSvnDe31390fLaaXiChAJ3TgZu0HZ1is+5PCEvWNI/
    SyExJxDHMltj69nm9MR8Ft0fDm4nMsx0nD/c0Gb3eJ2EQxUQzGM93bzxJ5BTrUWo7ByKW5
    eolVL4oy70r2vzYrlDbnKr7yTctxbN68c03ZZzcI5QihyeQHenK1svizEzl4ye6SNP5wDf
    J/K9+lhWS8K6n2rqGM5RZ8OaGr+ehqvgBNmtP97u+k3NFir6kfmiznrAjNf3eU3tErmVtu
    PFDhgANZyZ+GlzRJul64Ys9NSQFROdS24hdvZd8A/hry15Nlw1Qgo0dKMmI1VvF2P5QACY
    yNzS2cm7Z0I4yr0FJFZab921mpgeeTUBFDMqWzkwpLjhCvtM30DwZ9rP6/T4KqKQfSKhkz
    4zufIy9EtOe+4VaBAVLJgjSzgrdM2Hp4gDW4H2tH4WfU1yg2hyl+ZQ5yE4WQ
X-ME-Proxy: <xmx:XtgYa-y16phK6Y1HU8fLQU6YoM0j4QzuPWFRzAMnYnI5F1Pjp1n8tA>
    <xmx:XtgYazuzMgbfMz-9tOU28evqJS8uiO0Er9xQ18lx66RVUg2RWZAfcg>
    <xmx:XtgYa_6fl-Oj2vWiUy9J08Y9kmeSpzYU_FX_hGxE64OU9gYofXgAJQ>
    <xmx:XtgYa6RmYGu19Ah4BzixP2V-ZdjGA19GO1Fq2VszRxPJIWAvj_q7VQ>
    <xmx:XtgYa7YCFJYkIImlItEp-uP_9zaybHSm7va8rDyE5JDivJi5HwkG3nWd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 8 Dec 2026 23:26:05 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Aman Ganapathy <amanganapathy@gmail.com>,  git@vger.kernel.org
Subject: Re: [PATCH v3 3/3] refs/files: sync symbolic refs to disk
In-Reply-To: <axemx0cfoErGhqNV@pks.im> (Patrick Steinhardt's message of "Tue,
	8 Dec 2026 07:42:15 +0100")
References: <20261207050325.23756-1-amanganapathy@gmail.com>
	<20261207180319.75257-1-amanganapathy@gmail.com>
	<20261207180319.75257-4-amanganapathy@gmail.com>
	<axemx0cfoErGhqNV@pks.im>
Date: Wed, 09 Dec 2026 13:26:04 +0900
Message-ID: <xmqqwlpjulk3.fsf@gitster.g>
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

>>  static int create_symref_lock(struct ref_lock *lock, const char *target,
>>  			      struct strbuf *err)
>>  {
>> -	if (!fdopen_lock_file(&lock->lk, "w")) {
>> +	FILE *fp = fdopen_lock_file(&lock->lk, "w");
>> ...
>> -	if (fprintf(get_lock_file_fp(&lock->lk), "ref: %s\n", target) < 0) {
>> +	if (fprintf(fp, "ref: %s\n", target) < 0 ||
>> +	    fflush(fp) ||
>> +	    fsync_component(FSYNC_COMPONENT_REFERENCE, fileno(fp)) < 0) {
>>  		strbuf_addf(err, "unable to write to %s: %s",
>>  			     get_lock_file_path(&lock->lk), strerror(errno));
>>  		return -1;
>
> Okay, this now uses fileno(3p) instead of asking the lock for the file
> descriptor. I'm quite indifferent whether we retrieve it from the file
> stream or from the lock, either work just fine.

Yup, either is fine, but when you have a type that is everybody familiar
with like FILE, it is more likely to be understandable by readers.  Even
if they are not yet familiar with our own API, they would have heard of
<stdio.h>.

