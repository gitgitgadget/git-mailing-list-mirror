Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797971302;
	b=j0fnmIB5ftVQJnwMs2AZBpjnC/MRLSo8+zOR/rjya4PMBmvhpqDdG21JEFGD5SsdbHzG
	 agH9xOolrIefEBTalplmZiZI1i+fcPaNPw4Qr/GyXt7ff6Bp1mRp5rxxK9JYYZ4p3p1jq
	 PFostaIuV0DcPpyEytiU35TMRqBaM4UZyLakz+AHTA6qXcegzOt/foXSl1BiRIZtKPyCd
	 puaze6U0+I3WHlO3qkD97biX03eHIJKW+llsYCG0fxX4ysbAQdr35FKvxuTX+aKP/rBAS
	 zI3FyfqhqySnWSympIcFwMOhQamWP5bEQ8nGRUjGGzeQgFGXC/EY1sRspIYtL9qiLtg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797971302;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=Ok6oKkRlr5fMkd1pMduzsrKK081TbT4a8Wh7vD4X9Qo=;
	b=19Mkr+Xf8LWljw+VfDtneqn7GPUfdl7dwJAFNREsZA2Lp5i4H3LCkChgmorkXesW1LCT
	 mAw8qEWE3MY98OxZFWmLI/+Vqjzz2eBVLjWkqzISRkkbvyDPUqiLm8/9tiDUgMGGkfCkx
	 esjdEck9KVe1QUSjljBvGNfPDdV7i4N5azy3uDklgejJdqi7euZDicjjfJ5CQwLAsvW2J
	 O33FlWcXFJB7NBvB8O/LFGSiGNKV3rg/BfuSX062o0EO2Hrd3hG1aOIgxoA+Sp5E1eQ2W
	 iqSrJhAVMGMtrCz8FxudKwhHHYBS9E02Dn3gzXMYC4XEDFxKP57EeBTOJchyDEnybsQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SC09zgIq;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=y5IsnFjs;
	arc=none smtp.remote-ip=202.12.124.146
