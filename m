Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796948758;
	b=N0v95CARreT8FmZqwH+0PZlMqqz7jXAw7wP5tw0i7P4Rp0Ml2Qm+y09R5+c+r0FW1Kbm
	 m38ls1bYYnbN5LJEDH/VzCSePok1447Ij0+NAY+PbRaghwZYD0peyCTIpOV65Hf6bao4e
	 S3R/BFEt6tjuIbnG/ab7TEWHRtEqyU+R70PrXZGKegYIKZzgwSbNzETlAH3o8c+VESrST
	 l9k3HmVdsJdofSPRr1M0OMyRwQBybqDfmMrARZMuLfMFW6YKY48gl5CYhQLvY3q0JGXx2
	 mvKLXx1KAkgThZj6EL8ZqovTnQeL1q8JmZMXQqaPjIgSocFIgaWW0TVUsRp3rr62Lyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796948758;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=K704ZoQIyCldXOe/c3nEO1ZM6TwO3XVrX0+0Pr+i0KE=;
	b=y2We1lvo2I+LpvsVlcvMVeOVMGtrhbaIEJ32YggPq4BzmCtD1DOqf1ah0/g2ytiUcLuT
	 w8UFFBWhmdseBET3kc6f77MLu0yCjsqE6zEdKPYgU+a1nNgAFkrXXOlNi0DU/QDVDPT75
	 Z+qjotgWlfO7nYqAH85wOVQTBecaoOvzayHh9lGWJFxLBi5B6LX3cLigc0UCHR1RWOTry
	 /jhIgIoZ1evpElyjDe54eTAbKSFh4etpF+5GZbki+65xgNG+clcwC2j4ldUj+NEpQD0qX
	 ZXLVwjG6ELh33AIUiX8Stl8J+TB75NoB4dMFZ+2HJm3anArHj1E/SIY05nSdPU5kYQw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=GIdJsZYK;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XZIKJuz4;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 07FC5606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 00:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 07FC5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=GIdJsZYK;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XZIKJuz4
Received: from phl-compute-07.internal (phl-compute-07.internal [10.202.2.47])
	by mailfout.phl.internal (Postfix) with ESMTP id 4147CEC041D
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 19:25:57 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-07.internal (MEProxy); Thu, 10 Dec 2026 19:25:57 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796948757;
	 x=1797035157; bh=K704ZoQIyCldXOe/c3nEO1ZM6TwO3XVrX0+0Pr+i0KE=; b=
	GIdJsZYK/P4tLXDxZelkj/EDLeK2BdmUmF0Sxk5iICGZhhrMX1Pksvv99Qi2Cuy4
	MVshwDEYR3VC4PlDh6CDng53u5ot9WGab2o+rKAX7CAxJDsw4/Y/ublJ5jDS5E0E
	qRr0eCDso1TnOQ3rfZQ5OOx/sgi3l3jOora2pYhKAz9WceAPj42hwEV0k9vPu6ou
	x1chYd+h2I9iDqs1+jUo9n2bEIRFhDtH7Dm5LUp/NSf/oSN1bn/Jqu15myHPf7br
	rGdf256tz+tVOGEf4rXVKQtl8QnURUcbQVMbNbnwYToU0WQxW96zmsuPo0yU766Z
	qJqWeliVx2tpD116wRHYdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796948757; x=
	1797035157; bh=K704ZoQIyCldXOe/c3nEO1ZM6TwO3XVrX0+0Pr+i0KE=; b=X
	ZIKJuz4mkF8e7QMMyHYIa2IggCUtsJfc0xzmtzIJi6yHy7uxFpxs+9qyifnvDMj6
	OCKLXg5RX1eBuGrRZDvCtr1KjssO0GvwQdrEiOGbTC1qimV79esTPoNVGsm9PHbP
	dKJjZwKy+7EAHkKKU6q21KTu1HjFmycqEgNt922MSWY2B29WwIpd5/fX/Jj11enk
	OJTN/L75mB511jLjLSBR0Rc5rnMM56Uy9Q8pbMMupSDcNl0/ODuRpAsTRVO64daw
	LhL9eWe0CzY42+jgUH8gkzPRoIBZgNFArsAcCaoZhQYI+WDQXlj/mgZdsd3Cy7xX
	kSqsLbwmmKbTxT7wntlLw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796948757; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:aKgTv6up/lUjsrSepFz1tjzlmbQOFvhOjlMKc1eFWUkFj29
	yUAQhRNebYnbEnVKSmT5BHzrnUOoTWbyt4Gt6ZgSpZFKmiaqsEEFS+AAplszjCE8
	RjlhjObG2vqLDWinMbcbETFBfe9Sas7/yH5tNwxmMTvuBWk0ce/j5+DccBm3b/kH
	Wb4PQt58uGuUWfpVyVDcJ0BCKid5W0bfmJkzE6JbOxsC+BcvPK6ZuyuddvdAyItP
	T5w65h2jnKP0i6hoX3H2d2kAltrveTPuV9W09hQi7/GClnHunsFHROxPWmL00yG5
	kzE9mVDZHhsHcZgfHB6Td8UDYJ2orttFtbvSNFQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:2jYKyk5g1vHs3L1fzOKW5f3ZjucNIcsu1ylQZeCtQKY=:jGrTKPgXiup8JSUUcX+kNZEsnoOrDgHTwjm+g1r6MsE=;
