Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796999693;
	b=2ACuZJ/Xwv7ApJ9XGFfeD97SxGeLWEIyg1hhJiKMFRouq80Wz412o7J1RXzB+wQUuF/+
	 re75wLpEPJuLTls5NTuefo3Ys3isL3OGLPEjwQ8zliKF31rzlM82AbNYzKdJAqpvV4QgF
	 5Y5ozZodclm8PU+UBZUWeR+Ne+Al8pPjKCH3v/73SMxVl6y8Zn+sBQt3Gg1JBmmJuLW5e
	 p7eFFEdcCBDE+VaCVAgmmwbeFkOk34M0LHxNXDvRsswpZATxpFzGLEAq9msLwHbtxba1j
	 uM0eSuMUh33OKwxyH1hUMKFWM0dzvbe6saA4JPEHUqtuphtEb/jUxqS5WCIUNZIMJIw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796999693;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=IFgNUYGOiw4xIBKxSJQz02nEbzEYJZYUbxZFH2CS+yc=;
	b=pqr20M8k8Sy2rHfevqPpIayWX+1qj5n2Wqa8CoWIlzgL+woiVOu43dtX6/Dn/pj2Mw4y
	 X2xaLVnYZUf6cSklpuiDGCX/z7OGcSQvipKPON0hOFFUnFnt3JP1Sjnyf11mldLyNJJVL
	 rTXRoWHU46Y8+CSL3J6yg1kE5MHKZCNhR3DAykT5L82T0LFFuvscQUguFEofCFr5KVjbp
	 RC5DHD4xr4zBbt8flzCZThDRDGEhcXN27vABiiCknAISQLP7q58BNfJt88tq01PuPak+c
	 BSH9Dq70Tx3+9G7PeC9DTX5uOwX2kk0ENy/IwzqK7Q9xRUl2fYvFSE+IBhPFIEhr0/A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Kt+WSUvR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fUcDCkUz;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A5B6D606A33F
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:34:52 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A5B6D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Kt+WSUvR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=fUcDCkUz
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DFC9814001AC
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 09:34:51 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Fri, 11 Dec 2026 09:34:51 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796999691; x=1797086091; bh=IFgNUYGOiw
	4xIBKxSJQz02nEbzEYJZYUbxZFH2CS+yc=; b=Kt+WSUvRa/3xi60TSL9NDiiClM
	HklHkPpK+a9YYMuGHrdOis+TDBlrNaYKvc/GSpTUFEG0appZfZtMiylW8Fs67AsD
	xBumY105gWtbrc0IWZ4Oh0BZsoREBMVRx0SV0EZp8HcD6DIqlAYcn9QNKZur5i/R
	MEu5AhVSWxOf82Y4zh6A1nkT6WFAbd/rxNt0OTHOU/sleV0CNbqo6ZP6XwLvb6vR
	fqH9aaNE+ZOVkHYXEwAwRbsW1j1K8MGxeuxRXwc1/CP+1MQG8GI/Izjss9fT51Io
	EsRWZ/Wdp9chG9FR5ISCGtNI9kM1vb7KKM31i/2dZJCIArTXyWuwfFKXJu8Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796999691; x=1797086091; bh=IFgNUYGOiw4xIBKxSJQz02nEbzEYJZYUbxZ
	FH2CS+yc=; b=fUcDCkUz+HvB42xzVE1O4M2D16p3vdwGdHM+bx5W2nqB1Rcnd7a
	81VvjCXxLS8bnI5GhP+1m7IimqmOF19ROlponezqcl4RSYrMjOqpy66JxAebhQT6
	Vbh6BL6HTU1qLIzgRKe5zh/Ld01lPrBwRmLSxJ3ISDN0Wr1WcfiJsoiP0+43NFrg
	k4nKAi9vvmIVEY659FBGLNZOQcW2TuM0iTMy77sCo4oXZSKgMDIrlE53SQfFCDZz
	KBqXRIdu6ne5FaXXpAEvdNidVO5fsvxz6noMH4g6gwH3PeGqAH8ANh7O8w2jxiTD
	5rmWcAueKgqyR6qPD+qoGxFEftde6OZ0ung==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796999691; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:DgBLybQ1NtKtVSgD3v9f62yjMaLGE0egFNh6VKCWIa5EzKL
	7tFvizrxbdrfh9byxQlZfSbr72Xf1KjdgLUyr0JCg0ZlWC37oc0iuXUVmGVpffY+
	gH+9gPjOFqjvuSmW//x/gI/8hRa8wepbH8f0WWSGw/LFDGmVPouvGvB4QvIDJ2DO
	jhy1M4j2NZGiP/Q6mq3e+6lgxRSRsHWCNPK3iKmr51s6v/wLKZjdgwZZmp1mk0xs
	xl94O5Fd04h5umGME4M4ChYJRztYZuh4JKnxsTCsHiNXcSzBsc6XEPO4Dio+A5XP
	TYJcSocx07qPl/AiSm5iqkn405dlh3ZUnlTwjSg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:BEW+oL1vPeMeF9vctUH3VgZKYaaTZzGzhJwIVe+B41Q=:UGsICoH1wCJzkB7mgDLEw8wcYQP+gjXDnACpMk91JUI=;