Received: from fout-b3-smtp.messagingengine.com (fout-b3-smtp.messagingengine.com [202.12.124.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 65483606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:28:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 65483606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=SC09zgIq;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=y5IsnFjs
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 85CAA1D0014E
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:28:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 15:28:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797971301; x=1798057701; bh=Ok6oKkRlr5
	fMkd1pMduzsrKK081TbT4a8Wh7vD4X9Qo=; b=SC09zgIq8VFaT+7PTms7C+hmu8
	4rOl5gqZW27RRF1/z4hHganHyvbWvhCqpVQTdbgoG6HQQp68IeoTjD3KJux0BjPB
	QvN3FepYfc8gLqbQc5H1BvAL2JweX8447xGkHSBMHBz0JjeYN8+gLBlsTMJaz+it
	slu4NK3AQcWdoBp6Ob3gEmBYDCmhk1n+BYfhqo++3S8+MP40O03iEipBQTgu9Iwy
	ft4EmuiyQgCiAxkjB/WSMBs9IZoJLRrD+rXUUlLdL+gVO/SjwmbnIjBTfPTK+QA5
	jv9BKrRedfYJ0Z33Lzsw0T6sAowti6NrWcTVI8DZTLDzsvn8uBQqmGAv/CUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797971301; x=1798057701; bh=Ok6oKkRlr5fMkd1pMduzsrKK081TbT4a8Wh
	7vD4X9Qo=; b=y5IsnFjs3wc8WrKP7HtRpfxUxbprD28hD0Y8rXca4my2nFOQ4+a
	CSlvmy7P1U77rbSalY7sFvx8PE+ujm3IyIbLT3sEYNjsr9toJBkLKa9kvBW2A4Qv
	17/UDSXHsr/b8al1B8/GH/7peinMw3YKaisBVZH85mKd50rNb9KV3j+8yWPyDtFt
	8ZGzbpqz14+CBk1mJBfuRMTzrFEh0vb/pEP/U52FpjW1rIc9LGTrxvCiVdgyNJ6B
	aDHYL79Pw8SNQ2zJnOcGUfrQ7GRxwMuLmHUPTR6OHjyVaAhSQmlf9IFNqTbZWUnz
	Dmf15l1ytpCuo212M9C9BhRRC0KfJJ8NYOg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797971301; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VQa/jWrv38C0jDTsxpL2x3lb0ZHX8fcT+Tk7iPZ9ftjY2xi
	qfy3dcXBqWcC/VHD4NH0baIzhUDP8A9lfQrtiYR7w06Lwhy9ngdhkRls49n/46BH
	sHtSGkQ22szzl/7peBs29REEdgnqOwbWgAD7edvZBKtLkLtcAMBOpfHkeGVyRvsr
	0RkA0nwFXBGtE5+n6SmriZKCnnrrHOBJ88RgaUiXm1Cwio/5o7YhRiOvebTJOWM7
	HzXYLj7NxC/qB7mH9nZVM1AvDLeEcbBiafKsEvnjTrK6xD2CS5YcSylSCAnTyVzH
	6KEWzs0JMnqsPKfR7lmwR9Ry1PIyzygTf3Z4hPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:TQuy1W1FUyAmJOgDK181/qa33uFRfblZegowBiJl2G4=:J9LsuutAY4oWsVXnmT9josqyuitjWPZSZLgxFQYDQ9w=;
X-ME-Sender: <xms:Zd0qa63UQGNeipmhVmqcPeXYy0rCVwBW5PWIUBtyCgoVE6cwK1xJqw>
    <xme:Zd0qaww9m45gWe3xLbWZPM301pfRFR1TZXMkKr7i9LIvUDcvd4zSIqPwFGS49VAHc
    8hwA_594CJ4drzHOowmCmd83uIn5rjzzkXms3VwRA-ah-pO7pji9A>
X-ME-Received: <xmr:Zd0qa8sgxShTthFbejoG3I83Dc1GnykT0J5Q4-3rJUKG27ih0yz9lJu7DvhkuHegYHWoY93lRmwodVeetsgObvNvyGfNR0eY8w>
X-ME-Proxy-Cause: dmFkZTFT0j6th6kCJ7rcgduLkWxRvDHghJnJrn3paTcejNQ2/DgVKdTRgTlx2avTQTngD1
    rQm84FbilwuHd7m7w4dk2fdFPBLZWXmHn/1+rXhXNDOYNOfRx07nN+QFT6YrruUrlEDam3
    Xfq0dq94b88jvo+ZxTvxpc6EmorCFYrs2mThRYadQoKgcaGfXbQNFHfiLaW/hGVFMdmaa8
    Xmp7RbEBhM5m0NpWsH3ILwsE52+fj4iVXznlkzCWVw2Ob/AA/wgtRILq1jXXZrCgDPM+9J
    YXJYPKrik6chYA/TR926UcOEFBQExjQ5lSzekQxFZ424Aj74CJMPbsiG3T6OiMD2OuVEoS
    0iitvGGu7ck3bOQaoVKHhjpEuyF7K4i84F10hmMcLHQb5LRB1WSYCAIFSk6/+voFwoLoRW
    zDNjl7tKXbcFWesV3lmrp1e3ExTAY5uO7S6I7aR8A2V8KbVKl8Fxo+OLXY3tkQvKdaraSx
    1liFWZZwN7KSkmWEKn/fvyH9qEOTE0DJsijaSaSrJMYBNFjZxu6NU0TOKcLxWm6RSeDLzd
    VPAliUn2dQL6OPLX3HyPkB+XW2kyEeROOyd20yOr5/N15al1Wf4/1VN6qGmOTk0sT4JseA
    i67uMAK4WKpCa2ukZRrIgRnlbR0fhdtcZYzq8Is6RqxJwDeVSIVc/RLQvP+w
X-ME-Proxy: <xmx:Zd0qayzIdqD89FMKys7Gw2kLFKfSIO--2YKgDeOQwcalGUOPR3mYkw>
    <xmx:Zd0qa_CRcCGvF8noFRgZEH7R5cHoG10AHX6jHhRvAuO8BchdJ55W5A>
    <xmx:Zd0qawfie5gBeNUZhV8Hf1YTz-ypLPuzb11vAHqpwAbg80FSPphuFQ>
    <xmx:Zd0qa5n9TbhABd1T7vZvDpezCW-qdKWih93fQr1lbnAONVUw9Dxi8A>
    <xmx:Zd0qa-S8PRvKWytA_lrjP41o7uBZmUcbwjDh1k69wKup_ebFcS07RvrH>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 15:28:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <Johannes.Schindelin@gmx.de>,
  Patrick Steinhardt <ps@pks.im>,  Jonathan Tan
 <jonathantanmy@fastmail.com>
Subject: Re: [PATCH v4 2/5] object-file: use size_t for loose object sizes
In-Reply-To: <c255540929c1674613c39b056ac60d48efce7f05.1796728916.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 12:35:22 +0100")
References: <cover.1795069177.git.gitter.spiros@gmail.com>
	<cover.1796728916.git.gitter.spiros@gmail.com>
	<c255540929c1674613c39b056ac60d48efce7f05.1796728916.git.gitter.spiros@gmail.com>
Date: Wed, 23 Dec 2026 05:28:19 +0900
Message-ID: <xmqqv74lt5zw.fsf@gitster.g>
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

> There is no test. On Linux and macOS it would pass even without this
> patch, and with the patch the reader allocates the full 4GiB + 5 bytes
> from the header before it notices the short stream, so a test would
> need more than 4GiB of memory.

The updated commit message explains both the LLP64 truncation mechanism
and why a regression test is impractical, directly addressing the
question raised on the previous round.

> diff --git a/object-file.c b/object-file.c
> index b3b95ee5d4..c312d1db9e 100644
> --- a/object-file.c
> +++ b/object-file.c
> @@ -155,7 +155,7 @@ int stream_object_signature(struct repository *r,
>   * Map and close the given loose object fd. The path argument is used for
>   * error reporting.
>   */
> -static void *map_fd(int fd, const char *path, unsigned long *size)
> +static void *map_fd(int fd, const char *path, size_t *size)
>  {
>  	void *map = NULL;
>  	struct stat st;
> @@ -176,9 +176,9 @@ static void *map_fd(int fd, const char *path, unsigned long *size)
>  
>  enum unpack_loose_header_result unpack_loose_header(git_zstream *stream,
>  						    unsigned char *map,
> -						    unsigned long mapsize,
> +						    size_t mapsize,
>  						    void *buffer,
> -						    unsigned long bufsiz)
> +						    size_t bufsiz)
>  {
>  	int status;
>  
> @@ -209,7 +209,7 @@ enum unpack_loose_header_result unpack_loose_header(git_zstream *stream,
>  }
>  
>  void *unpack_loose_rest(git_zstream *stream,
> -			void *buffer, unsigned long size,
> +			void *buffer, size_t size,
>  			const struct object_id *oid)

git_zstream already stores '.avail_in', '.avail_out', and '.total_out'
as size_t, xsize_t() returns size_t, and parse_loose_header() guards
size parsing with st_mult() and st_add(), so widening map_fd(),
unpack_loose_header(), unpack_loose_rest(), check_stream_oid(), and the
callers in odb/source-loose.c removes the narrowing conversion without
needing extra overflow guards.

Looking good.
