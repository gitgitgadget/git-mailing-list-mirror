Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970379;
	b=H/R9LgtJh5vedIygKSaQ0sCM5zhpgyGYwpMjOs8bhf1d15WtfrjoERwBD0M9RXs7GHzj
	 EFRAgXgeAdU+CPT4bgOwkWbvE38VHCgdTV0+a1FsIZ2rC95Ev36Bop+5kWTSyGlIz3W9X
	 2mqEfVqh2sKTkWSREwkrsg7lXfcC6x/KVQ8g1exXZgz8Jxtj9qX9qTswrhwPJR1HC7zzk
	 COqHxfVkXJyd7U13QHuliQaP4lvJrLD1np5aaO4CAEHomSHiin5eUk2Do/Q3L2nj/GnKZ
	 m7R4yhpMFIte1B5Iq/hQXMoUTVtTpbAIIicu3iKNMawGqAPwmWTLpLUL4Ytqz0jwF4g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970379;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=R28lPwmQ4DL3jVk9hpCj8+syQbEzSUXbBrfKuAH0gKY=;
	b=NWX+J54xMWgLNASh8hMDJTDW6ZmTyHCPezdXS2f+1NFobjQDBRe4KZRh38KS+4t0ilOh
	 7/LCo/V9RgaTopEUz0qEUfCVAfqCS7xwlGwI0O695V9+co2AteLL4sKpwfkg83YbwFeMe
	 k5d2x6BrHjrAfkqT+6QT8LAiyf5DhKJl/2Jmc/4CuG0HhkaWu8LraMFQw6RvFeVTK+y2O
	 rlNofZ2adQjKHdAe1HsTRE4SJZKX5Vs/IGJCA17nAKIVTGn5WYmQq2OOI4SKmLyjrYBwe
	 iOPAxfVXnzKaVysr7m9R5Ye34Vdk6B0CIatRlXhMaFNYrJx4ToR0ovN7g0NwUTq3m4Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=ea4iQsrW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a1igq4Wo;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1A317606A333
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:12:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1A317606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=ea4iQsrW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a1igq4Wo
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5D9887A019E
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:12:58 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 15:12:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797970378; x=1798056778; bh=R28lPwmQ4D
	L3jVk9hpCj8+syQbEzSUXbBrfKuAH0gKY=; b=ea4iQsrWsDbsBTo70MnDGr+SJO
	prb4d6y+6Ny4qFVwJBjHmfS9DS4urIKtGaN46nzRQGyAGmrDapLVvxccfz64hlyK
	1V4Vsg96fsWeb6aOyr1RFdYeUC7EF1/HM/sgEhO+GaP0oxdfU99/BjBunBxOlCUE
	waIZr6OinVC5GW3nOWvSNVTzawpkrzs1E685da+ydxn+2BuT+pvxs7mAqmH6B3mC
	dxDdrqw01teqplgCYpxdJkIyqjyz02DC/aaa3eH+cU/9Cl2+JmXtzz5O0FH/gASA
	3Ed51mxtHs3KsbnsYroBpCfRKLqaKoKtmKWxPCYx7G6Sd/Tw27xj/lZ1Tkmg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797970378; x=
	1798056778; bh=R28lPwmQ4DL3jVk9hpCj8+syQbEzSUXbBrfKuAH0gKY=; b=a
	1igq4WoGKLZAGyG/nAxgIFGJnuRk3shT0p26XuZ/CyzLjMYBuQwtCWrjA+JXhEKF
	NsDeX/w+SSs4cQUaik+hQ7FoUCf/dEqf+QCeFctx2688ij9Ikcau3jWSQbRN5RHp
	xxjKvo6ZIdEvFaCClOJ0v/EwyHiEn0An5veHf4asCEFRiqz5vWyAHCyxy2oqrOcb
	vycGccigX55+xK5Oc3fHhtJNHs0/oGw/RlVExKyFahTQUeoceAWmdxdzeqCLBKca
	o8QC9hTLOjiFykVGSGUSGaMxtJ3LG3YZmBo+yNffwa/RYw0bNwpNGWs01ot6Dt55
	uO9MQUyuUf+tBWzOm/K5Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797970378; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jFqlxtUTcbKm/6q5DbhqeYSIGOsQgXq9VRfdrLlR/kF53IQ
	h2gIY/ADfcKx3Gz4nDVtJisOA680IRadreN54ZkaAyEeLUf+DnaoePLCgIysT98k
	MOBI8TCJMfbDBFKqAdHa9KZqfyslK09Jj5ROinJDqL19ksUqVuf+ALr8kM+/5cPo
	TKTPMaGF11WXbT9yf8R8StQxEcn7wVFLNmybD24H17eNYY854oHn5yBioZVoiXQK
	rC4UO2uzEZJdZCBymME6brPDDiOKLPAmdjWExJasfPIktgLtLMOGlS+GH3/bobm5
	zK7ISAPXUxi1mWBwj5AYSxHJJbJmtalUUgXwXMw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IxHvpBWm3WnOTHaC2JbqWXBGK7xetk9fSaty2eqwxaE=:vwxwLJF58Vsot5r4l1j51/HYm2doJEhNpfhyD6nAxw8=;
X-ME-Sender: <xms:ydkqa2Qnffu-N6BnC31euBkd_luM8fNGwduiTz0Kc5r-wNwsruCepA>
    <xme:ydkqa2lxbGmiPwvaYiqEjAxlyU3IanWnBEvGsydi7S9Lfwup4Augn8xKRvh-LxCFa
    synMZKt53zUNGISMmwXjx-D6PidlVvkQ6k63J9zvcMVVHLzlv9eN9wi>
