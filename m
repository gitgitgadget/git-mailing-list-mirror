Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796128507;
	b=I6F3DtHicEPzKXvoiOIJ4EUEqqFGbqxVpwXFFVUfZh5Fn35ioh++cb8b8L4Pc55vmgB7
	 tjqxcQihcJKcW9LNvrBlQmV0Fy9rwy6ZcpN/YpsLavGXQB0wg3rAyQoGJziJ+fhIAwWar
	 tgi5wXU7RZyCEpKKt88FTm06RbLW7Ix0p3gMpXTXziS9N5iWjaxYmBqKGqy1txMU56Ugl
	 SgWIhXMP0l2WbHpUL05mOjYhzFVIJiNG9NmDlmqnbov5+Ix6NfKm8JbDqR5XuE2ZLYzlP
	 EkPOPqNZh/nGms9nDb5xS/ApIGzqXxQOh/HLENFUI7ifj0QjMEItb77UI8rLhxOiHuQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796128507;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ivqfDQjT+nFbwPG2Ees8HcRdeRNf7xucmC8p/Ypj2s0=;
	b=v6dZ2ZN/KnQU87vs22icVPsnybEUmR5iW0n92nANmeEUeNFlkjrn/5fL6tJVlzbKncLa
	 Y5PzFukjfbp8E2d8fnrIPuEzmduK6vlKyvbsgTkubDw2xd93C4gvtbBZbuxTKs3NpAkFB
	 TNqjsVAArSuIvmyOTINOOriT7/zhlVPE2vKXoreDipR7GxZ9NkvBnZZZO5cYlklxNo9Zi
	 S8Djtqu3HY/HQOVwLQM7dy8iELYgHIlcyBl6M8l4R+Ew8JfaEnXfVR3CDPR/m6lHfgk+k
	 aN0vGhm1Fm3bt91NSmMfkf+6nzpF0hwD1dP62Z+ww5PJUocW/ZDUAVBx35afsx05+sA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=sQGoJoSE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=IDIftc9G;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CD253606A325
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 12:35:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CD253606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=sQGoJoSE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=IDIftc9G
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 1010F7A0765
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 07:35:06 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 07:35:06 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796128505; x=1796214905; bh=ivqfDQjT+n
	FbwPG2Ees8HcRdeRNf7xucmC8p/Ypj2s0=; b=sQGoJoSEWVmjZnOJfn67DegEVH
	4z6fab4wayrcnUB8kNODNg05c5Zedx3kZ7HVZvuBZUxHXOOS2e/zWzF72l8WZHyc
	+FbySKznakeU3C86BldKtfo3qH9KgqdaUKCkrtPncmq6ad2vrBzRT4MolS27aQyt
	7fx5wBlkgO9ED9g3uW/8nOr6Nt7ygQZlI8y/OcjlvouV6kmcxaDr+P33HnWH9U4n
	qWMy3HMUh7lf8CvuWLf5JKfmKb5kUNAVgdH5helYeNJePKLYGLpQajM5LPcHHpyB
	92RGNs3E9C01jI9PQQBv++5S42Q+Dw2gEJbJhYg9tq2XjjyGotpjfmp55qCg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796128505; x=1796214905; bh=ivqfDQjT+nFbwPG2Ees8HcRdeRNf7xucmC8
	p/Ypj2s0=; b=IDIftc9GA36dasIV/UG4rsR73/Wni6UEQCNaqqPDVvsHQi2RLLg
	cVc4LBlH4KWLHvuaQt8DrsdYs5fFiZTY8FqVG31lryiv667a2b9Kd8OlLMLQHupG
	e8bM7vvpLpmLGkDzOdsLc8457NO+oqEEPcdoOCY0sDbf/reTiIUzowAjUMzXdnXv
	fzXrhbPShmVuIcHmB96hWVr6b4XJIYNl3pRPM2doH1FlJ2Q2hwyxZj2vrUmPpyEs
	D5jarEkdbzokZxsd5E+jHLq2Tdr4SE3dYVFEy4sFUl7aKLwyz/Xk4hPp9doxe/Yl
	SG+nje0jro7tRbdRoNHcgDLLodUYY3akEfg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796128505; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:cP9oVy/aqUeWNfq2Ex9qvDfk59qKgIgQjZIQ6M4WtnVv3sW
	CdTV5YGPkXOE7W7soo6fk2dV4hu16PBXY4SrNAxZkhhki1t7jTg6axbVZht2VUZs
	f2CSQQmezRtfu/+kzkushyD0V4i+90479VwHb3GIEkUJz7B8u4GgvXWAjJAV/3AU
	VMCzgnWnEuzL7Zu7Phwy0eKT6ZerJOp9ESZ4fls/4c6ghmDtv83JgXY3jbIE0D0K
	EVvVP3QKseYnWQsXh2LFOwHL6haW9WBa8vROqRdE20iCdCY7THd1CWs57sl+ujM9
	D8zb7n+LMT8ZJOKVqMHcUuEDGo6NAIgVns0Dbww==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:wLhNi9XihV8B2zGeRt+WblTcUSapk+nN8vqF+4wXgBI=:0GV/vcGiLW9l6wvgMOSUtNrdzYhAWMxyrji0qb8xZko=;
