Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796884085;
	b=JrSI6jAwqkNInPiN/33t5Qte6PaZJUNS5oBgX9SeebEF5VvKjy5boZW0THI0abSFSB82
	 87k8l6H2blkqCqurUdzwJFkz1eVvqGofYn18QyNHXDDa/dipZlYDhwY3VMO5tiXVhIfn0
	 u0qYwoHKPZC2rnA7PF78twPIpumQL+plttEebQAxEF4REJ+H7g+iGt3UDhNkFOblqWWQO
	 FYLdBA6yCHDv+QTNqMve+17Yqwf4OLhfTcITZBoRIxZ268F0hLftpj882BXvm3N7BgAPr
	 F9WBTXS7tu7Kjsi9hK36D3rcBfnZm+o2+UglZqGl0S+JROm97gwwnOl04hg8zqYk5jg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796884085;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=inoArcFqW6z+OH1iYD6lNoBSrtg2LnorLeuMEDgTF9I=;
	b=dWqoziGEdA7i9YVM6oAyQgyWMOfnt0KVbZfmwo/4m9sgpKSJ6IRFt0AmQQHJQt9wHZhy
	 ioYsOgWfKWQ4tCdZc5lnGP3tB9ZkPcU5Y4CgNdnSFRF+X+1SF1Pu7XG9gb0j6KLRPjmdY
	 HErUDMxG3NS8ZwpgZLQxgyXFH035sjM9s6cnBwfboeh61brs3jezx9gzIYBl6fklbEfl/
	 CcRvqjrY1Br9grsLPBdqEbZu6FZsCDpWIV+pNkFkwrbAssvAvRNdEZvg/Z9cgxRGJsSif
	 oQTUa30233M26NvzflwwGRRib5vWHt+4zv67UobcIZGmQjO+cB+EcqV4hPFlGmPt7uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=O0FI46RE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B+Veao1W;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6786E606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 06:28:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6786E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=O0FI46RE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=B+Veao1W
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.stl.internal (Postfix) with ESMTP id CCF2B1D00153
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 01:28:03 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Thu, 10 Dec 2026 01:28:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796884083; x=1796970483; bh=inoArcFqW6
	z+OH1iYD6lNoBSrtg2LnorLeuMEDgTF9I=; b=O0FI46REFVaCl7DxN7viVyZnVE
	x/+Sn3EYNQerxuOArIkEkgtwr+QYwoeue2VncmAd0+7oFrqDL/7VkdlW59nG8aP2
	nFYWMlGAcpUD3l67mZKmAe3alEpe3i9xOruHk9ktyXv2slXxk5xdKxcCY2NZ43pY
	p+sVpxCeN0wq977eYTEJlgzHkgpghmjvZM2ZSabPF8sW0VboHNFf7GZ0jHcE722n
	pOSKUJUgdshiPF2nqkSFh28t/gTeg1XTkVMcWABRohDrQ9sec8jntUR4U2Qs3jj1
	EbJm+dcYJO+kaa0jfnyRxEVbYokTKfoP2fsm/r7nqrweLtJixP1yyeNMlVTA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796884083; x=1796970483; bh=inoArcFqW6z+OH1iYD6lNoBSrtg2LnorLeu
	MEDgTF9I=; b=B+Veao1W7e36le7YPoZV/K4HVZEsJf0qEpJ6oJIrxn6usVWTBLY
	PiSy5beTStlquP6dkeEug6+tVuvbNFd0SBK3cZwaKm3lifhxs+iiGiTr84S1KO57
	rGXFgZQdplac3d6RrItnV2HNqljNqMkIy62F7nSfwDRfc8KG9ti4P2ZlsPA0lltn
	bXUOztAxODevDLgkadpOt0Dq6tUupo2ayxr1iMqjFFQwsuiMmZ3XhdVZauoR+F5E
	hwA9hZvTpMpPl5dLHR0icKUwcUSYf/e0kLCW3r1fqOWry+Wu+auoTAbivNtECttV
	KeygLnqJxOekrAgLmxXFhXQAnl0m9Y9JxjQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796884083; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VhB5TI01v3MoZo22Szdn78yeEQC8F/+fwgOQ/BML43hlsGM
	T/yNz8g71pU6UYqtxv5knDMPz45N/KPtjyObSOFYOVXtFdWTXFNSgkjctxnxmrCa
	hLytMFBe/jS4SA0T/pTHcUg0gSs9pepOzZ8MI7L6Cm8gaK8OVYNt4rdIN7k9777w
	DxgDSW7jWZaoRy/mV2b35UgDG3Nfz1bai6hRmudEmkBFKe6QhIMJ5EfLW3l9ii04
	o/izvS9dNYZH1j6ZFSBCZM474jiyyi9gqxYKVyvfuDOQmvD2+727WznyD7rfWBc5
	Ojl6mu+G5nwd1kd8gDj9oyzQQvpvnMiliJO5uSQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:UbHWajIO8WWBlsx0Ubj/bY3wevN/d93m3LUBAgPqX70=:9sSIDf6MddFi+zRDfZPtIruzjqrJGzhcp1Oqq/JWOvk=;
