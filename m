Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797973703;
	b=er0sS/Ik0PkpILVoCS6rZhInZOy4beb963P/i7NpMCyfPpLtQfB+J1WmwKHFIfe9w1E3
	 htoNdi8TYwRTvEaMs4bxx8F8YFbYZ61dPjgSeqUvWw/pSIUrS4o7Qa31KOdAhy7M5pfes
	 QUujTv1BHBWiivv4D3D5HtKFkhzs3MCj3EZEJbHLzMmC1zDnaAdo9biEL90wtBLtLyvk8
	 fi5ZQHFDcIWX6WpXhASAEBLBWWBtVJiWKe9Is/q6m1LfOoQHhZ+i7w+lhPGYJeYTjlvzC
	 yR/5myej/Z/RPe26RerKIBtUTtbj1f1zlgG/T3vkEI/DT48Q5bZGTUSyQTpNPxKJM1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797973703;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Z4vvwWaYMdDActJ4u2ekAdv+eF7CFfG+LBOa/wJAqJk=;
	b=f9t3L8hbE4NrWiFPulxPEolfIvoQSy9i/3Rp1luUSPGnnpNSySuE9GMSBabzPzZq41VS
	 YCDNaeXNn8BhEIBD63uIqJtAtYd8cchHuHmPeTowoackxdK7bFo6OfMe5xHx2jPrzBp+j
	 MGCHDvzjGssYr3BSLpUVgTfzeyvuX8WvRHPwDcQjlXqQYHomusAUu005fal7w1bcDeND4
	 pkkmmCTgafGb6qo/cIyI9LjOJu86qNku6Z2kMWhYSWBMd3J5qJ0XVVFn6jMzQllCri3vD
	 B0NjCSoOgnw9eM0uj1u5z8aJbeHB01gHkz5OrjcNMjCDyWBBpGXlLJeOqlVro+60P5A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iasysCpL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WEpFwIgx;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 95689606A336
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:08:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 95689606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=iasysCpL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=WEpFwIgx
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E76F97A011C
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:08:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 16:08:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797973701; x=1798060101; bh=Z4vvwWaYMd
	DActJ4u2ekAdv+eF7CFfG+LBOa/wJAqJk=; b=iasysCpLnyxBErBXfg9fQoIATx
	uQCt988tkbl8oWie8PmCgLifJUU+4bCK/FahQOxkgIb48Mvf2edn6kcTLzQdMreI
	54jayJ5z/mA4CN0/AW0g+p76oIO+Pugi129xJqI0Qa0oUQ6uYWHh1Jm4pHXRS6Sy
	OVMyhQYgbrVKwKjl66aq99+yK6CHFMOKIuuDUSnmAWNPBH0sk+w638uEd7K10dHy
	HyqqSyhD+XbaPnD70RaWhs5zlcKyPHeNFZihI7IyQ3t9bsPMVXaPPq4636O2efqe
	fgDXIHy3Mj+gW/HOh/OH+L6kQBKIWHM1eO7oegUI3e0W3Gq4YLky/sMt5q9g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797973701; x=1798060101; bh=Z4vvwWaYMdDActJ4u2ekAdv+eF7CFfG+LBO
	a/wJAqJk=; b=WEpFwIgxOn8aOkbqFvQS2Dh7IW+H5rwadWmpBezLzq4EBgMdvZm
	rMWQML0N7NRWvzu+obRf9YqDYQLvYfvOXpUWw1EvTGrNRmdDH6gKxjHGh442ZSiR
	7n9pMqEOCQf9qj2XOCCftD7Zihg14YlByJb53MmdfJdfBNiEkZ9fMbbAm+DJ9r5l
	143mmwbFP8aQ2JIZk5eH7Q+kzARWWKvYl3yLVsYAJ3KJVGMfXxjoEEpBvsS9keqY
	Vz79AZM26zIIPLHR+QcaW+kNwfHrYbBzLgOH2TYUhGfKJf0i4dn2dXuYlHomc3fs
	dot2CzbYZzEkV1risJAFUHst+ZQrwsiS9yA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797973701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ScQdlWq25FlkP4rHPAHg9k/uD2AUpFggNiogA8dm/Kim18I
	9CV8b3Z3bkb8Q49SKaagXhGtCIFT7sbzOww7CaRsGLmF+fmsKJjwqC+wSoQaDmoi
	Pd/JWGPR1JjgIfmuEZRaX0gaD2biqiGFLr0Et7dTaKNK3wnnApRlImxS72KR2op+
	tS7qVXzwoLeFUv6iNipXJ8c7hDqnGq0COinC99Dw5O3CxX/H9tTLcBcI7gKX4wU3
	p34tdRg8j7bpXBL3TXzg1fSWIE9aU+XW9vqUAQQeq/bTp7KcQLVkmlm1GRsQA1pf
	Prh336tgSgQIM7zKP5UHJBXrXeBkBRdz8jZV0tw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:UObxvp60+ycU0Qh+xs2gmOLqifJ6jcrsQ+EzG4OyDq8=:FFlU2Jgnnc/REGh7ZMPfwXplnW6MFdMiBGjK4NY8/XM=;
