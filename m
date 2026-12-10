Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796918867;
	b=Cmc+ntv/5p33UwK41lo11AHuWIVIpLIwaRLeezIYyC0XfRM2E8mXAdmZX3NDNwAyU4rX
	 VSas0JzyiOmWXIWwB5Ob99b+UlkyK2pTTrAD+dxDxuCfdF/+YOa4VaaSyovXl+tn0zXxn
	 hJLkh0Y24KCYf3XjCNReXjg8qmi9qiNaX/+kHdUgTpSVu5dmHIAhsqan2zE++wtGYHlvF
	 XgI5SSpIIsmb2QVeBb25BezmpcP2EbMV9q/aL9sZcDS9n8hG5bpwvCCvGn7evxOpYhEIj
	 evO7yCc3ZqcIlbIeeft9Ms+rtCDqlEVDGF/GWuybZBacQXC6vL1YzWxwJxd482Apf/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796918867;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9jADsrtyFVZPaNOcY/e3QcXL9r1Bza91OVYsugXS6rI=;
	b=wzAPlYaPwNf+OXLgY05WpkTkIGpRJeFuLEZZl16zd2HPHXOVmE9s0c0U+7QU75o7CapI
	 OXFfN0JKyJFx3PaqOC/27pU3uCetcYo0VF92HK70w25+K3PHQTYh27/GKFoJdWUJX4QNz
	 rR15+aYMA5MdWTxa5/vNvFv8IkOHhZ8CXFR3nlPoMOojASEzCZe5K/de+imicWwwdrJkV
	 XnOqX1qaH2UyoSeBhSyXtRFK9KHxFif5jjdcXlhGGeCktT859uuxxtIVTfMUADwOcPHfJ
	 gKxGeZyZp5zmjs+o4xEfBtEPXJzArDDbcYmuYrc7KCZKO8XcqgSBgVLtiPV2p/aFF+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NxETkGNJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bJJrpQpT;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C44D7606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 16:07:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C44D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=NxETkGNJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bJJrpQpT
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id EA6EAEC02E7
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 11:07:45 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Thu, 10 Dec 2026 11:07:45 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796918865; x=1797005265; bh=9jADsrtyFV
	ZPaNOcY/e3QcXL9r1Bza91OVYsugXS6rI=; b=NxETkGNJ9jTW/T33pGmhEreQ4D
	kChtf23ZemrXR/hU8gs2DrnhV4bZgAJwxOAXsHgHpjlvbncrjN5ljatWE90WdQnX
	ZZ3/EL4IJF2X+qEQINji36zyQ4dGyJVcnJpagPjkeh/GXsKkiRF4FshOqU7CVsSL
	yeDfsKpSfL/b4vX4MTTxLNq53Z6+PKe8v42QXqFGB9gkGtajHewJQenNavjlWo5H
	z0nh81pKAIQTzwqFhXCUslrVLh4zaKugIy/Um+n8ZhtFdFBavLNPdnRjxzpzRq9L
	yArlY06bzNZpuysIFV9iNaucUpYihO2UdpRgr+a4cygsG/sGB2hwnPXUXIXw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796918865; x=1797005265; bh=9jADsrtyFVZPaNOcY/e3QcXL9r1Bza91OVY
	sugXS6rI=; b=bJJrpQpT2+JBKbBn9T77YcDU/frs7/6HQC/xxXZ+wXd+n+Mulaq
	RoMo8cj5KH+TRh6PBJCEtil0gi5quacw8zLOiwIRm73Z8VDLnUg9gm+0mZJcXgsR
	BFfYqYkByb1TGp3SzzHSV+8mtGyUhgwAljvhcGCN9jXoHgtmk5hhx5csHCJR9ahC
	Xkz2zzvThy/kETKZOwWyN3O5d/cLgSEguZt1S7UMKxBP5oH+bN0rPw3Iij9HOyNH
	ypJpsSr78TtpuZlDkzt7jLLD1oodSnk1mgH2Ss8GCm69SJ1r2BsrjDJnxDfSagOi
	3lDBZxqRcRZgAIXtX1MBPoi+ONKi54dcITQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796918865; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:iT4HOVwdwn/7kSJoNEAmzBng07ARhFA75Pn0t628PeIQk4A
	mS3/7MhTkedYELW5jVAjR0eVIwPFwjVaKzmmXFZqy5/BCyU1J4GmaqP6qtCs/Y4+
	9wq/IsGzZ8nlFF4QdKRoMc+yextEdiMBU6Kiq7hQJc2tkL178KfIIDS8JliRG8wf
	cYqrvxOq4zKvP6YwGq5pN/bkyjzFktf06WUn7CZsFFGz6QJY+Iuqg0rLMGJYnabw
	Z+2nLCnKp9/4DVgMnJr6QwOgXGXTuABrtAdCAQq7KkF6t+iU2q7qf8mmlNboFcKf
	t+jxaRtRil6pBBRYw5QliASm2SgLuRUoa8EhI3w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:BV18YcdVKtdXYykxL///cMQowOmjL9KAT9k68Qj1bdo=:/f5w/df77vcMWSV0R/atWEPBqLmCeITFBVf/xWEgyJ0=;
