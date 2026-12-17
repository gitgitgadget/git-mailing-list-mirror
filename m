Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797473112;
	b=bYzcx62/cBzs9MOm6J+DGRSilIQvuEun9AaEXsusKO3PrAS5QSbX7G6pxkspLyQAi+d7
	 LFBTBbJgBAU61eayg6EWFmYb2bbTOHrbz4awH6YO4DrCC0dDWg2U+644m4uh7UUJefXfN
	 PHjv9Zd7G+qur+6vVogI34IFwhUeFCPeDvJMIuHVvA+y0F1x8cygl3NLNR2nvFQF0dAdC
	 maEsDYmKzCIO0bTj947Crom2sooT7X7W6Rhc85mCQf6fuofQHQGVVgeo6HaXaDPIR7UyC
	 5ESMQQkzu7SNcIElqZ7v6vAqG0lpXq7QBJStp1BalnS+1/WxJvuwUwxSIzPdX+/Ul/A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797473112;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=XBBnmAjVx2kXLMBtEeAQLaJgrd+UmbX5Y1lr9Ys2AAM=;
	b=sQ18+i5fxJU3aiC9cngJpXym4koxEgDiFOUs8o7HKp0/N/T0X1pg99GdfFJ9Zc5x34vm
	 ZvmPi0/jR25Gq39I8T9As3YcwkaJ0KE4HsxmhUSEhgGLyjscV9ir4/GD65uUgkcSvCpzz
	 U70uLIGq0La6zKuRHF4rnj7VlqnUxaGXfVPgt8mraHRmeczCbf2DbOsGRhDbFyFvxqHkk
	 zl87CRCBit4rRioRf0N/X4smHYDldlYEkRlHNGzMMQ02gNmzM0ZOawm5vKOwJ1tAVZ/JP
	 Rv17s+a8cdO29QCf8RkPNvLWdjojxulsZHyExVK+W47OQ9GwfGQ61JsJEzeu/Bm550w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CyaBv92B;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=an6Ud+nF;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8A428606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 02:05:11 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8A428606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=CyaBv92B;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=an6Ud+nF
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CF01D7A00FE
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 21:05:10 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Wed, 16 Dec 2026 21:05:10 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797473110; x=1797559510; bh=XBBnmAjVx2
	kXLMBtEeAQLaJgrd+UmbX5Y1lr9Ys2AAM=; b=CyaBv92Blg27EwitX9ze1/Z6fu
	NVue7TOAPdfvbv47CVZWqkGTABEeu+S8bDCQV+U7WJ4rEK1wS5L/+BHbS6n2+VGO
	cgIoToHmF5TxQHCdG6Tz2ZDi5Lt/h+x1M2wwzL4OcsnNcj68JN/pWx5iS/nAXgJ2
	p6aK0Y92XKeNOzLUmgDCUz0wTHDQOvO7lcifeuit8R4E4T5lPeCF+Rc7fGBDlBc5
	Z/3CMzm+M2CLNATScB5VY4h5OQH9Q/VN4c187/GOUwbTxRltfhjTznNdbbf9nmZT
	PoDRXqhAifqC9m8UX58EZTnQuLfuqQHaOqurhbfGobl6WRKsAXxoNTef3DdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797473110; x=1797559510; bh=XBBnmAjVx2kXLMBtEeAQLaJgrd+UmbX5Y1l
	r9Ys2AAM=; b=an6Ud+nF43o+tBO/58jfhELw6JY2rvQop0rpIbxJ2jAT2QUIHDz
	UFL0PEy15RCkHGa2Y9WvfL4Z4xdunqoD9utiKKH6ij+TJrHqOScg14rYkB56ddHY
	VkMc0kPKT9Pfe0NhoMTwKmUcnqtmCQu+H2gQ26ktmGlgPpDUbquf8xnj/By2DlBE
	7/4qPbhTfkkSHn963gmhYPWpCxQYSkxwWA0xTOHacy5GQ873V9aqnAJjdJttO8HQ
	5UP0cEy6o8rEkGTOw7afW7M34V1sN/SH5RlXOsBaij/34DhszNLFM8P7dAftYzf0
	XiHxxAsjvt9/e7l1NY4kLmIwftd0qihinaA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797473110; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:lQWgmCxDKJ9HnKXAsFb0lXEZ4XtbmZf8iyY6Akzi6wmcQTX
	ks0szMLc+3KRV2sOjJ6g6Lxqiy6jXsWZHsePi5b1jrInQMTHMnf2xJOPCCbIB6jJ
	0jrNpVwjqh1Mdtf6uPCeWP4wpDS6Ed/rShdBraz9TS3g89wORwr44hancVjldpfs
	kZoLvw5UPCyG5MXhBKp9uV7fM+QCLgI7hmGFlU6+CRfde4Psv/KiO0Hl9fnj2nim
	HyKhRq4Aus4DM+RnrWUJWOLFIQfMKbBtU27pJo7aMgSWpzANn8hFc+TAr1QaIIJ5
	N7Hbo6h/7nx8sN2ps5xPg8Kx8wFi42lB2vk2AJw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:V1eTP/PphsFgVKVEvCXg/4rq3MoPLMe525UqW8Wqpcs=:wuTUg89nVF/vezX1eK9nso4+Z+LgoGVJE41RIy+8g6Y=;
