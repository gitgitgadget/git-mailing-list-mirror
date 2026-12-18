Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797634250;
	b=z7WjxVy+hb9WDjt8Tcp7MIw3T3RNA1B2LT0Dm9Ml3EBdqEtC35p3aS/ppVPL5XwWCHoI
	 0Hq1JYcUGf7FdlzyNN0vBTIox3Hi+af2F+mTnrg0XG7FpQmvFWg/yuCPAeXaUIuHRFMOh
	 gglunsFjCPWeQtdgp3C90ZRfqDIqKegJ908prhFMvD8XJPF4rU6ACU85g96YBFjPXokqw
	 YjZ/+F7Ypihqa2Hd/dyYeyOD8B/PuQAgnV+ERnlXs4Jg1dgSaBEubYu7myiACueLxKSn2
	 AULzB6pIf9JS3GkNJYLIFlAURefOAbow6cdlrobtQ6paFK4bjf8iif1Cv3mC82wusUw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797634250;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=7j8HRfW9/2a8qcbwPX6cfa0zggQF+o4LOg5f+p1pFy8=;
	b=CepMzqWICzqGNi/MDccdeW3nbC+f/RdR6llgdA0lmO/NFHyYVO9d/g9SAQW2KpHjoiSa
	 mhlYI90pfFF9VVNpbogJrtWekDP+2+3D5CYzEP9HFWmMf2oU6YGedLFTTJK2FbU5LSioZ
	 evTGcZii4b2QtzrPXdB9L8xLXkOHh2PrFliAhpi/doGyzwz5AfmM2G02Qf1kSK3axgU1D
	 ecQM7uxQbbbReos8SecHK1caLaZ7UbZEe4xpXb8Vys+K7D9W9t3mNTRWjyVmNnuj6OrlX
	 esRTvopDNnNtaAD83IWduXeC9nr/MjfhwhdSAl8oT8wmfWa9qpjYAW58O07+tJu4SxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RE4yqh3N;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kdTzGDaU;
	arc=none smtp.remote-ip=202.12.124.150