X-ME-Sender: <xms:Uc4aa7FIRQ4lIL5PIcMQm7mBQ4ClqZY2VqPXedOLJd4A-ebopVyWdw>
    <xme:Uc4aa_W5KTfZ2TfjxZ0xxxu3wleJi1aeUTwgVLNB2fBLv_9fx2DviUuD9LLgWSVjb
    NExV5ALsTV7j2IhXWBgu0GGxglvu67Orc0cCwyey9kU3u4Y4CUhTRs>
X-ME-Received: <xmr:Uc4aayJZnEsvd-iKyCnOXs-4BrOK3-0w8fc-OSrNUZ1nj-IQk5p8bVocYO3fpiowj5yWkQ>
X-ME-Proxy-Cause: dmFkZTEoeZMUtVylldN80N/TBnGm9ufTuQrwFmwqveQAFO86nenoL7K1tu4Wc7kMg9dXGr
    oEtIa/Qd4lJ7TLna/vP4s2YIrf/ZKiTH8P6c+SXRyPrrdu2yS8swuDcYfukNZ+8tXg621U
    y0EiGWjhynUQ/OWg93pRyKFWR3tAJQgWgQf2D/uKJTfJPYTy0oikJaybYozAe+Xsp/sESi
    6TQHbOfbifH9j0AJd1p+x/If9jpQuXLQniRjuW6IFbCotNO+HMN+hV4Y+AljScFSo5DMtL
    ab8pc97otCuVPdRog/o97kr167dVNzveSN+i1dP7YZo+C1CDt6DkBjXDjvhMJ0gsGqo6uJ
    wt7VZOGswnjfVxMgfsCJMrImsiVxFLPjmslesHJsB3Go2PVg0ss8uGq5HqT7AmGTzmUNGW
    KRftYvNdz3ri7TiSa3Xn2s6w4sE+7dTy8MGwD6zR7qKvQu0j8iZmnEOdOkkbJ998IKQvwU
    JsaLungwEip9+u1gqCdcTvxJL++H/jXEOFSYGZRISvhSrHjDpNZxpC7i2vSYS3/QuiIo5Y
    Gnda7CaNiBfoPpAkY1WwQor9hnuQBo+Z+lburXjmnTFARXfkHrMIoZv5hpcRlIMQrNpLZR
    Bnwrz9WWP/T70VgxiNYHhHoXYlU/CESn20SoM+eAlVxqraimn7epmYNQLDVQ
X-ME-Proxy: <xmx:Uc4aa3-NHiqeRLg0K_Bng8L-oDumhOUExplnoz9ykQCzeBHstAfMuA>
    <xmx:Uc4aa9KOd6LrQ-Zpbm9ewMV1Wv4kUZzGPCvm6KPL-UR2u7c5Lfz0fQ>
    <xmx:Uc4aa0nJZqvPVn3RUtihYf3kXK-D6uCIMEEqCP9ktdlkE7EMd-ECyA>
    <xmx:Uc4aa5Nd0rgtHHTuPnx-knwlq9_AjNL1ZeBfWYw1JL94z0h4v_FE5A>
    <xmx:Uc4aayER1uuW52RQDYlr_xUGjrdcqJwLlTdLTQlT88jcJx7fNz49a7m->
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 11:07:44 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8dea8633 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 16:07:43 +0000 (UTC)
Date: Thu, 10 Dec 2026 17:07:38 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org, Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>
Subject: Re: [PATCH 3/5] meson: retry open(2) on EINTR on macOS
Message-ID: <axrOSjhloIYZ4AuT@pks.im>
References: <cover.1796815302.git.gitter.spiros@gmail.com>
 <0f5e77d8d47d300a21214cbd672a2188f52e5b3f.1796815302.git.gitter.spiros@gmail.com>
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
In-Reply-To: <0f5e77d8d47d300a21214cbd672a2188f52e5b3f.1796815302.git.gitter.spiros@gmail.com>

On Wed, Dec 09, 2026 at 12:25:52PM +0100, Elia Pinto wrote:
> On macOS, open() can fail with EINTR when the timer of the progress
> meter interrupts it, and checkout then fails at random. Git retries in
> that case since bbabaad298 (config.mak.uname: enable
> OPEN_RETURNS_EINTR for macOS Big Sur, 2021-03-01), but meson never
> defines OPEN_RETURNS_EINTR, so Git built with meson on macOS has the
> problem again.

Yup, history checks out here.

> diff --git a/meson.build b/meson.build
> index f0bc077839..d0457979d0 100644
> --- a/meson.build
> +++ b/meson.build
> @@ -1300,6 +1300,7 @@ if host_machine.system() == 'darwin'
>    compat_sources += 'compat/precompose_utf8.c'
>    libgit_c_args += '-DPRECOMPOSE_UNICODE'
>    libgit_c_args += '-DPROTECT_HFS_DEFAULT'
> +  libgit_c_args += '-DOPEN_RETURNS_EINTR'
>  endif

And the fix looks correct to me. Also looks like macOS is the only case
we need to worry about, as far as I can see in "config.mak.uname".

Patrick
