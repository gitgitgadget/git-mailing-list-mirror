Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796112616;
	b=N0Joa/67d/0bsr0dZUfFD4piLQTps7cUhHz0BLcj+GGDlwQL1YbNp2csR/Mj19aQbCW1
	 kd3qAUTKQ2bJaKDppJ/Z8Euivry40ZD6lZxLto3Jc1YGx5rcAZzLUeiROfovUxftyKDID
	 krCjvt7Yuc1eKVJ7FPH4TgQ73qbGRhci+nQCFp3cfVBPKYB26mXkowmfgxS6un+YgYF6I
	 8oAQ0agR1qLhhc0PjWKTCCGaffgYb2LVfVgeh4EBFXr5Uxvlbtv7rkS1JO0EJ5SBRdTGa
	 gD2fzprwyeAjpFLUEUqbjwjv1GuQV7ZutbjRsqfp0bPlt9neZy520rGdzEjgBpWtM8Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796112616;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=1hUbVOkMcReaRt3QgY/ybtJiiRJSOfkkzm/JXfzBDXo=;
	b=SGVc8JT+jh3w1Do7VeHwvWMDYBD5NOEqitUMyItou089djUyjbuYggRL+XmGNMiR6Bun
	 l9PHDyc+s+1EOBJEDsX8u1q9vUsE3Rbzc3ybZJSxG1uJdn4JYZ1ppwvwu6M+ampmqkKIU
	 AHtCeZOylGBhkIaT74He3McxxeStis2adz9lxrRQpVQFSQvZa7wnJKhjfqAquqfMVOaWE
	 lpo75LayICmy59QkN0E9O0vz/otbI9crPWaXXS+IGoJoVH0e7u7XDy7riGOglwx0oFHfQ
	 +XECo1Q36nkXPnuzce4WCtMn2sn4O+KP3vzBC469YPQ/k4QWIuJ1P02yEBVPVDgleFw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=h6Ng3abw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b="qbn/MoLo";
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D5D9606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 08:10:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D5D9606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=h6Ng3abw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=qbn/MoLo
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CBC867A05B3
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 03:10:15 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Tue, 01 Dec 2026 03:10:15 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796112615; x=1796199015; bh=1hUbVOkMcR
	eaRt3QgY/ybtJiiRJSOfkkzm/JXfzBDXo=; b=h6Ng3abwvrtRmYW6onCcaYgpXz
	Cl8b99qnvXLSCrJAmK75xv0D1dz6zOr10jlozcHOFzeeRRDtlpzdO+lGler8fIPx
	WKAJEk17R5bqLfq7uDsraVfCyyRpFxlFxXznHeY6iWCrJ3V0gshjP8bO6lP9BROC
	PHXJgP6We+dHUlzN8LWWSsKzD9UXIFzgwm6CYKv0lPUJWM199aAQk4/MLfLH56+b
	ZTuVAOZv6n6Nr/UcZZWfIXtG9Wza8/MLH+9etitKY6TA1CzX5h9wSQlDbMFPOZLA
	ilXnMFi1Eg0z+u8ycoLpkFoniYHEi3vQi+P+meaxT89pJszxMIUJ9CaEFyPw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1796112615; x=1796199015; bh=1hUbVOkMcReaRt3QgY/ybtJiiRJSOfkkzm/
	JXfzBDXo=; b=qbn/MoLodXrs1gc2bsn4P/VMSIUGkC1DX8bE4h51pBduSQZ+UfV
	u4Pq9+uhJ6VPG4WUqwZmSq2UAddocS1IwNc+CMFrbSxI9KaUwe+39haGR6Co3b28
	Nqv8IASmmm4DViI6Fhx1ljJUP37MhT54kOnd7g1uc3xx6QFejGp2O2DezE5i7Ulo
	ZqXj1TQ5NSxL1CAqSNBL5uPWoa/0AuH7IysZJt+4LXb6OHz3WlipTZF7AUvULwZC
	RQlN6HTiFYe+rjhX3NA2DpI9b58mSQa2kikWPXz5VHsaePSXXeuBnhHO2yDGF739
	QOd2Jv2R/GM6CApuFAcROw2ODoMINVkkehA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796112615; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Cdd32Q7Tj2QO992DbrjlNdvoZE+XX3pIzr5+bf4G8z60oXG
	6n3KUipuJN/oHQGxnXtnDxOBNxOrBnCUbVIqTRmnBAhaR5DR4sRDThXAhjUR9+nl
	y4TdI1Ai2U2X2gJbOnesDqEKCYe4/vgnRMzIamlIIiIqpaLwy4LRf8Mk4qT4KWmo
	4T1q3jpzmCpBUGGiXwYnPLo2yi23RBjnv5rp3f0/VWXav4mU+9CqLlvmkhkJuI7g
	JkrnFjzS3/r/e/52u3N4Ow+bfwzydwHDrl1WuNyC+hWL5FlPav9tw0lZ4xOWRxGl
	6YWHeZ7/z6NP4YTiYZVOBPFfLryA6fkV4U5+aJA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:IU7LtGNVRU/31mxooSDH0CO8pPyAdZLkWvDLYf9yGAM=:1hUbVOkMcReaRt3QgY/ybtJiiRJSOfkkzm/JXfzBDXo=;