X-ME-Proxy-Cause: dmFkZTGYonxLsepukGatdaWP31LNvLg6PUXdDhYfGXI6fP5/l+eTwrvgYj4JvgCDn6aWlY
    1tMEIHfm2bhJwRJchXliOCUUxbzJ7AncFrE/Tx9vtBeu/HeZbwAt345MGQlAv51nO9EWnL
    zOrK5Cv1T1uq1QRcVYxa7JqN8o6fttkr0GMungIMMvBN/lumaTZe873T8Ws3t/xjZyMsB3
    drzMiaMrvrdRZfpcUm6j7AXHGlMEshHfcuKIl71+Xk/f5stpyuwxeioUVQR0Ircrz4AZFl
    Yr6lhHUKilKecL37FxKpJDBCw5PV2tMHjGSafD5Gn/9ZXtbM25+1o0DiT9sAR+q4+4wPAw
    gXaZng59vuNk4F6XaATj50siI03IMuaQegTlnz0ZchVX0CKDWxKaXTjASO3RftCl6dNhyc
    xTXCNttHchZgqOiKinMJXSD5T5CdQUhvTVrTe22Gmvc+DBIxOxBvGmvx1jvHmZaO0yvo8A
    oD86HjSR67nMw68mfM5lmHvPOApkKIt21fhbCce+kfwbg9V6/vlWnXZjPpxPod7Ej55ph+
    Zqg34eUP+d0ChU5mJa/piUVZHHN1TTKxJkRq3kCJO5rSr+d8VbawskbyjE2a7ocQ1YOSQR
    N+s44I7LtX2Ba1Fm4QOXDLCZs5Bnh80PEyy7VY0sq4HmA2949txCgekCVwYA
X-ME-Proxy: <xmx:ydkqa8l-MQCWVuXv4dYafU-aUSiD2kmxAdlhyIcKWqx_65A6czgPKg>
    <xmx:ydkqa12vMDH6WZpgmM1wzmyWpZGEK_Qi0Q7VH0XVM_nD6UiOxsukBg>
    <xmx:ydkqaxTHQidBQnM7yeQMnkxZa53TJsTlZ4ooaAyeORq_S0kkvmApKw>
    <xmx:ydkqa2y5cnWJBouqy9jgxsAN4dbI1rlDLT6eEP8wz9KYqzOZWl71cQ>
    <xmx:ytkqazk6cdjyDxFLCfcdgdvosmdQff49nOaA1PWyQ22jFpUupJiE93jN>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id AC4A31FC0092; Tue, 22 Dec 2026 15:12:57 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Tue, 22 Dec 2026 12:12:36 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: "Johannes Sixt" <j6t@kdbg.org>
Cc: "Junio C Hamano" <gitster@pobox.com>,
 "Birger Skogeng Pedersen" <birger.sp@gmail.com>,
 "Pratyush Yadav" <me@yadavpratyush.com>,
 "Marc Branchaud" <marcnarc@xiplink.com>, "Patrick Steinhardt" <ps@pks.im>,
 "Derrick Stolee" <stolee@gmail.com>, git@vger.kernel.org
Message-Id: <528990f9-e451-49a9-bb3c-9f921e5eca81@app.fastmail.com>
In-Reply-To: <96fd52d2-1f2a-45c3-b573-bca92c6e7501@kdbg.org>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
 <e9382edc-4217-423b-b0ed-a3a9235459ce@slotsi03m44>
 <dbbe83ac-42b3-43f8-8a9f-d873cacbb12e@kdbg.org>
 <149c4770-c664-49a2-abf2-fcfc714d36b0@app.fastmail.com>
 <96fd52d2-1f2a-45c3-b573-bca92c6e7501@kdbg.org>
Subject: Re: [PATCH v2 1/3] git-gui: run auto maintenance on commit
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

On Wed, Dec 16, 2026, at 2:01 AM, Johannes Sixt wrote:
> Am 16.12.26 um 02:53 schrieb Wolfgang Faust:
>> I noticed that Windows wouldn't detach, and fixed that by adding _bg
>> without fully thinking it through. Removing --detach means that it will
>> still detach unless `maintenance.autoDetach` is false. I *think* this
>> is fine, but I'm not sure if there's some subtlety I'm missing.
>
> There may be subtle differences, but I think they are irrelevant for our
> purposes.

Thanks for double-checking.

>>         } elseif {[info exists repo_config(gc.auto)]} {
>> -               if {![catch {git config --type=int --get gc.auto} threshold]
>> -                       && $threshold <= 0} {
>> -                       return [list]
>> +               if {[regexp {^(-[0-9]+|\+?0+)[kKmMgG]?$} $repo_config(gc.auto)]} {
>> +                       # negative value, or zero; disable auto maintenance
>> +                       return {}
>
> I stared at the condition and regular expression for quite some time and
> I am now convicenced that they represent the same condition as the old
> code. In particular, we want to enter the conditional branch only if we
> find a syntactically valid value.
>
> We could turn the condition into
>
> 		if {[regexp {^([+-]?[0-9]+)[kKmMgG]?$} $repo_config(gc.auto) _ threshold]
> 			&& $threshold <= 0} {
>
> but I leave it on you to decide whether this is clearer or not.

I think your version is clearer, I'll switch to it.
 
>> -       return [list $::_git maintenance run --auto --quiet --detach]
>> +       return [list $::_git maintenance run --auto --quiet]
>>  }
>>  
>>  proc commit_committree {fd_wt curHEAD msg_p} {
>
> Good.

Glad to hear it!

v3 will be coming shortly. Thanks for your patience!