X-ME-Sender: <xms:xeYqa1Iy1e5d7HlqqMQktV28QNzABITu9HAFBYi-lZober1EeFLqwA>
    <xme:xeYqa9v_XzMu-Eo7neyNI5h1jnGQT1NqvqsM6D6t9A3C3C8Sfiy85KpgD2LSdKoWI
    rlDVzX2KoOeuQAhBY97muGd45QLfX-MPorpzT2fdt9XW3R1TR4fhw>
X-ME-Received: <xmr:xeYqayLrSFsCihpUt0bOqRJvLHE3k8u9KzpqjWVFUvkQA6TaeWN76SbSA0XIeDxT-QtG-xL1mwcPZEmhfDgsE9WaFhDAoAwZZw>
X-ME-Proxy-Cause: dmFkZTGlGjoU/onVQjXadU2zkmFA/rJ/D35aEdibebY+eFqNwIlkCphZfkv3zQjbgWCI9K
    893SuQeDbv1CfFRTsJBlD3sSX34D2uLJV4IzIoLhDl8RRgEnBncNZJd83FSBezIbVcxuXu
    5+DzoGlNDD4CrUA+x8R6mXCLJ/UpVuw/EnyqT0qcrwkvfmVW5ghfeNjZG2kFOzTvY+axKk
    SR7rDJi9B1z2/vu5hvr9fNwc9fHVPqhnRj7v/Ac2mV+/DaUgKaYbff9SUfpHtw3qH8M7MN
    QKG2VDa7fkJPc+o8KezcS6VMMQWpi7XdA3AtBHCbaEWbi6s/U6OetmyqGbDodlcOJFBwfN
    3tDZkLVxkXEFaSo4moZQHBNBTVHuA4Ur1u+4MWKtB2BwdHyX+eOfGxQoTniFS96ujKl9bh
    IDGOLidVR/Eeyt4V+vOpHTSZymR9Qg2AFzpHMxDp98MbxBjjQd4ayis/5AV8kcJ8ifCD6l
    rRoWDSMoQs0mZjF5+HIcBwT7jcIpCKscDuYpnYwdY2ehr3fFLmlm2J0Yehdi038o/4a9KW
    1KJID9bYKBpw6GrPWbgQcp1NzYGESNbL8a/l0m0nhkwVa5+IcsEM/saxQWtQznMCmMKSwk
    n4BsLu2kkwy7pLfCpu5hhkYtNvFb0ajcte5/3YYbSNkgUjZXSqSMT5JQhRWA
X-ME-Proxy: <xmx:xeYqa9OqGdEmjWSqPomSBrxbLsws95BIhwSYD01Th4kMmEw443Iohw>
    <xmx:xeYqa9UlCejn1xy4a2eWMW8DIJJug9oIEl6M3csGuBMF6Ff3P0S7Vg>
    <xmx:xeYqaznxQHPkRu2ClJL2kNWhVzEaZ-GuuzrL2E2aWOB1VzwBZTpolg>
    <xmx:xeYqa0NUrM3Du33siESghyMJbIS6Ndj_6sbD-ZTT6QECn0FMDpgfyQ>
    <xmx:xeYqa8M_cOsP70jXGbfqQ5uzYaMoaw-8HgYPqNXteMMLLFsbsOjuTEIr>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 16:08:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <Johannes.Schindelin@gmx.de>,
  Toon Claes <toon@iotcl.com>,  Patrick Steinhardt <ps@pks.im>,  Jeff King
 <peff@peff.net>,  =?utf-8?Q?Ren=C3=A9?= Scharfe <l.s.r@web.de>,  Jonathan
 Tan
 <jonathantanmy@fastmail.com>,  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?=
 Bjarmason <avarab@gmail.com>
Subject: Re: [PATCH v4 0/5] loose object size checks and a few size truncations
In-Reply-To: <cover.1796728916.git.gitter.spiros@gmail.com> (Elia Pinto's
	message of "Tue, 8 Dec 2026 12:35:20 +0100")
References: <cover.1795069177.git.gitter.spiros@gmail.com>
	<cover.1796728916.git.gitter.spiros@gmail.com>
Date: Wed, 23 Dec 2026 06:08:19 +0900
Message-ID: <xmqqa4lxt458.fsf@gitster.g>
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

Elia Pinto <gitter.spiros@gmail.com> writes:

> This round only rewrites the commit messages. The code is the same as
> in v3. 2/5 now says why there is no test.

Thanks for revisiting the commit messages and making the test
trade-off in 2/5 explicit.  The range-diff confirms the code is
unchanged from v3, and the rewritten logs read cleanly across all five
patches.

Looks good overall.