X-ME-Sender: <xms:-b4Oawb5JxHVkvZDAvbgtUnhLCLY1u9VJ7UYis1tEhWhfnICvR7DAA>
    <xme:-b4OayYsd2BG2bnU9FUC8FPJ-8Ky91kqhWEk2cMrfDq91J117ueAM8Ekoitb_-_n4
    cR67iDQfGrMFDOhlJmnyvWYYCJfhR2WfBWn8HqRE-xzd_JgxsH6Hv8>
X-ME-Received: <xmr:-b4Oa__9WTlbuGhCpPqsOz2y2YUuiuN1PLhz9dUkNgkk4vUBGvdO4dJBUN1j0qtRkqqrhQ>
X-ME-Proxy-Cause: dmFkZTGWcdUDpfx5gU6fyw90MrWfZVxvaPt+yjR2UBOcmxp/qtbn2F+SfZ8TcH4NIN8sRh
    JcW5efvEVkohbWKsnsaYaAJlieiwvDFhJk2iPDYiZaQEqJguF4GL29u0K2sa8YgMLyxXsK
    J1sJQ+vKc+fe7PibGyjIydWHczinSe+20/vnfYNKR0F51YtJdoTxjQCxG1U/pcOvUIcR0z
    Q5pIguOS2dbEdampsXICwfiImy5I8RybhtNTxfsBOvW6tgZWfKRTKOqN+obnYhU3KihiRX
    qzEEp4c6if7FDM/8CYJbZ1mkLcm45wxVhMW6FBIyGv/wfE45/hoDi/3ieITO1VvE6K5HEf
    WNTK1kj5MqSl3bNgUnBYoZfWLwGFbmuyN4Fy50pZG2I9VTvpghqXj2gaPMq7Z53H0peX+4
    iSaw6IITXi6T7ozd7P0MHrJZJFasEFNUkJRyP5uQY+ZC+Sr6IYfo1n4VSQYhAGpwZaKkSQ
    4p6q6UAmBMP0IWiBk+OxEQI6NqbB96Uj6unFYSS46g5ckLLV/+Wd8H6V8rJiHEG2PGpWnC
    x65D45BgDUN2pfwLvCO1wzNA7mlaemq0AWGTWDvti+IYpN3++kqENjqy08u3u5MzxshC0z
    kkHhoFPKyUydNaNzwGbJ4KGaTaGSwt2G6IkMr52zdwyRxJVSWDlQXzUd8nvQ
X-ME-Proxy: <xmx:-b4Oa5hNuGfxjkbsl4PdPRdvopMIEfiyZWT6pmeZvF0aZJ0KpKzMlg>
    <xmx:-b4Oa3fPkMSWHgxBNidaVw_180FRMmelHm2xGBA_nM8zSJKCsI-InA>
    <xmx:-b4Oa4qNV44cLn4DyyqT300MW6Yj4JFzpFInsNrOAl3jQC2DfDqJvQ>
    <xmx:-b4Oa0BTlPMDwBZgyBy3mldu2MwI_MITXo982g4UAfhEosbAuFQ5ZA>
    <xmx:-b4Oa_f4x61e8yqoUKv3_a6xwMhI3sSlwPPnFsSkA-KBa-eeTY88sn-o>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 07:35:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c4692ca4 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 12:35:03 +0000 (UTC)
Date: Tue, 1 Dec 2026 13:35:01 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aniket Gupta <aniketgupta3001@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>
Subject: Re: [PATCH v5 2/3] remote: name the original URL when relative_url()
 fails
Message-ID: <aw6-9XJ5kPVyxYUv@pks.im>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com>
 <20261126115803.30015-1-aniketgupta3001@gmail.com>
 <20261126115803.30015-3-aniketgupta3001@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261126115803.30015-3-aniketgupta3001@gmail.com>

On Thu, Nov 26, 2026 at 05:28:02PM +0530, Aniket Gupta wrote:
> diff --git a/remote.c b/remote.c
> index 3bca10364e..25e607abf2 100644
> --- a/remote.c
> +++ b/remote.c
> @@ -3183,7 +3183,7 @@ char *relative_url_gently(const char *remote_url, const char *url,
>  			if (chopped < 0) {
>  				strbuf_addf(err,
>  					    _("cannot strip one component off url '%s'"),
> -					    remoteurl);
> +					    remote_url);
>  				free(remoteurl);
>  				strbuf_release(&sb);
>  				return NULL;

This code is just plain ugly. It's no surprise that one might confuse
the two variables when one is called `remote_url` and one is called
`remoteurl`. How am I supposed to figure out what the difference is
between those two?

Anyway, that's not a problem you introduced. It might've made sense to
include another patch on top that renames e.g. `remote_url` to
`full_remote_url`, but you don't have to.

Patrick