X-ME-Sender: <xms:c0Yaa2o4WvZZn7iFziSLvOSkHKKiLVCIA-L-ykCm4eHF7iAa-z4_fg>
    <xme:c0Yaa8E4o5KVA6aB5_S4OfMSBtTb03-fvUly176yu0TMr1JCmdAc5kIlRMKL6oJQD
    MKyxBiT3LROPzqJpieUgDutM1T0XdJZkUiARmkc9aO7AM-ir3ibvl4>
X-ME-Received: <xmr:c0Yaa4mY5viPcJvsyudMVgCIQMrXFICVXK53U7oAGtFm23Go11pqAOSLmgHQSm5c2rbpwTOVo2xPibrSmPFGOlRPvGocjbwY2_a6>
X-ME-Proxy-Cause: dmFkZTF2BG9VqMbpEjMVRvjSusQyKS3yvmvTsmlpd9BpqJEU4tgGnj5oixWveyyGalVDUQ
    pNZX4cySUBbxrd+FK0ZsEvnWfwoaXPNinwyZ7oGcoErzOHtZ0AB2KGp4I2NZWMg97JA2LS
    fg/wH/rixJnQ1TJY6neYFdq0uG2jxvfsh3MLNFKScS4tol18nRiSqV38gyd8HoRRWx4b9B
    4rDjQXwFSPuL2lPThjkMHxVsDRCsZ6M3ACowwuvI2qt/X4uOq1nCFXntuZPbPxIIz7qyuR
    pl7fHENDMRm9h2/mf/qEXdwX3AexdLgRVcLlxiPEQ5EzLe2Y0t2veCoFyN5njUyfTj+xb0
    sZBmvLbr5oA1rOtTdzKCZZZgR//NeL8u6dn48Ppuyem8Y0bPVgSFBTAUvtFlidShYR/kod
    Fq49ZTppGYziSPhYm+KhBbp1zzZ4LzvUOLsMYAg+GTQ8zTrq8V4VnRPUxeXuGYsx9KHeVe
    pQ+ha1D661XOVH1dw5VeBo6fy0QyFZWyNawPj2PG/810ibWU+qVj0bfJteFIbr0A07O4jd
    ktjPF5E2qrfPA1DiKvR7GVdVcRRe96HARjJtcrECe1sJ8QyvIyuqJ05nRo6yfVps8FFr6S
    QNeKxf8QJWoHaNTDemb7uTy57GebID+6pJ/duRgyFsERMn2479fEG/iPzvbQ
X-ME-Proxy: <xmx:c0Yaa_mLUHz8HZoFHY1ngxAhTY73TbO5lYFWPVqD23ZWV6bggCCa8A>
    <xmx:c0Yaa5vK-q1mhRmqcOi22okQjf4KSTv5gZRFEtaFJdQm-qnL8NBUqw>
    <xmx:c0YaaykHRaGMsuJcJw0bVqK-GU51C_iFUI3MuL6CFSdxp1BlwOjl_Q>
    <xmx:c0Yaa0vscUQM4DHq5DCqXGxJ_dIvjr1COTC7Z87uOyAyCjGlW5NHQw>
    <xmx:c0Yaa0H-ZUiGimxleth_UQH3wFTDD42zUuPrTVuy6lmDPJGf1bfMC-sW>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 01:28:03 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Johannes Welsch <johannes.welsch@googlemail.com>
Cc: git@vger.kernel.org
Subject: Re: [RFC] git branch: add -s/--switch to create and switch to a new
 branch
In-Reply-To: <CA++gwovNFc-stxHWBAiY3wgSmhHdU9CdQKKMX=FrqznmBcb1pw@mail.gmail.com>
	(Johannes Welsch's message of "Mon, 7 Dec 2026 13:26:55 +0100")
References: <CA++gwosYFaOLD5nZjKUUFtp1ryezikqAsD6vu=uqBzOwyszASw@mail.gmail.com>
	<xmqq7bit7l68.fsf@gitster.g>
	<CA++gwovNFc-stxHWBAiY3wgSmhHdU9CdQKKMX=FrqznmBcb1pw@mail.gmail.com>
Date: Thu, 10 Dec 2026 15:28:01 +0900
Message-ID: <xmqqo6atmyz2.fsf@gitster.g>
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

Johannes Welsch <johannes.welsch@googlemail.com> writes:

> You could have asked them why the checkout command wasn't sufficient
> back then when they created git switch, yet it was created.

> The problem with git switch is the same: "git switch -c" is where the
> mind tells me something like "I'll drive to that city which hasn't
> been built yet" or "Let me open this Word document, which does not
> exist yet". It's bad for newcomers.

I do not think the point of "switch" was to improve the "create a new
branch and check it out" experience over what "checkout" has been
offering back then at all, so I am not sure what parallel you want to
draw by bringing it up.

"switch" was created for an explicit single purpose and nothing else,
which is to allow folks who felt "checkout" that allowed you (1) to
checkout an entire branch so that you can work on it and build on it,
and also (2) to checkout individual paths so that you can use those
contents from other commits to help you grow your current branch, was
too overloaded.  "switch" can only do (1), and "restore" that can only
do (2) was also introduced to complement it.