Received: from fout-b7-smtp.messagingengine.com (fout-b7-smtp.messagingengine.com [202.12.124.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5EAB3606A32D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 22:50:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5EAB3606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RE4yqh3N;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=kdTzGDaU
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.stl.internal (Postfix) with ESMTP id B04901D00124
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 17:50:48 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Fri, 18 Dec 2026 17:50:48 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797634248; x=1797720648; bh=7j8HRfW9/2
	a8qcbwPX6cfa0zggQF+o4LOg5f+p1pFy8=; b=RE4yqh3NwpqGN5L0ryZD0H5tis
	LJ2njlxQO+m8lnt+dcDLRzf14lZnczfzXIq+DaHWrp23CrHc2nYm/eK46xvhynkj
	L8ctRejgXSaBU5I13urAI4QSRmh9Kf4eJETwDItdmam6E+LKfUGS4J4sQwtEEd8t
	7DeqhO1e3A8lDqou0SnURYBtHx3bFLDnaQfSHLs8fMjCrA4/BdNdJ+vMsKwOVIqL
	U2krqOj9TW1b1NMCD2qOICHeFe+l2cVdWJU2pAKw9thMupJE+7I9SP8efH8a5yfB
	sQq1WZpOG4xCAcAV9Tx44wbbSXpXNUXIdDe3TdGDtnnI9zdjyPrQ9VQYUUVg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797634248; x=1797720648; bh=7j8HRfW9/2a8qcbwPX6cfa0zggQF+o4LOg5
	f+p1pFy8=; b=kdTzGDaUgp0EWgQQ9goiw4JD0oqSX2vzELxQYeRtANEJQU4tbcM
	TqESU/gRZVYAZsmhLRnTaCX6N5SW0XphC8/kCwiDU4YdXauMMB/bvmIyEsOZlqai
	FmIb1B/WVtJ4GdKZ6wq7f6GF3GtwrDWwdy/8/hMzB05gS2ffAU16cnn5x25T0EHu
	pCo2PYrLoxrRl5qfkRhDJCsvPsPdKHZzFh47OdtaDTUHuZW9rkHdQYU9sUsJXNIF
	6Y3NGp1HVY4f1uJLFXpXNwHoM/uHxZhvV7jH95w22U7mgSMP020H2Jh4DpBUFNuU
	3K//i7ZmJrLdyyQDxGqn4uacE/1vd4Qtapw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797634248; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:S1dLiBJbSoyVmVQ1KpX845VhXyKwH+mSTC82HNjRY7LrmP5
	RUJ9HLcYI5hnoLdrF3ixxGsewc8X/Pzlcj3WleGjT4vHlwrsC6sNRQAXcv6+CPvI
	w62K47cN5INacMf2Pd3ocd6gEzH1RXDVJt1Tb6PNP29a59vSRTpajr3S6EjdIQEI
	u+6HR319b3vXlx0YZsPHOYUhQSAaaNNMkeatoe+7txze3wLhcJ/W2H74LRd2lZFz
	km7TGHctnWkvoWRBA7PLrBqCBQWOaw7fYDGKgDAC40n1xbHoIuAc51GxCUF0gfna
	hugNgkQL+CTJxkcV5JBm5Ad/Jy6DE0PLVrdADow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:qvPsUPkzhMdtC62prVW2S9tk+CMrwlNi1M7QDDKw7kg=:zEFnOiuu+GH49miFL2wYVlqHNY2xO9g+GT3i3Zdj19Y=;
X-ME-Sender: <xms:yLglawObYuitLVK67RUmDW66J_iwj1XHicG4v6YhKemU_FeVfqMWOw>
    <xme:yLgla99yM20r3KXNsVBXdsjmBi8EV-4G3j11vFv_NAclloIwi_uJYOXJ-zqEwValY
    nNdN8pNQVcgnW9sBFOVm3nwf5Msophf2DJvW051kIzOY87tNcnl3A>
X-ME-Received: <xmr:yLgla8RQmm1HkUtqamVI-w_FoQcWRkTcoK5zS9OIFt9JyvYjIhTAZi6xaqjJ4gnRjcekYjmNj3oX42wPElXtTf-kAiMMQqABBg>
X-ME-Proxy-Cause: dmFkZTGI3kOvPcPWvunAukU05x8eTAryk2ySJxWta4/SOHHL/YnJflk2PxQEi8/KIZEdP5
    yJD2OBqXc1jf89ASHqEXaogZXOkn9VKVknDYPDRkytc04/kcu6hhi5EsICPwjm+L3Iyq48
    jnBcMWEF6A/sXkSP6AY+hlCr+V609lZ3OASuWE0cCEPs4qO5fMTCpaXdNqeS1ziLvvMYx7
    pNZMxHZyLwX6d+r5aIUc25dhB/jPu+Ze5CL1bJIyoLX6dx+Mjtkvf7vMex25Eh1l2nhvj+
    n7Tsaqx3fOj9U5Kj+iMO4dpKBtXd0UisOTra8/Gw3K+JAKqXfAvfkKsUdyjGuejJP9g3Rk
    XRJKN5dfiIj0/8LBG25LaaEXrBYcIIog874LbW89FG9a+KZgK44UMMI0OiP9fWwzBmpPul
    6vEuWmHtiWpG7RBrPeYVLJ/p/O+DhTWphmhqZV4w36MgX2dLkoHYeGcoBT1/oXzzvIPG4u
    NXftHXK5e0Vg0zGNTh3GBmJBHXmiEvVB9QkEqHfY+dmOHLd43V5XNCHNnBk1mef1XM9pea
    kAuJ25dJcrfRcNmxvunEnH89xySbDATtNJRnpw7eP6OhKCjhxaD8l41hqFNEPCOjqhh1Mb
    0DnDIHJ0aZ0qQqxlGxPA2W5Etredqrpl106Q2pc2hLq4Gk9Qv+hlg423hH9A
X-ME-Proxy: <xmx:yLgla3mJFJUB8b4_1hv0cS_JbR5OtmHXLG8WB1efFvTpAP05WLXO8Q>
    <xmx:yLgla0R0DkRrx_9a10oHufgvon_33G0w1vapAMiBMuEz-YuphNeAVg>
    <xmx:yLgla9Pm4ms0vBUj2Ju-6BOd9eAZiGOfp8zYWcOGkAUVqP12PF0Jqw>
    <xmx:yLgla1XtbBeVSR-wP-gZfjzSjWVw9CN0D5hecjXmmhHh1ay8jR8Ehg>
    <xmx:yLgla6XW2XbF_56G3f1qHybHQ5nagNaax0gzeMzpMhh2JRVzHBM2c1A6>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 17:50:47 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Karthik Nayak <karthik@nayak.im>,  git@vger.kernel.org
Subject: Re: [PATCH] mailmap: change primary address for Karthik Nayak
In-Reply-To: <ayP6fAKKKWDEj9D0@pks.im> (Patrick Steinhardt's message of "Thu,
	17 Dec 2026 16:06:36 +0100")
References: <20261216-mailmap-email-v1-1-d423aec5127c@nayak.im>
	<ayP6fAKKKWDEj9D0@pks.im>
Date: Sat, 19 Dec 2026 07:50:46 +0900
Message-ID: <xmqqcxqynqyh.fsf@gitster.g>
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

> On Wed, Dec 16, 2026 at 02:34:25PM +0100, Karthik Nayak wrote:
>> Switching to my own domain, so map the new email.
>
> Karthik also mentioned this to me via other channels, so I can confirm
> that this is legit. Thanks!
>
> Patrick

Thanks, this somehow went below my radar.  Applied directly on 'master'.
