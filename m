Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796867372;
	b=PE0NSQfgjIQsSlV+YEPctedREfdXXj6p7ArZSMGtStLdH204g54jr/Qaxf7s6QQK7YO8
	 VbqfhxYdyVjUiLzTuG/aSGanEAp5aqDbatXSCDALq08+PCvofLnUxP+JZSRDBJGJC7AlC
	 jzeoJZ5w1fdVx4oO088BrBDtLF/mIp/a7LhByansWh2oDK07uEq2oHp4ODUNInHZ9FA8u
	 is+L3Iqu1EWNlcK/xMkkAT4ISAC/0LTYTOvgkT06tiy7h/BjZ0OBsSv/lsx0sYMgjW8fH
	 w3IeNXiOox0GwoZjQOjV4W8Exx319511frnc7qwYjwLztH3idPzl6h77P+46fhpgpSg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796867372;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=sGrpswKdslhtwE4aeERr8TE+ikFT2r7TYoW113cWMts=;
	b=e4q+umDahLVpnXlaU3VLzq434rlr2CXgr4HVZ/cx2oGxbFU0kaww9SZxfe2o+gIddm+m
	 1qqUVoNjQG3L7o5WyS4qnkGuSAAnu/q7LKbTCTE0gvzhFG29lYVPh4/vCj1ZYDDYYe924
	 My9YWhGb4ApHLKD8wpTYiuk3ertbWFqXJjsPPhN6G+R/HFvRJKckQR9ZSfqK/PWDJpvgw
	 ESsDFF6601cdS8dODiJBzxU+b/b0s+KhFCz9zbOSQbvcnPo0vebpMuErzYbxzc3JbDFeA
	 Ch+LE9e7l6vJNSn8zJxreZVC3ublyvYIkGnGI0MwIsARBtS8d2q32oheR1Stn+rvBhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rfl6OVom;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hs00VFE1;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8D212606A33F
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:49:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8D212606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=rfl6OVom;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hs00VFE1
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id C6DEB1D00212
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 20:49:30 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 20:49:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796867370; x=1796953770; bh=sGrpswKdsl
	htwE4aeERr8TE+ikFT2r7TYoW113cWMts=; b=rfl6OVomWsxkOW0sjAs3CiQiwD
	mSPfStSdilFVxODZqVdOV8dGUHJmmTbULh/BKcumLAThnIvracVCLIvQN6bp31Ic
	h9Y7Tdbb6MAnd1+lmGIRT4VbuCdSr9iTnJ76PPbgaNUgaNsF7Emw2JSgZUmdeaf5
	mK/hbHpa6x+XxVUjN3uocC/5H6x+rlDY3FHc1gLUAtiT5TIyNf58/dtKaGp3d5A3
	36KhcmQpxZNfpDqt7P8GM5M5CD2Ur9Vj3XH9lS9EeW5Gvx5uVh1AG2SxUEVPNPWi
	AedkS0MUqdgvAnYhlxhKy6cuKCq+oPaCpgG/66jI+XrljE28K2OCgSAuSrlA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796867370; x=1796953770; bh=sGrpswKdslhtwE4aeERr8TE+ikFT2r7TYoW
	113cWMts=; b=Hs00VFE13qXkphBQRvjgteFBBuP8sHvhQtXYYOsj9aZx+jEWK5W
	xHK3+/OFJUBe23VFrp9IPuDuLHLYBjTs/6652oibD91HwSbUj9oWLsfgDqBdR2AV
	993DyAyqa8v4l2CLXpuSGAEKqg9vJ3Hrg752511Wnx12MDbg6uJqfch9MZSwWUCV
	0xqL/oIlLQJNjw+LWReY8Bve+DcMzPP+oM9xEuCd/NiCHnuBOMmmmvH1Lg//5GrT
	X15c1kyh0S5SYDl98Css1s9v8uS4IwY+DNxtl/AXQwllULlJH4nPM6/Vs/vie13K
	9RVBAPvddXn91bjPymFGJ1rjh8HAj7NfXKg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796867370; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Ebo2cVsIzTH9CKNNGoL5VbR1EwNVXp7/6YKsJmVQakzzQ7Q
	FvZpPDwKDwKvHMJkkr+tngsyCCwqLLzNw0IET2CoKx3zwmx7KBBiqYPtzWNBjH0M
	+GUupewfAYuK2PbERS8xtzsD9pLmx9A3mfePfqFy3XHtt/S1sTua7Wf/8reW5nf5
	Tr/oEXHbvu+TWB/MFrj8oLTq0g1zvNyhCTKT14Mb7+5D5gPGAKzvvBPddNwDBPfu
	nECGTXqzCCaqxxwtlOhTI5C5lEjBYLREjPnuRuSKDP9IqQiIk+wH0MgmwEFsP44G
	zYKEASdGDDRCM1HYrhr+3maCprRcf6AWI3sUYyg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:CR0yEn5rY6CUyieWJB1dSlAPmzTCokKNawLO3dnPCOQ=:DV1mvQc2tK+wDlx1fMJ23i3LjHxc9F7cI9+a4SGYeSs=;
