Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797516188;
	b=dxrtpgD/EfCYTVZxrE38ePaziZhCrye3NvS0EA+DEi5evool3viNQ79/Pv4VKOKuYdoG
	 Ec7Tk+x19LuQfSxH3d1Jk89pQNvYjzqEs3j7MnmvJhlUB53zJ2GkJUK3166DDHurQ796+
	 4N/y65/dDkBoXJs5oRraBieJuYJJDXLVBWwk01gu+wG3Q4Z2V06hhx9Ij4DYYc1T2gyYZ
	 Rj9PoepPiMS6EoR3cutDBz9sZflmUu9zaBKksPycnWA9hT527SOEX4IR9MP8+zC2qd+MV
	 SRHVffAiwB/j6XS5Y1HL4rh+CdIb/jcOTiTA7Dxgm+piNbd7xMKREsT30KBAxX0EtkQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797516188;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=B0jdJYwOcZCuZxBOvQ94CkStt9JMxA5I7m8b5EbXiFE=;
	b=mdgBTu45EPYGwYK0NFGuDBGr8J9S41JKVZlmxK+J1AGxK4qctZaVJKoQpXaH9WwoaBoG
	 mB4EFYf0SQVFMunJYhso+IFeoTsgqfKhhL7yXATn7zVmpsQUlMGf+211ph6lzgtaTA3Tx
	 twyOETCophHD22Q20yWtX2ueTQC3lMF66iM1dAXt3sQzEfQrE8Fel+JBCSME+9ajIK7BK
	 lGoLx/1L7IE1QjBcIGER36r5e8GicyTMD+rsl2jWEliO0S1B9qWvbrB0qfQ/k6Yl17aRP
	 oIY67UA/rI9YvMSwHwSl/jT42gpdo62EnDHekKY9XXMQ/6Dd8u7rDwhZRv9pZruYt4g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=rjjHAv1i;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hgeK5b9f;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 51B87606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 14:03:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 51B87606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=rjjHAv1i;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=hgeK5b9f
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 96E361D000EA
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 09:03:07 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Thu, 17 Dec 2026 09:03:07 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797516187; x=1797602587; bh=B0jdJYwOcZ
	CuZxBOvQ94CkStt9JMxA5I7m8b5EbXiFE=; b=rjjHAv1iTgsK8rEmMbFHSFx8mH
	/IHah4RZdKcdOYdR8m2oxfiCYb+jxVD1gg+acS3kQ8cmk1fMGZn8mpRUMF3hrju7
	juu9gaEXHimAt0p2dRFSrCwfdEa1hohv6A3OwAs4nZlATvjArmJTCDV6fHSzacfq
	WfYxex8c1Unuw8f2m9AKx5G8w1KbifkVddp0TrbaiXxX62KawCfoz9QwSnPb+paS
	g5z2RsssXAxox/LxbJ02Ndnujcg26EuEOaQqXo0RP9ACdErfZHlfnEXHTTQWpZJU
	K6WbYGxYH2IrWgy04MVvtCOyJK4zazSUydEIMCgb5rZXaK4s9n9s+oiYS4Xg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797516187; x=1797602587; bh=B0jdJYwOcZCuZxBOvQ94CkStt9JMxA5I7m8
	b5EbXiFE=; b=hgeK5b9faNW10wHnL72p0XXLrbdVE0ApNBEPc5xwObW7kr21esU
	7ROUa/PXuYAV3KPN4BR778p2PdXmh/Ef00zYG1xtT/o2zy+q9sKxljsI3I3BqJvX
	vLFPR0Jci2TVoDeJHotSAuh7LuXMUatpc02WADQYmoTk72DT3Nwbd599VeKlGw3D
	kg6a187lVdnRB4reVvruU+TSqpXRlr8JnOHVQ0eo9h+1a6uApbRjOCa79gzfetzH
	DmdV1ka4Q+YSauwDUUk79JEHqdUdhCH8DSazdqp/CiaYY34GI2a89WavLAOZqs04
	/YmGRSX+PkBAZ+zIS6YQ5i9CVQYuK3q6yHg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797516187; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Ulb1S/qC8w0hYHub+o449m3bT1lbM712H684jVot+l5SSXc
	bsk/5ElkMw/Z+WUwcVp0zmnmw8cFUe0Hg0BwRysRVXGsZeN8qFb2yYl7eP3UDSaE
	BUA+DasHQrsqVvV2AkMvnW1vbAnQ6a0t0hYAPjZdjnEW07TojOG8F2hn44M41KMS
	JPZ9nTmTV/Nn/cS1uLyLyMQvA9OeNwded33kKl5O/HYZvm++ebYS0M6I3dQ/+qXi
	JgCAjqCX6Af8d24SZWlGzSblRhKRtXuIXbPajk4So1twTuO7+ScE6ycqhc0/JAN9
	M1kr5nq1SnEYi9uL592xfJ200ICWh+qStpRAxmQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:yHaetypugYFC7wWwq71Xte6fEhQb9+kZaTeTKuTZbR0=:A/RynjE/1tLNn8ABLN4e3eWUS1HYeeeH/MhtjAjL6ic=;