X-ME-Sender: <xms:VkMja_6fcXUU1N6cRc4Y8zroDrJbZjuBYIXHzgQLpXkktqnhxJx0Tw>
    <xme:VkMja74TdjyvKd2UVYwwkNE6qDOAFjdQ6XGvoeNMJggVzh8ZmDDB7kxjZXPkcs1Eq
    oBX6Rx2phqVkyajaQUNROLamyyFLY7l3Z0KmevXbPBtIRemsz5W5A>
X-ME-Received: <xmr:VkMja7cpFTmrECgRRfholmLUSmQCk9YcpUP-7jV6wTmMfz2887ZDd7jl-14Up9ySUyMlnBC7SCiY0RTa4Bw7yIo8n1kvoaDtQQ>
X-ME-Proxy-Cause: dmFkZTGKaT693Wr+h97NB7uiGOvatmzOKiTSzw+wynmx5h5/L4ha/kB6jQ3EB9S0Xi4sL9
    YpXntEKTDwmcxGZgagBuwco0Q47qEqUNgg3JDfmDKcQmUtavYZfnEUN8MD9OZnZAobXetI
    Zzb1UyP/+lpvdwA+3P7jmZKIbgJ0uiQFU6TY1mN9SACHNdZ0sQd6KE5LxKJ8ICoUheyMqj
    IK64ypk8vYGqiDgZlJnBH/q6askDkIQAIENEhFyYLA+3Wof8ci/i2q7l1zh4Gia/BQqSZq
    7Dd1hY/MHTqXw/HkWcR97C3nsSsv49F02UI+96zbPSHF5sDzEOK3Iyip7QFl/4UAurqvU+
    LqRA3FUZ5+6F+isVwespcaAkPzcR+rLSqeTT5r1f+6ElG/xABxaUNtx7VLbt0CjY7NexkK
    DI2dX9hRbkmt9K6CAn7STYab+qoceWu5Tb8LACTIkQmFNwimFbJNs7WA0AnkCTLu1NzZXI
    Xk8aZNGyYx5whiFJJxaBLvCQ4y+761kZx943HgGNs+NYxhyB6VrYN8yD8rLIrUdN7PJ4S3
    IyXVU789pDuAriviaBpr0yuNmCmbh7kem0xdrYDIY9sLkyY2wkCx4q0ziZiO6J2jRblam+
    K6WS8SJ7YMssFdc9IKzqt4sXKi6q0Jy6q62F04WL9nrDT8QiuNOIC7QBMtUg
X-ME-Proxy: <xmx:VkMja_A6UVG39YWp9WngkxqaiUk1ohYjh8ZwIP2jKYUHTLIXfRPMCw>
    <xmx:VkMja-_tCr3bhVw_mLdwbL14e4HRmjjM7WXJ-iI0nHADyxgFrOqLtA>
    <xmx:VkMja6JWVjhFRvELVwg1q_TflzcZ5EZtnh0v5-v_Y6sFFmeuRwyohg>
    <xmx:VkMja3iC229wuJMa0OSKyzt4bcHo5Ca28DeFXgg1Z7X_4YaA5isXlQ>
    <xmx:VkMja_toihkRMjBLnSaPCG2cK-myMDbCnl2-4CTHCNOHmvRuMbhlstWA>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 21:05:09 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Ben Knoble <ben.knoble@gmail.com>
Cc: Attilio Alessio <aattilio@ik.me>,  git@vger.kernel.org
Subject: Re: [PATCH] ident: add persistent identity mapping from remote URLs
In-Reply-To: <303A4301-81CE-4B74-AEF1-2364541F66D3@gmail.com> (Ben Knoble's
	message of "Wed, 16 Dec 2026 20:47:24 -0500")
References: <xmqqh5gcwunm.fsf@gitster.g>
	<303A4301-81CE-4B74-AEF1-2364541F66D3@gmail.com>
Date: Thu, 17 Dec 2026 11:05:08 +0900
Message-ID: <xmqq8q1owtkb.fsf@gitster.g>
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

Ben Knoble <ben.knoble@gmail.com> writes:

> Rare but nice to see myself thinking similarly :) our mails must 
> have just crossed. 

It may not be so rare, but I too felt relieved to see your message after
I came back to my terminal and we are on the same page ;-).

Thanks.
