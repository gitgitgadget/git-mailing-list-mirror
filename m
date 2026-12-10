Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796877485;
	b=B3GOoYXAdAs9I19HIhUeXN42R1sb241OCQbmW+Q4wJF2ZRh60myE0TxuUhM6Vp3JZCA6
	 zMwvysr51uld3fNcIxUnmQdDO04q0R8bJvBunrv+jdEGf4cUG8uvkhkJ7Fw5JZeb3jVtv
	 PWML5Y1TT6goKuCrTieo17EDmOqey71N1zKWGFJXhZCx4hVWCjYEjOn2auxMjz5OhLfMT
	 KkRW9bSO10yccUyhJ7P4DxPxcnNgRL4MY7Kh6aD5otcT5L6P7lhn4c6PQ9dEPdI40Z/ax
	 3Wfe4hWYkXco4/wIwRZpMZla2a/iRC4AZOU2Lu39IVyCHuNQPuVKrxXMSN2loJZWSvA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796877485;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=dFlXbCRfwozOkswIHCC4SVgNeYVC1SDWxyz+5rMQADQ=;
	b=k9cQst1XIP0Fz+uHmZTRxIEwCiFRaTWjCPwNSA7j79QigyiiWhGJaGKHFdV2SoJ8FNp8
	 U0kSvnvAmW0ujqkWuGVprCMScjpGVtiZNMcx4hqDaK9e8ok5TlMfVTF0LjrhCJbGWPBFs
	 uSJg0PIpuQnH1JAkHojot1g47rkZyJh+MDJ3QoJOcCW2RpQlX7OH4lGQ6XnaG0+r4pjt5
	 eo7ch8pBfrwFtXqtz/wbxOvIGfrEU89EDGvLD5v874aKWPAVDpM18Z3pn7ZQsiFet1TWW
	 EtTMLdp4c+njjUuVEo5WHC7tI4PllsXbJo6fWOnJNUWLfvhyz9P/5UoCv1uXgyvmDMA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=e6sVr24X;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HilYGKZf;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7769A606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 04:38:04 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7769A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=e6sVr24X;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=HilYGKZf
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id B92067A0335
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 23:38:03 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Wed, 09 Dec 2026 23:38:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796877483; x=1796963883; bh=dFlXbCRfwo
	zOkswIHCC4SVgNeYVC1SDWxyz+5rMQADQ=; b=e6sVr24XFD45HnOSxIlYIgZWLP
	TdINwXDjeQFyONRkOAm0tpt5jg3K+r+IxXInFvpOMxKV+VCaPQdfqqoUFVS/7F4G
	43FD7tr0wGhj7pENMx5tryg6+WIBMfJT4t4um+w+2+xRvS460oKpGP6OM9UqWauC
	KRYbOTEJ4nWE54jn1xCpkyvz08ObVLXP6gGaEfenfZxt54GzjBOMQ+QNxnVCPLTw
	hlTvTK+jLsFERAE/KIIo8Y4vdTc5/gvZieq45SaOebH1BCRaMPkQ7bjTMUaWYMT9
	IJm2Y/zN639sO3T0QUq2Q2251BlwQFav2SzIP3YaNJ988E73VuBxi665fT0A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796877483; x=1796963883; bh=dFlXbCRfwozOkswIHCC4SVgNeYVC1SDWxyz
	+5rMQADQ=; b=HilYGKZf2wXnbjo5wOoKLz+ntHkBGC5mrob4e6j20l3oW64V6Fr
	Ip2a5fqr6PAxs6rpmu31GU150w5878iD0TaqhKbBlmrqKGiPq8zxzXZmAHOXEqWd
	xtlvfYsoVT6YwBtZdYUCDKNlhaxNrTOtwbfL1eWrEHZWxdu4rDCvbPCoMNTuOA1x
	9Qu7z1mXX448UFiW2mRyqZqo39CsUkQN5SHlox8JCTbfC/wMGl1mqQVPE3QRsJYc
	WEbokdsg/YlRRDtHuhzwuzkyo+7wFG1TzCrdovVh6zS2HgnwVo2lQYlNjp4mP9Gj
	8WPuX/ZZGxvercNkHCAC3uptwFtc7SHGBfQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796877483; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:qfLxDS7fWX3BBahkeR8DDPoc3/xPSx51WUFQOVU8+Zs1DM9
	2eVqFlS2DVKUJeFKLfzzOIOBuDeJn0DX6IOCGPK5ULjkPDNNtEvaIV5Cwy4k/C62
	3oUa1qWyz0/2w7SWRZ4HLq2XRt+88/Cb8Be/3dgI1pzD3tYNB9UQRkSgfk4dMkU5
	iu8kN4riuaPRhOSb/Yjmm56skcmTPWN8NvOPz1STw3Gyr3PcJaHOhdjXa6gNUNXU
	5aB3FvNFBdINYXm2fLQw4BRQaQL1gp3Pia7fl8FDwhIoqq0PE+EvhWLNcaQRSggj
	4AFCy5pwYhpNwSLbc9otosZsqZVZzZlKmpmUppw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:WhA3wJ816vkbGAPkB5F+JAftlEXJgPDKDFIt7dpYbk0=:eIQnzA+nDM/KWTAz2YE2kTQf1yIVW0BufbRdUTNXp7Q=;