X-ME-Sender: <xms:FEMbay8AE2LQjgHkOIKVJ0Br8DvbBfjb34fK_IRRRz1nmsGHuT-1cg>
    <xme:FEMba5k0wtybQ08BY6t7LooKmpcxpR3uxNjdx--26-sF1j2cOFRZYqcpt0IH-Bjta
    nvsBtsD03iAGQNXEY318aA7s5ZwpcoRsKFrs_P43MW8mvX8lvGil7U>
X-ME-Received: <xmr:FEMbawVuEEi_6jvf2D04Tc1-Y7VITul6WAmc6G9OFbKs_uGy5JkoygaGUnphmviiXhlxZWPLjwE7l_F_-Aic6SlHCKJUNv_bM2lT>
X-ME-Proxy-Cause: dmFkZTFdirP2p9Q0n6J9JtwAUEt9Y/fKpUILmSxfVuNrVrmsNsGEVX+16umrJo0XVdw+l6
    cY2R6QOnIsvybPVBDCtvfcTe2767QTSxmfq7j4aMZlcOEiHAsKXQYCCtzedi+zA0VcZNds
    dXf6h3M5SI9kzzhlgqM51Fe2nPoC9js9Ut6mAO6rbkyqhbw8mRHi4mX78WTsUzAkaTz4lj
    9wbaCWW2Pm0Fpd0cOe7HZWA++bPOeZXTxlARajhj+dgfVbDEUuPKg640jR579HTkABaFNt
    V199PIXI+RSXZng4AEkefktULACpkBl/mVRDjAdR03am9xxN1Lxd/2y0bGOWlcq1onzkZZ
    xT2SOZ465VrKUXUQ3FmUmaNcyRzC0uKts7trPproF2ZsN+BEspj8yKxRbDLGEgc7gP+T2b
    OZH9Npkl/VHnfENsRTBbZ/gJdEyj/xiO+xgzNU9bnB5tt0Ly0u1hz0gFNlTGFE7K9Swh13
    KAmZul33q51014fkvsfHOvdfivi6HOfdv3K/amKm8SMJqOXURFY7Jvl8jc0z1CtqND8ipJ
    g6CUMHhEhl0HQagYDg5kgor0pQ+ct52tBhRn3d33WPyBbUmDE+s8ASl4aKqvD3qGxWP28p
    CYkMgsdoCxvYGHzl3VJQ93iiUXHgABHfKGg1pT34XuuvAN280AtFkE3ebzbw
X-ME-Proxy: <xmx:FEMba2GAFLo3GquuXMrPzT4MxoRLiquzcQsK_zXvZgrJeNgEl4KKMA>
    <xmx:FUMba0eMk1LDqx4Yhu0lhGB-AilYqZms14npL-H0KwiCi1xSNnGKiQ>
    <xmx:FUMba_LdSqC05WCES1xMFxutIa1awnnz0CPsMc0aYcbpeB4CI0nHlg>
    <xmx:FUMbaxE0mVCO2jd-gtYZ57SPYve1ZfpyByW8UXSMaW9Lu7wXb_pB2Q>
    <xmx:FUMba9XFsUz56so6nrRuVkwY3M1ZAsVnEcv7O_PgCpKZfZPUu2vi0cPJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 19:25:56 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Onur =?utf-8?B?R8O8bmTDvHo=?= via GitGitGadget <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Onur =?utf-8?B?R8O8bmTDvHo=?= <ogunduz@gmail.com>
Subject: Re: [PATCH v3] refs/debug: free the wrapped ref iterator
In-Reply-To: <axq0Fd_GkGdiSZ20@pks.im> (Patrick Steinhardt's message of "Thu,
	10 Dec 2026 15:15:49 +0100")
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
	<pull.2332.v3.git.1796738800205.gitgitgadget@gmail.com>
	<axq0Fd_GkGdiSZ20@pks.im>
Date: Fri, 11 Dec 2026 09:25:55 +0900
Message-ID: <xmqqv750hdd8.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Patrick Steinhardt <ps@pks.im> writes:

> On Tue, Dec 08, 2026 at 02:06:40PM +0000, Onur Gündüz via GitGitGadget wrote:
>> Commit cec2b6f55a (refs/iterator: separate lifecycle from iteration,
>> 2025-03-12) moved deallocation of ref iterators from the backend
>> callbacks to ref_iterator_free(). However, the debug iterator still
>> calls the wrapped iterator's release callback directly. This frees
>> its backend-specific resources but leaks the iterator itself.
>> 
>> Call ref_iterator_free() instead so that both the resources and the
>> wrapped iterator are freed.
>> 
>> Helped-by: Patrick Steinhardt <ps@pks.im>
>> Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
>
> Thanks, this version looks ready to me now.

Thanks for writing and reviewing.  Let me queue it and mark the topic as
ready for 'next'.