X-ME-Sender: <xms:54AOa0ZlaU5mWLIFmi7ql_f0v97hkYavpQehXJVcFN_UdTLREGT6qQ>
    <xme:54AOa2bDk4cuFdi5Z25Qu6xpfeXPZmsUBWlwidHbC1zeo4ZdQkKH5idugyF7uMo8f
    BQeSwt0pPxAN4t1GmIHmcJsQ-gMzysT6q4ccuKhyw5zp9KQ1HZzOiA>
X-ME-Received: <xmr:54AOaz_kaX-SKYiEf1pfPHume3ltmixHfy56oShtdyXAP0brrmtMaBi0lCWXILkuxeE3qw>
X-ME-Proxy-Cause: dmFkZTGHOpSnPhwSk9APDYF+xetTL6lPpIKqVRFDfxcgrhAW6nuH56xrpYcf5oImr/U1Vb
    RcUp7VocPAHWIlv0LwV6+0H00OoX8RE1Cn4g68QMLH8vZki30gTcLSxq7FY3wRwdIsMeSe
    94AfRLiPi418GMUcfCimJKEN/W5LFnUyiEtcLLpE5dr4hcGYbMF4xOLTXS7w7tyV4kG8ZN
    MSb2r0wq5MJq+1nR0TQFpkJPR6rPTRJJfgUhU13WLgOyd6P7khUJBI13R39VkhDzw8szPb
    sUqk4i6rfvHY5+sV5cRjlZ1qoDlJ2hKvxPrDa3oxgXdggWO5Q/wIsxm87KYM/thTcVvqaB
    BXdHczNK5+Nj5zKawlJ/uLe9WHBJnN3MRm7axtIeWO1TyVFGygBQa/qPQmFYM3fjNSU9bu
    2BD/NdEILJdhurS45uzkrFBqiFudgnyWJsG86xgz373uAQyI5lUR9TAhMMBNPut+X+fagK
    FFVQ84rrzhWU4nRXxpRXakXhsK9pNBU7sofOD0RCa7M24QPsaf6c3PRmjI2vRLt2CbTD2Y
    ax5hu6dW4DaWru8W7WDLhBOc9MWnOs2vCZsyuWju3RkL3E6RDAUJYSLHUTfvh1jyIY9kdV
    YvhtOXGIvwpmYUVyKMpiCtvF/J8sZ8BDxXDO6cerYVwuqZm3VwdxYiwrBvLQ
X-ME-Proxy: <xmx:54AOa9jWWkiC1SSkwm_BJd9f03RxZWKDFQiWN9iVgIT6KlVm_MbB0g>
    <xmx:54AOa7e_FHjPcdTiimQGR3w0RCW2__i3Z1AcSHVghMzsn66te2U5kw>
    <xmx:54AOa8pYXoK3SGLBjh8IVmiJ9FEUU91GVxqhbCjfxy7pZCPpZMYeew>
    <xmx:54AOa4BdFNRsDmQE6MIrG92WLJ91zsabql585nAvNVUTiFsH1b-l9g>
    <xmx:54AOa0M5dti_3iAZay6dF7nU3t8nLh_vK-9izpWwT-0JxaEz_vqPJh8L>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 03:10:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 94da7dc7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 1 Dec 2026 08:10:12 +0000 (UTC)
Date: Tue, 1 Dec 2026 09:10:09 +0100
From: Patrick Steinhardt <ps@pks.im>
To: "brian m. carlson" <sandals@crustytoothpaste.net>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Adam Dinwoodie <adam@dinwoodie.org>
Subject: Re: [PATCH v5] setup: fix hash algorithm detection
Message-ID: <aw6A4bX0pnxA654h@pks.im>
References: <20261108011633.1772000-1-sandals@crustytoothpaste.net>
 <20261124225952.1616547-1-sandals@crustytoothpaste.net>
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
In-Reply-To: <20261124225952.1616547-1-sandals@crustytoothpaste.net>

On Tue, Nov 24, 2026 at 10:59:52PM +0000, brian m. carlson wrote:
> Changes since v4:
> * Remove extra check for `GIT_HASH_UNKNOWN` and commit message text.
> * Fix tests to not call `test_config_global` in a subshell.

This version looks good to me, thanks!

Patrick