X-ME-Sender: <xms:qywaa6C4o5bNrUi6VCEntxtGYEBITqPvJN-c54nRfXiIAnUo2hQF_g>
    <xme:qywaa79T5-Aqn-H5cFSOXr12QhaivrM3BXqJI08dKZjllFmddBeXsAjERqDtxMzjz
    MZYq0UfXJMdryNx132BSxpNQ4gt37RIzXiVLHPZ37Y3KfPGU3ITc3Y>
X-ME-Received: <xmr:qywaa69KTqIhimIJQ4xa6-hb0T8CX7-tOsTCv0tYb5m4uSL3wA44I02vdcnq_YIEhckGJ6dIY7fxcABHp66rGJXJM--Q62arWssM>
X-ME-Proxy-Cause: dmFkZTEWNFzcuwRjCf8++U2cCx3cY3rHekzce3shcix/3hZN6hUWJAvgeFw/JZJAzSWTfn
    2cY/8w0+lqIg0eMZ++Syc4jucfKhcrlS/Skqh8Yro8HODJ7Qd+mlZnNj8Whg857FPnsNUS
    c4I205pMra+Pip+tS9xrwQBWPceaQ3V2RS/5IkofWX6m7IKPzhEeOKmwW6T35bkmTRM8DA
    +3ESP4fWn5VX5BL64C69iK0xdhrwX/mQoekOVNdV9kb7Nqh+wpQpvJ0cMSI/kEQVUhVoi0
    QEMW989L+JDz9zFN8EDt4ouNmv2V0KbpGi9Tz3MQRpThd8tZWFcsvHUIMsP7r/f0PRm+lH
    5Md0phvtcmm+hbcAmBVuGJOUhuqqfuRx/hnCZa+6HGUror85/LXONBN8t1KJm52Vw1jLJw
    cFj1uTqmodUuAtOVbTV5jorycMrGDBaf3ghen/17joF3ofJvAjoI+OwaxmlwhOu7SETGzt
    /V81x60DKrfK0wE06EqNgeqxF2qAbjbOohwloOa6gaGr50QfGEM2UDo9nn3UpX+KakMaYU
    jV20ZBhGkv0v1i6ZiBXTttEB/LKm/YGh8jsYrmW+RGuXBok4rgznDRwIPyXHQrP0zbupY1
    nLx2pIGIqfB8E0MpiVELMnhjQi2v6Ri9DJT9RJQHWiLnkvTRkE5yV/RXjEyw
X-ME-Proxy: <xmx:qywaayeKjfZXXP7-w2xe665YqoFN70PXY_qkqkE3nPo4s87AOr2_ZA>
    <xmx:qywaazFYuLxMHfqPFarjtPpkOPO0A4xiLY1JFS4-SK2BPo_Ad0eA5w>
    <xmx:qywaawcUd8_hxDu7hUK2bvcQMxmhRJBDM9fuIlM_HbWHqBKCXzchsw>
    <xmx:qywaa9Ha-EfwKwogw3JtpayaE2VvTTBw0SbMYpkNBC-y5V6OV8KU_w>
    <xmx:qywaa-mQ_VXOY-uyC1LkzLVmZkAI8g4voM1SGwqKlYHzATj0PHHPBDO5>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 23:38:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: ocampeau <ocampeau@proton.me>
Cc: "git@vger.kernel.org" <git@vger.kernel.org>
Subject: Re: [PATCH] receive-pack: run receive-report hook without a
 requested report
In-Reply-To: <Ng0pV--YdwmeShxyi2Yx3xlUhnc9vGUMO96EcQA722xOCxCpZ-44nPEWFBCXo5XUjCx1VhVI_NrT4PHwuR27GiXJPSWbsjAphaQLmjv0ohU=@proton.me>
	(ocampeau@proton.me's message of "Wed, 09 Dec 2026 16:33:03 +0000")
References: <20261207185818.55404-1-ocampeau@proton.me>
	<xmqq1p7rui2n.fsf@gitster.g>
	<Ng0pV--YdwmeShxyi2Yx3xlUhnc9vGUMO96EcQA722xOCxCpZ-44nPEWFBCXo5XUjCx1VhVI_NrT4PHwuR27GiXJPSWbsjAphaQLmjv0ohU=@proton.me>
Date: Thu, 10 Dec 2026 13:38:01 +0900
Message-ID: <xmqq5wx1oimu.fsf@gitster.g>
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

ocampeau <ocampeau@proton.me> writes:

> On Wednesday, December 9th, 2026 at 12:41 AM, Junio C Hamano <gitster@pobox.com> wrote:
>
>> If you really have to change when and how the receive-report hook is
>> called, the server operators may thank you if you give their hook a way
>> to tell if it is invoked even if the caller does not need the result
>> (i.e., 'push --quiet'), so that they can avoid the cost of generating a
>> full report, yet still record what the push did.
>> 

I usually do not reply to malformatted e-mails, but I'll make an
exception here.  Next time, please wrap your lines to reasonable length
just like everybody else does on this list.

> The issue I want to address here is that `report-status` is a
> client-requested capability. While default git always advertise it, a
> third-party client can simply omit it, which means the client
> effectively decides whether the hook runs. That is problematic for
> server implementations that need the hook to run on every push, since
> a client can now cause it to be skipped.
>
> What do you think?

I think our "git push --quiet" implementation is buggy, if I understand
what you describe happens with the current client of ours and third
party ones correctly.  If it is a capability that the client can choose
to ask or not to ask, then our client should allow users not to send
report-status, no?

