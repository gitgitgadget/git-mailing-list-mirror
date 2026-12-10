Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867417;
	b=r2PrJdAyQX/gXkp24DBoamDbi8krhmxwR51wEfnGmT/4hBMeVNfGGGiHFzsNzsQgKBFL
	 DMCXodlnLkHKcpOTdQTuCcoouJEFldBcrXgplwI1M9qUbeG7vbqjf3vAXq2SIDruZKa2E
	 c6vR646rVPg2NQq/x4Zq3s27iQnByaGnvXVsJq3UN1CUkc/qZCR2YKqoRFroTFtIkT5PS
	 E4QDj9/JZHW5tq8Gem+kXdIu+hIWnVOiZGL0WdTGNnd11ChsmdMsp2nZmZuZi628S/mSl
	 RcEmyMqkKURWRPK144yClFAkebjSrPGgZeuz5Ipj/3zZL9g2iEvM8PDYXwFc0X0W0aA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867417;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=fMlWZtA0EGnLXAQYmn4axYqpJ7BYwTuYlJ7CeVqjm/4=;
	b=q20lJsQjCRd/HqmDpo6BiouFKJSSbXDE2YQQlMWnaBn9TEjFavEvFSiyWn1SiiQLsh5H
	 ad0DRg0olYkevgbl0qMye4zK3WLKXTKtCRKLu2s8BrFJ/6MyAhOQI/tb9SnxeEyQ6Q2bj
	 SONYHFcCvgf58zkNfTGOM6qJP1Q5bcD4yUohrPHwAt6PRs44enxLiFXt8rFv/SBUMrpr3
	 61CUokwwMlXw6Gymroymf7OTMS+eV7nMqaHDoJY2J+xdJdTLMqfrKoXkKY4VClv0WG6fV
	 4lvWSMfX4dzlHgDoq38h863/nWx51e0JyyFcGAsgt/dB50pd4IbhusdR9qFiujAyMig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FY31cVue;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AW82c3iP;
	arc=none smtp.remote-ip=202.12.124.156