X-ME-Sender: <xms:Cwoca8sG0Bd9pCRl68KtQv8dbquc2d47XAuKJ_L5XbCM-m_XOcNVRw>
    <xme:Cwoca4hBOuVsLlkTH_GMbGI1vmKHNtqi8toXMVPeGXz9piTKv8LuKCVkoYSyTdvgm
    fzx5M3l2JJlI385IDHkkdczWx_CFOXVqnLCuIh3JqeMaoDsNGjlHnw>
X-ME-Received: <xmr:Cwoca9_Umt1qYAHDSsOYZ8xaonSmGXwJ5Gbdm8g8tOc6F_cBmZ9__jsUkHGVz_9XzRW7UAOStaWdqKYRrW-nAujXvPKrOYmJn1gd>
X-ME-Proxy-Cause: dmFkZTFPD2qjAh4cpWzt94TkUNWYiu6Ljdo5yWzUnjMVFx8BCPMdrLHVabbjW5Mo3YoDSd
    Yc/csgQFCS8c4AOgk0KxQ3fcQTFMspDf7n6CN93XAkdnF8JbaBc3mMz6dl3S8pYE6lpFWL
    LMJKfPuPmFtutwX51md9iBbu8345wGat8uCh8n9lnylm8zbXjhwI4v19KmIDxr6jP6LON9
    f+PHIgIdm7Nn4jKnl0fs+oEQkQWdNb9QsXoAJbV+POQpREBxX8sYgboBMlqPe3qG9Ntw4V
    DFH6U6aSLv2F2S6ij/Fnc2yK+gpPzIHXXpjOy190KGPsQeWFP+6zKHycDDRD8lNH7+S/Tp
    El/2VvKRALl18kpi4m20AWl3xOYCvcMTHLrwtXE/dxfHN/5NPprasuiMMS6J8JYfmJL6ot
    oHsrIPvTpGIHZMlhThKS0U1vyxsr6Db202pIYnOi8oVvd5QewsiEONdQfy8QsGyQw1HFwb
    w3mKZojg0IazEJnB1Bt/8Td8vH+4Lnl6ID8m+V0s4us9C2BBBLmozrWpduPQu4Wlaagqpm
    kZZz96aMMflPxJi2Sxwksmxn7/9fspfYKsi2dn9Ckm7zsVKMIkWlisqRSzS++cZ1iD4Qmy
    LdCL04nAqyOV4wEs1JcpUBzAqTRmZeN5+6RGT/HCVjKBUdpGU6qt1uSO6m4Q
X-ME-Proxy: <xmx:Cwoca7saqoprRv20HkqMvLpIiVEHL5_jjlQuoum0rFoChuHwMX74LQ>
    <xmx:CwocaxryE9WzYWD_aT1w-EZStMzvcDnWqXUkClo08isxkFclz7vEJw>
    <xmx:Cwoca_pusUFfSn2i1PiSPIUjrPeeyiTAw_L8bC-qQFXCZ3Q3_qc3Ww>
    <xmx:CwocawYtfP9Nt47QDeE4YsSgJTffBnKFlKN6XC-GikwQtBXfwHtBDA>
    <xmx:Cwoca6ZD-neD0CV8fUkBiHcBVZSneALjdH1fSYLdF4oRcvKx0xxjsRWI>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 11 Dec 2026 09:34:50 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Antoni Borowski
 <antekborowski11@gmail.com>,  =?utf-8?Q?Jean-No=C3=ABl?= Avila
 <jn.avila@free.fr>,  Eric
 Sunshine <sunshine@sunshineco.com>,  Elijah Newren <newren@gmail.com>
Subject: Re: [PATCH v2] describe: document and test the --debug option
In-Reply-To: <e80a7838ebb2f239114a0b590ae252e13f80be62.1796972048.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Fri, 11 Dec 2026 08:03:49 +0100")
References: <20261209122433.741887-1-gitter.spiros@gmail.com>
	<e80a7838ebb2f239114a0b590ae252e13f80be62.1796972048.git.gitter.spiros@gmail.com>
Date: Fri, 11 Dec 2026 23:34:49 +0900
Message-ID: <xmqqo6aransm.fsf@gitster.g>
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

> Junio, about exposing the candidates more explicitly and leaving
> --debug to developers, I think that would be a separate piece of
> work. This patch only documents what --debug does today, and since
> the text says the format is not stable, it does not get in the way
> of such a change.

Oh, you are absolutely correct.  Even if we later add a feature that
lets users discover the internals of candidate selection, what you wrote
for the '--debug' option will still be true and useful.

Thanks.