X-ME-Sender: <xms:KgUaaxtd4_pXc4P-PFgHiSTiKuPVfTYsvpdDGs8EW50bQBnvsZ_N_w>
    <xme:KgUaax7eKgnwF5ZnG0ynH6tVP6G0NiO6XUb4w_dRM94Mf7ury6OfIXBpKz_hQ_6VJ
    fsvkYsNP0FUChuTRjLt-2HrqTypU81SVKiwDGRHfOvMFlso1YrH-Q>
X-ME-Received: <xmr:KgUaayKP9WblWBrmMWzVBOEpneWye_tS2swhPeBGUXUTSAozwvQZdx-vWvPzf9kFfrpV8A4Gr8Qx8_IlblE4mX6XIBs1GQo0dyzO>
X-ME-Proxy-Cause: dmFkZTFHSSZpGra6PwE8ssTMsCTvzT4uLJcWY1TB08LD1SCL0sJi2mbzKJ1ye/cOmvgaBX
    9weATUEjEUk7frvzWuk9c/AiC1xmchkc65AyfxaWosnpolfukRFuhy0EYPyGI6PoeNPOeY
    tISg6Qwb2f+5/Vb2IeNttZ8/CBGQQJ8EaLEVlZmSvFlrH8BjoXDo3cSiwQTpOO5Gngjf3c
    /jrrpr+ngIA3Jnmw117+0Cv61jMIr134IWpXQiGEaDRVzafbqwTIa2B6SjeGVXpHczdoIk
    AmRWIr+tcXeMPYsWrffFnsIRqADlp3s8Z6NnVyG76hBcY1IMyrsStQjDe9+w6QcQ30I+k0
    9R45MIWQZfFVB1YggEfg+YdhLwpiKnH4IYpFcnA4Y+/MiPBqsb52fE/lsc4jNtWN6I8og8
    zHdVBo73fn4LlXm3MXeRhXf6tq4esiV1GukPa5pE2LQTw6CQFp3RaNvJNd5AsEsRneHrR5
    jI32bg9AwoU3PonYbpPFWu8UZCwUeIws8gC7QZmEGwO6FMwjHR92DiXDAFihNBSoqb0LAH
    V+PpbrdOkPycCZ24UGNFPLpe0BwhL1FanadWyCDqymU+UFCb34oelrZKv5I4XWXXy7hIoU
    4kzU0TdqGkIABlnF4orBoSkBKBE983BiBk90J6o/jmdZJrzdnLD2Q7yfpOaQ
X-ME-Proxy: <xmx:KgUaax4BSc0A3nCPSklCMQ73Uv_C5oMkhIJFR3vNvL_s9O6ArKnBrw>
    <xmx:KgUaa1zpH3UY521zhq8ITPTtwpDxSuPkMPMgsf4P3U5onSf_nSGh7g>
    <xmx:KgUaa1aFoH2fxIRk42t2pri_GHuVt-yhuPeajK6vHvA8lA1kRotkUw>
    <xmx:KgUaa3QTP6K4d33wgdyXYM2zPMqKF6qOb-B7mOO8kc6TX9zKYKp-qg>
    <xmx:KgUaa-kbhvzDRTA9O7j9Lm1KuTOOTi1_5XAbI9pWz6Otz4V5veooov0u>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 20:49:30 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Johannes Sixt <j6t@kdbg.org>
Cc: Git Mailing List <git@vger.kernel.org>
Subject: Re: [GIT PULL] git-gui: Afrikaans, Bulgarian, Japanese translations
In-Reply-To: <2b10360c-9a64-4593-bc82-d785469abe62@kdbg.org> (Johannes Sixt's
	message of "Wed, 9 Dec 2026 10:27:09 +0100")
References: <2b10360c-9a64-4593-bc82-d785469abe62@kdbg.org>
Date: Thu, 10 Dec 2026 10:49:28 +0900
Message-ID: <xmqqecbprjkn.fsf@gitster.g>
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

> The following changes since commit 5dcb97869546d600a114ef422a135e2e909c923c:
>
>   Merge branch 'master' of github.com:alshopov/git-gui (2026-07-16 11:05:03 +0200)
>
> are available in the Git repository at:
>
>   https://github.com/j6t/git-gui.git master
>
> for you to fetch changes up to 37a93f518b4b52492acebe39b1ea6a7b939d37c8:
>
>   Merge branch 'master' of https://github.com/alshopov/git-gui (2026-12-07 21:33:38 +0100)

Thanks.  Pulled.
