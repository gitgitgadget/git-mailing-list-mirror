Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796137080;
	b=wooT7oCHI7WAEvtv3bySoiuKFoRmIGECygYU1g4avpW5qyx2EdA+4UrlXwNqU0BcQPNn
	 X0GB1MjetBZtsTJI6Bdr69UKtQcSPpIGT61phWxksZBQTF+kVzAY56zMCbVo7EJ0Hjo/V
	 xmykQWpYnZq0kBLm8/ZljQCS19Tirv7MNupoYnqOllMLgsW2/2V5yUEMd9/JWH6NcZ4wT
	 Phm578lt0RsZQUniX63pP7PBNUZTz9TZCukAQJTHu/RC8MbxPQQJsriYCgoRQKTuieujx
	 CXMCJXyo6kwY58JKXsFw4wf3cFrg7Yr1w5d1DGm5hws2cllIMioMbaCmJoMH/u0DVWw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796137080;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:In-Reply-To;
	bh=Fj8Kz6cmaizAuNgToVqNDaeMaY5oaZVjJDCyyyaAv/g=;
	b=V7I8KcPvAw87UTz+RnJaIrlZJzMImirI0fqlcf32hXDdG76TzHnGp8odeV1ouCwukBAC
	 JruiEInokF1JxpAaXrN+Ic3FTioFX5vbtkeoF5oslhB39g2fop6PC211DXefFd+oV2iko
	 7HORi8gVOVp/O3ckwfzBF7sgfTYZaiQ9RHcrzuTK/ireLqg16hbclMeXrl4UP4uMGetK3
	 GCsa2yHKWuDb9YLWC8nlFLKMH73QdS6RXtG4mf4lOfVwRAFFAGNhYiEr1RHCV0dVfFJTg
	 3FPBFCaDNNA4mpF9hJU1CZ1plQmddXA5mK2DqDQl7GxelMlnWEoaew4bdSLp691rfYA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=AZis33lc;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="H/sWuVKv";
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2FF1606A32D
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 14:57:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2FF1606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=AZis33lc;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=H/sWuVKv
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 37B877A055A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 09:57:59 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Tue, 01 Dec 2026 09:57:59 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1796137078; x=1796223478; bh=Fj8Kz6cmai
	zAuNgToVqNDaeMaY5oaZVjJDCyyyaAv/g=; b=AZis33lceqPbt7Pz5MNtN4Ii/d
	e9grPxjEpEDAs9nj+H5NFD5Fm070uyc/xWJh3aNxbWi/m/AGu6CMgDvB9mUjdDGR
	qb2omiMcAnidPllVCzRIFKbabnusLqEib1I0dD8GMNOZBqmdlxOx2e9zChrr5Q2g
	z0fd9wTu2XYtRoA9Pl26FI0Q4HCNsm2BA8ktl2fHKcijQVY4DE40oNsZX1woM4Xk
	cextoy1pLUSzcG4cRX6T+3sDbiXM3d14fxD6fPp0e5NbG1n3okgbu9d1fqCmTsbl
	XTcyKm3awAyNk/L6WlDpVAPpW8xF5qgheSTl1/fNUJF0TcvjIANW6mWS90LA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796137078; x=1796223478; bh=Fj8Kz6cmaizAuNgToVqNDaeMaY5oaZVjJDC
	yyyaAv/g=; b=H/sWuVKvQwR3+IiI83tWR/hLi/7IISaQQ2pebzTjh1/jM2cq0UD
	jmnWBIK1dT16zPG+8ThgTxnUzKnXX7gvKmfCa7hdKCUPPVB/ylyhyFyMMkFystm3
	P9NU8pHTQW9Tz8jmkSrVYbBzl5bOU4AvrIXDC/RoaDC5+kNLDlHpB6IP2NdowJo6
	6vqv6m7XoOhE45JuR/eLMYaHH+agFq6+vS1mFSyaoO/OwSWGiW+Tbhqzuq6mm3i/
	Pa95utdTThKF3hbwOhgj2doSmlGs4wCKx/X8SfNk/rHJC94jeMptYo5JLEJGOFHC
	WyzOAOUhDcpAhAUKMXEme79IjqkASzXMG3w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796137078; d=pobox.com;
	mf=PHRtekBwb2JveC5jb20+; rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:GGlCzAnV3hBH+Ntkp8uoUWxiqM2GVusnAP7Jzz8ocvPKUsq
	ejku/mvp/ZOqQYKy6D7p+VrOl6Xe8rmX6tla7qT+kObnCoXP8ER2FhA647Fg1gpB
	C8qd6LOk+Wl+T2ht5HOUpH+OPQVZrg/qzXnC0bqv948zDCwJbgP9UzeVn6eqRrNF
	blh6olM5Bn/pdo0dz8llb5wruJZ6HxnLJKhWQ9pkSGDjJ42gMrvgiD4Nogfzihq0
	EvpPG3zd6/cqJGYQGGlQqvxI1UCX+IrtPR6H4nckeRiQv1UWCRRyzqPhNn/1brCg
	g6yiWpVQrlDz/bGgqPuAKDaINZVmbQaD5JpR+Lg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:RFn2GfyxfRAQnfWsGOKyrJDJS8Ul0MJNtaM1Vbpr144=:M1wATBVlIA1uxGyS+fNv6rK0D9IUIE0BQKZbM4aYKHk=;