X-ME-Sender: <xms:m-sja15ObP95Z0R_7AFgpo6TS2bk2nC7LeU1jysVKmFyANkeOy0Ozw>
    <xme:m-sja5y4Wu1MDi7LbZcrsPThA5g7RRzME6E_vpZHAf4o8rsgn-0eOrQOwMFjyFcVE
    7xnCABBYMkAH2VRzqF6G-Ypl3IhGEg0bl8yIetFnSaadfrSvKCVBNEn>
X-ME-Received: <xmr:m-sja0xVX6wK2XE-9qmOZfCHa7sNJSidTI5LLb1V2SQIJeaxCsWN-riILrUXlkrwDb53Z7E>
X-ME-Proxy-Cause: dmFkZTF2dxBl90QaN5qRXH7zUgajYCSebv6SSed77SCHWAA+8n+XL8LdZ2kVEcRtOMMNAo
    ClAdtiAW8NyJjBE3NyVuvQVmjE5g4BQclDVRQAz75UqnvU4BB9nwml9da+GA2cgxAFGyJP
    Gynxukp752M7Lf4mhvumiNQZ4m8PuV5hxcZTqzaWlc84hgz+oKzL5jPBuI7YGdaSlAVP2g
    TLaYfVORIa+3UXW2I4h5WP7bF8H2WZbx+P7m0mQPyAwvQxTkkgIxzZsOtsoaNWbV00HSrC
    TU5iPsNNmh1/EGArq962Y/rpoqjlwTsc8tcPQOYqPmuvP0XWO7I1wQKDrB88WeCnOXWqIi
    8GNIVKBmpzWYcQw0LtqnEudj+1rwaEucLioAhpdSPf7qlkD/3SbhUg0vWctjXgq/dBgr5H
    Gm/wnDU8tiilfPcP//f2FsEMChMrZeemJGvOpqVryA8w1Ag49LyVSan2JHCVLUmYYW3pJK
    NjYpltuBX9J1TkbO5ZperJYQef5MXeqmtEcYzgQ7bfDFIeFyBsxIR9B2BzeNhTbXm56S6f
    zFIEUj5IytYO4PJoeubfer3kXV4tot/WGY9kOH6yfQTaxfrdSyIctBEpc2wy+nCfFL1WLi
    qB3qLJ88SMjuaQ3eQRh8XX4pPZmUPK3n1ci5L2BpxkOd5NyqVrG9kL2Te05A
X-ME-Proxy: <xmx:m-sja5zD6hqbkE0DNR5pJctPw3NV9H3XsLJKSmI2ApCGjkVoxh4arQ>
    <xmx:m-sja2YumTKTwSAHzPftvIj83E9aN2dWwXFfgHCzCJl0Mx2u6ijpbQ>
    <xmx:m-sjayW_7GhJqB4wTbSDKFCuMpKZice2hF6RGcPKb-fqvdFUhzfUHQ>
    <xmx:m-sja8jo3QIqH4Ww4DFziSdADA48dFqCNVy2QP03DcyfqpXCJFO64A>
    <xmx:m-sja9BAq-CdYBRAiBMmD1dM6s0XnXJUB5oI5YMVzgdTwIGMyzKAHOtL>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 09:03:06 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e804fdf0 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 14:03:05 +0000 (UTC)
Date: Thu, 17 Dec 2026 15:03:00 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Christian Couder <christian.couder@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>
Subject: Re: [PATCH v3 0/3] Allow merges with results over 2 GiB on 64-bit
 Windows
Message-ID: <ayPrlD197AuxpLaM@pks.im>
References: <20261214165047.2377520-4-christian.couder@gmail.com>
 <20261215130518.2584405-5-christian.couder@gmail.com>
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
In-Reply-To: <20261215130518.2584405-5-christian.couder@gmail.com>

On Tue, Dec 15, 2026 at 02:05:19PM +0100, Christian Couder wrote:
> ## Changes compared to v2
> 
> Thanks to Patrick and Tanga for reviewing and testing previous
> versions.
> 
>   - Patch 2/3 is new. Without it, removing the `LONG_MAX` check would
>     let `git apply --3way` silently write a truncated file on LLP64
>     platforms when the merge result is 4 GiB or more, as
>     `create_file()` in "apply.c" and the functions it calls used an
>     `unsigned long` for the size of the file to create.
> 
>   - The commit message of patch 3/3 now also mentions `create_file()`
>     in "apply.c", and refers to "the previous two commits".
> 
>   - As discussed with Patrick, removing the unneeded loop around
>     `write_in_full()` in "notes-merge.c", and the `ssize_t` return
>     value of `write_in_full()` itself, are left for separate series.

Fine with me. It might've made sense to document that in the commit
message for those who take a deeper look, but I don't think that's worth
another reroll.

Patrick