Received: from fhigh-b5-smtp.messagingengine.com (fhigh-b5-smtp.messagingengine.com [202.12.124.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A4953606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:50:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A4953606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=FY31cVue;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=AW82c3iP
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id F30C17A0296
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:50:15 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 20:50:16 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796867415; x=1796953815; bh=fMlWZtA0EG
	nLXAQYmn4axYqpJ7BYwTuYlJ7CeVqjm/4=; b=FY31cVuehqf5+eU/y3aSMt1KX5
	nc9ZUcY7YvLgmLcqRyVD1hw6LISKu5ffHANC4HY3b5IujzJgKIam5CzYNj4kxCal
	MTF2e85bD/z1vzH16iO2rtkMLFNHN2lp7YByy0cGCBi8kOX/rVeTuuVtyoYUVUOF
	N0tDbWYWpeh5TDb5Y2Q0HgeAkl3YxeWtpBpfWcE51lEz+fMB/d5inCSKyJFkqZqH
	82o+U5fMqBzQF3qiObopthPh1gs1Tf7zg8lzWSImGeoRMNxfXwT5stuTvs04woMA
	mo/X8yVPQmOqXWlllKLlp1AcQAa2ZndBpE8qyLpKm+jPh2pZYuUDy6I6yosg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796867415; x=1796953815; bh=fMlWZtA0EGnLXAQYmn4axYqpJ7BYwTuYlJ7
	CeVqjm/4=; b=AW82c3iPRXyuNcQmvb6RMZayFoa0rDrmLnOcMPqU0EKmcgoNcmH
	Wl+SWkg+Yr/KuryA+c3WECijMyOSb7CPKKu7chJuHs6TCQOyWOUbo2ds78r8GJrz
	4sTmYeVuh1oJ8aGnFilIu/toDCHj+4se0lyjqt6WoUSRFILnJzr1x8NtQOdy6pQI
	ss69+7W9L/tCG2vYKPjrWPZCWApj5adBj+uut4pNvxIlAuc7Er8cMUc31alKuDSC
	yV7fx42pb3aEmGx6SpWAwqf+CdHKV4XiNJV9wgA3QI27Lx68bOMQJvJeFTGIjOWO
	FPlXac0hEeg8guVg3kyVGyhWeguro5OVMWg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796867415; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:BDuub0pNBO0mklyvYARHN1KVSmdgvR5nKC65P6yMSZ1jyUv
	Z0Wju3/2s1DhNfOVRW3hpoTkT1fEn9FgCMSfpSCYTKFHffCIh0P+H81hsM39xVP3
	Ys094E3X0fKy7ZEj4Gau0gMqWSKGuDOqve6iG84JiI4UfKQJ2q5Y04ImsbUzUqik
	VMrEI7eIvZ7L+kyjiDXBC4tGYOFcGUB6logEDXrR2KtC2s1yqaNs6dCBtuP4x99a
	Zeb9OxYP+86TV1qiIpKUzO8vKYCKNHen+KtbTLQ/kklJNT9JztxqWPFFrpC6yXOO
	rNpyzRa70rIPAcLlLD6MocaxfhBXN/gn5siKW8w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:k+t66OlKRK+xsBHDRWNbEDV7HSPSmNPj8kZO2hF/4I0=:QNU82x0DnrQRPOeE93ggaCuE/hdsOu02D9IIAQL33XQ=;
X-ME-Sender: <xms:VwUaa_36vcC2CcvJJoXzzVjSYelLxEUEV-NQJ5PDVP8JKollWRNxGw>
    <xme:VwUaa1gjcTkIe44chuW1qLTu9XQCUKrLeufx06bfxkQpmd_S0s6eyubH0Dt_fC6Nl
    yybPFzPQ8olAWCGQSXIrQzAVszAft-4NDL1136tEZ816wJZA0486eo>
X-ME-Received: <xmr:VwUaa9QkizQYyq9GzWNCAuM5H5n81ipMBoUrQPq8aD5-3jLs5-wjMnOirXeabLQAULdSUhVY9NHC_3Dws_bVLrB3lni7OWzJcNVS>
X-ME-Proxy-Cause: dmFkZTGmGSmPbOocgl6fN6RZdETaee9Oz57IE2LbMHb0DzW4jKph1oUKTkQMDhOcvb0MUt
    z9OczuoT9K9McHHwS8+lFgkIzK43PY3tJG49cHn3+9CMSaGe6u4FE3QpGVj3biyb5230ka
    mSM38yXr+riVMT0cnk608JkmnHww1XTlwKsDbeAd+JBezECGH2F/5aSIcK1VQIRPUcqKbo
    42NZsoPYrYspRzyKwMl1Pcfmvka/iINJDwcVSZ9ZmMBntSSfhDErmRjpEaBd4Unttb8hlR
    12pzNMgF9ktGCY68ysM8HYCB33JecshipDaQNujD6TjG9fTFgOyaIzhBLtZx8HI8TLLIgj
    jNvDaosAj+ww2EW9991YmnVDXyTCdmhIATKcuWghS7MLuUCqc+5yukxtDnye5d+Pf0VFMn
    4ZAp7IWP2xJ9N6ld5k00QcSVRX3m0INnAsMVPIC+gRCmYMiU4cdQQ8xWykTnqqkygiap9n
    SCVtlH+0iHfYT1nkwl8T6HGjXdRay96u/IaTn4e6qh+KY14tg/NgFq9UNMk0XRREto/hHb
    TTmpuDlAQp0ihn1X42zP4sl/W6nPJBeX0dd5jXWJd1Mgo5iCN3JVqZwX6pMQUPhurVaC9C
    3H8LSU9FAaexqaTJvr5e87WJDz5eNM5a5KcBrOJuhZ3749Yh8xMd0lyiWXeg
X-ME-Proxy: <xmx:VwUaa-ipjxZYw5ICV8gE-xyGttfCYU7aej2U1B4g3-ozw_l_x_20NQ>
    <xmx:VwUaa15DE-p0YCumvxez0zdQ4BDSL1dV9wyrBcg_MOxJAsnnH49mdg>
    <xmx:VwUaazCk86H1zPcKkgvExictbtsu82qIk8R1JOoeUM1EZSFnywrH5A>
    <xmx:VwUaa0YSU0S524RVmzC95DSh7eg85Fl67CmIMG544tUhDS22A_4jaA>
    <xmx:VwUaa1NELko_i3gabhRK4AT9azGQH9Th8oZsTz0ORfehGXB1Ns8kfxT1>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:50:15 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Johannes Sixt <j6t@kdbg.org>
Cc: Git Mailing List <git@vger.kernel.org>
Subject: Re: [GIT PULL] gitk: Afrikaans, Bulgarian, Japanese translations
In-Reply-To: <e1aedaae-17c4-449d-adbb-504945aeb458@kdbg.org> (Johannes Sixt's
	message of "Wed, 9 Dec 2026 10:26:58 +0100")
References: <e1aedaae-17c4-449d-adbb-504945aeb458@kdbg.org>
Date: Thu, 10 Dec 2026 10:50:14 +0900
Message-ID: <xmqqa4mdrjjd.fsf@gitster.g>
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

Johannes Sixt <j6t@kdbg.org> writes:

> The following changes since commit a6457acb0f56cc2de76bcc12a5d18217973fbba1:
>
>   Merge branch 'js/prefs-color-buttons' (2026-09-04 17:08:34 +0200)
>
> are available in the Git repository at:
>
>   https://github.com/j6t/gitk.git master
>
> for you to fetch changes up to 6e6d75f468f36b3e8faa2779191bd9f77f9fb206:
>
>   gitk: include Afrikaans language in meson.build (2026-12-09 10:23:46 +0100)

Thanks, pulled.