X-ME-Sender: <xms:duAOayoy2zfIQktib1eN7uZ8UAAWlE8S-3W7i0Palx15B6pZV62O8w>
    <xme:duAOa2q3sTpagAWBOYL7O8-Zojmiv4CsF8B8J_rW196TzLKje0NwiwZRWuiL0t0YR
    fPXtctIlH-pglgYCODw-VPbFi05NDtJBblmoFy7RjtvbSUBlCXrsAs>
X-ME-Received: <xmr:duAOa01Kdd7flqeyFCFBb5HVjuicrmhoNyxqolm9-nVMyDsxFgOoWIR7-x7NWSXnfJHr_-28y5LJrw1QKaMNohkrqoNOYSLTjNGB5eexSc_RSefV0EkpCyM>
X-ME-Proxy-Cause: dmFkZTESUYXy6EoiOtYDR1urv4Iaz5vOn41xvqUK/ra7q8VYhmXzHkLaJedb58ETg6xyn/
    ksT12wp6E+HnznUktybvOPCCVaXk1l/xkCvwSnzm2vVNa69P75RLlB70U8Nsyi+UsKLOpF
    0i53mFB0usMuhaSKdd4nfR8DpZ+6WaKi32q11CU6c+3BvHz9qwOR/y/xVoC0xM9apzskS7
    bHpmCIlwgG9l3ECrzN4wIbaJcabgvFkOW68s79jBg2n9qwpSFlKxp6LZI1J6DWmxmXHz9O
    fOLcWzFIefXCshINbMNMbQQYq+zVoZXiaoKcEWOWyQa92q1pwrCokpL93lD89cmrQX2bZL
    diDy26cxbCs6VTljH6iY8uqZlWoXIHD12V5zICfkQwDR7NX2id8wplN2+4nvvDhea/y3q6
    ANAwi4eyzXKD1hrjMVO0DGafdlW2X5gLbASoXMVnRjp/MoQ0y2cQ1nIrX4tdt0gO8xKcvd
    PEQpRyUMfP17UsJDtzR1vlcSIsEpER8y+kA/z5yt7ELawi7kP2JiTddYGvIUspFXjE6jEP
    CewHGDDxgdt1kZV7F4H9UoBG4FyjasymKT0rLVXTrz82XoO0vNSld82shWYWM8XZ7/U/pX
    yp19YXIZv4+rC2ax86xVcggbN6yS+BcmNU88yGd1zEri5Of6mzlmhTz6vW7w
X-ME-Proxy: <xmx:duAOa9AZiIXf562qKgHMYZ6AX8bcDTrwsjvdTirQCMTSWvU_FqtVsw>
    <xmx:duAOa0dbqjdswbZUo3yV5nLlQcvQRbQQdPTFj9pdlA8XkG_Cfy0rmA>
    <xmx:duAOa6iSlhbwmKhusIR4Y0Uz83QDjOaKOLrhVQGRrLjDN7q5dby4pg>
    <xmx:duAOa0oUVKTOeXQIjKLMaAmqsPZoay_szYpc-b6T_nk098m_oCH1Zw>
    <xmx:duAOa2CdloADUgeGLblv76_zBgQNyRApGn1frnoavMHJdWLFBR3ScWLd>
Feedback-ID: ia13843cf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 09:57:58 -0500 (EST)
Date: Tue, 1 Dec 2026 09:57:56 -0500
From: Todd Zullinger <tmz@pobox.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [ANNOUNCE] Git v2.98.0-rc0
Message-ID: <20261201145756.whRVadoK@teonanacatl.net>
References: <xmqqbj768c6x.fsf@gitster.g>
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
In-Reply-To: <xmqqbj768c6x.fsf@gitster.g>

Junio C Hamano wrote:
> An early preview release Git v2.98.0-rc0 is now available for
> testing at the usual places.

I usually only mention when a release candidate has issues,
but here's a report that 2.98.0-rc0 builds and passes all
the tests (in what is still pretty close to the Fedora
packaging) for all supported Fedora and RHEL/Rocky/Alma
releases.

    All tests successful.
    Files=1064, Tests=34930, 40 wallclock secs ( 6.15 usr
    1.52 sys + 353.69 cusr 507.47 csys = 868.83 CPU)
    Result: PASS

I also tested builds using WITH_BREAKING_CHANGES=1.

Mostly, this is similar to what we get from the CI jobs, but
it does run a good many more tests than CI and adds several
architectures which are not included in CI.  The builds on
s390x have caught endianess issues a few times in the past.

If anyone's *really* curious, here are the build logs (and
packages).  I think these will stick around for a week or
so.

Without WITH_BREAKING_CHANGES=1:

    F46: https://koji.fedoraproject.org/koji/taskinfo?taskID=152863386
    F45: https://koji.fedoraproject.org/koji/taskinfo?taskID=152863387
    F44: https://koji.fedoraproject.org/koji/taskinfo?taskID=152863389
    EL10: https://koji.fedoraproject.org/koji/taskinfo?taskID=152863390
    EL9: https://koji.fedoraproject.org/koji/taskinfo?taskID=152863398
    EL8: https://koji.fedoraproject.org/koji/taskinfo?taskID=152863402

With WITH_BREAKING_CHANGES=1:

    F46: https://koji.fedoraproject.org/koji/taskinfo?taskID=152877531
    F45: https://koji.fedoraproject.org/koji/taskinfo?taskID=152877536
    F44: https://koji.fedoraproject.org/koji/taskinfo?taskID=152877539
    EL10: https://koji.fedoraproject.org/koji/taskinfo?taskID=152877541
    EL9: https://koji.fedoraproject.org/koji/taskinfo?taskID=152877543
    EL8: https://koji.fedoraproject.org/koji/taskinfo?taskID=152878954

-- 
Todd
