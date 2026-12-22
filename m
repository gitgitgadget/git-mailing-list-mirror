Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797970703;
	b=yMP3erjF+6gEr19qBnZcgoO7BlkypEphlla1YohXfb9U0fTbJpJmiSdRYgiZoZ+QTCyM
	 ceP5Wi/3OZm2FrjVVZJqxres7+P1WM84+SwvSdTnVJDDguxDhper32TAvn0sh74OTb3Xr
	 gcaezCW+ZVq3S+V070YTZTq1gADu0syGK2v9VNeRPITAbglIDqnZZUb7sDcVPWhBeNQjq
	 SYiDTQ8RFg14Pl44MVIvvnlbqEOEvEjDI5CiBHSAqWm1LM4vklRljUqmmujLhexOgx+AA
	 E5UVTldwQgpH0FtvzmNcknPTQF2Edk/Tbj/qxxZW2VVOC1cITzg3ota2o1u9tmDxhuA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797970703;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=m01JJjiIDfn497fXN/agK4chdLA/DJXqtv2y1f+sX8M=;
	b=YdcRAqJC22lh0oL0eLeITvWP14EO/WDG96xpu70nHyzs+5iokvsd1tNInuHgnD9NOVxE
	 IHmAKcFtbcWIZ2PKYTWAM9TFxS8nN5LlggeREPEgWCbYM4aMXqbeh/Dhi68gVNNHWl/EB
	 04BJ3iLRC80E9btPehhh/lXzph5T0eq3rpG8i2X1QhzUMeh1Xpo3Zpw/JxOgx4hx7B69w
	 AnyAAROdMg/SFM8MrbkysxmTtHCzfjySDyTzItgZJLnj63uc2vK0iUOAZe+i+aDc8MHS1
	 4qlgq3AkGVmKpaQ36258qyn6yvRaiau1WDX5l02ecWluifuMYHTRKQJXaS1etfuTzAQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TpfHqL5L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hn2AWfl8;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9C067606A337
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 20:18:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9C067606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=TpfHqL5L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Hn2AWfl8
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C67DD7A0178
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 15:18:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 15:18:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797970701; x=1798057101; bh=m01JJjiIDf
	n497fXN/agK4chdLA/DJXqtv2y1f+sX8M=; b=TpfHqL5LHGT5DRKC6Kv4pofhcY
	GEBMoK6t+OxO5omzoK82TQfQMzaR7WDmX0a5rrOyglnUmNdyYvetwRPAPPaC8awO
	14dDv4Uz8Q3vdC5IPb8A05HJusXKFP0uuWbzWLMCgiwbiZmyWTLQxB81XrcpWeek
	aIu6rCZRpgBY3/zsRhFNznCZKMxZBt3kdSnXEC0fAriHVj+LO7CzGdqDABj7exhI
	Mt6MwPzWCH7RXceIVcpD1Qn7yYcTc7n4MqD8d6VgvX9cQ3ekCfm1XzFWj72K0mbo
	V9+C2QAkrDDaFwLNvEmjA0wdSpv0A58mrfcmc0XCgF1ibcUgD+0+wp+O1c2w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797970701; x=1798057101; bh=m01JJjiIDfn497fXN/agK4chdLA/DJXqtv2
	y1f+sX8M=; b=Hn2AWfl80L03RdvvbEwQI7LIiZXtQWkxUgGrEFAmt6pnzgqEkq7
	XiE2+x71S6bWt6YGTuYIsisF7CQbKq1KVb2+Ptklu98IWIgvkEbQSTrMxpdfFgjG
	E2uC9toz6HwaSt9APtZVZuGd2UEiU53Buzw5+bPzC/KISO5E3HkZvSzciRzSZmTb
	BTCPnGy9zyZuc+AT5YHFMyuTw0QYkXyqWkYuVicuqZG50HVrfH1taAmy1lCTPlc8
	eke0ZhATUiTMIENe/EWWYxA7V1qHAltfnEM6YQq5KnMtDn2kw4Lztg8kVsLE8Lp3
	SQptNwA0uTv9+RKHHwuwsgawNctwI/QsUGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797970701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KahhIaIee7p8t6nB6CFNiAfnIkeIIF2V0BgfOx4oMVKsvdZ
	Fe8J1sr6ENRk2flsSMVtCv+negqLetpMSStBTFlMU8Td7Ipm4v0ECng0LNfR/8Xd
	mlP5dW3zG7oFcUJeh9e1tQtDfMaPlhZA3cKCgsU5M4jSaIEK4o1fsnA8U8oqsFQi
	bckzqP3ZpuZZFOrKhpWjRniWQUoJQbaB8q4IlVc2PQshKSS1OTRTMiOZTF1kJnUb
	d0QmWh9L/monki3+00YV59INjiBTDKyOnslSeEcx8DoOGYOvOvKimFz418vAVCyx
	FAcFMsW8HipMM8M6xEDLrS4J2iRLHh3lBcI9ufg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:trY0YKm/h1GB0+I2FfNMOAdujug//o2jG0Lv11S9gC4=:kmseg4YJCYLHmxywHS4FikLAo0i8WDFJp1u9XuJrLa4=;
X-ME-Sender: <xms:Ddsqa76x8J2qDp9CZvYrxvKzGrQlyd3tUbVzL-Elr2ON3fyVonqYNQ>
    <xme:DdsqazJmIh2voVJ2wWrZwyPHfkPmwvLsuD95sLNll56SUu41-n8Tud7yUBl_kLPj5
    POuBfOBY7knJTFHDYVEVq2SvHesNMh6MYyDoZiLnmmJRulCZTZOuw>
X-ME-Received: <xmr:Ddsqa0tL0sz3hqKbXzoPFHkz7-Gwlx1qL0OPkc-ArbNruyhLGFoUuXzGdL-9LFwarxcAE5ChgMtZvphoBfsRjPKNYVlAVpt_gA>
X-ME-Proxy-Cause: dmFkZTFSYlrrldaNpGOGuUbLID1GvtJrojTZD9wRr8W+Bpy9lE49NL3/IP1pCjB2ysk9Uh
    PwEOHAA6BlfKVnRn6LboTLDJtJLULv9n+ZGILh1i4ick+B+aadeHvmQDzQWXnnhn9LXTsT
    cQx1GsHKbHXje3cbzzbjMRV46Tlv56VoD6+EhVRXV3R6ZhMv5uv/k23NynBNhRGZlOTLHY
    vEi0upGAdJ/CaBGbl9CbIDj0oHV7RQ2YKEDDCpPLCxdSFVFV2eXTjItFq5h/HIGOwtELex
    i/EkM/uAg/9BVCQ/RCGKpA+UdyQd0rMOsb3kuD+2Qhq8SdMEJvHnXzhj4taJMNcaI50UZP
    P/V6Whu3FULk7TNr4PwbvZ/yEDWBUGSsPdJtD9QDG1vKnfytCulLIqOZ5ZMngoMmq6pckr
    VKgYUK/KfKOqrU9EkFpwYnAXC4aKq2cD88LogxcpI3OJGoE5JtlYn4s0NJopaOGuy2uDI/
    jZknz9GJkTRRoKxYduf4j5evsu5sFGA8NLFsC/abBf4P1IFQtbGDtGqa65G1wqr/8iaL6/
    zn4UXw54bu4UE39n8h00I1RMDRx5Wm3UpaEiWIplMTuNRrmSBIKN0DvdEzA1hyCbxGe+nw
    Lkpmoh+yqJit8YzjxOk6z0u5K23w4VYzQY51gvRcH/6f2d8qUSDgbQWlQI3Q
X-ME-Proxy: <xmx:DdsqayLfAieUBw0aFVlfXMKng5IuUgy5mHCgmEMHtLNBZqdDiPAcXg>
    <xmx:Ddsqa99hvqf3ZgAy-X64fEcjo__RPiThaqtd1X9a21In3R9rZ6Puzw>
    <xmx:Ddsqa7xl32X7xXA5yI7jozBNTz-Eb8BRik6DXErcFb2gI3m1ZlEJaw>
    <xmx:Ddsqa66Ur1rYmHkCyB_e1ZSTAjI6bugjP77U92y0vd882Z3URdbSrg>
    <xmx:Ddsqa9btPUoeAxsHeHB3F9y2idnJ7iPiemE5EoS6H_KJDvTWEPHt_1BJ>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 15:18:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Elia Pinto <gitter.spiros@gmail.com>
Cc: git@vger.kernel.org,  Johannes Schindelin <Johannes.Schindelin@gmx.de>,
  =?utf-8?B?w4Z2YXIgQXJuZmrDtnLDsA==?= Bjarmason <avarab@gmail.com>,
  Patrick Steinhardt
 <ps@pks.im>,  Jeff King <peff@peff.net>
Subject: Re: [PATCH v4 1/5] object-file: check size of inflated loose object
 against its header
In-Reply-To: <a41dc19a239406c7fb8652ce3d5ba3eeb428d5ad.1796728916.git.gitter.spiros@gmail.com>
	(Elia Pinto's message of "Tue, 8 Dec 2026 12:35:21 +0100")
References: <cover.1795069177.git.gitter.spiros@gmail.com>
	<cover.1796728916.git.gitter.spiros@gmail.com>
	<a41dc19a239406c7fb8652ce3d5ba3eeb428d5ad.1796728916.git.gitter.spiros@gmail.com>
Date: Wed, 23 Dec 2026 05:18:19 +0900
Message-ID: <xmqqzetxt6gk.fsf@gitster.g>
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

> If the stream is shorter, the rest of the buffer is handed out as
> object content. For a commit whose header says 200 bytes but which
> holds 44, "git cat-file commit" prints 156 bytes of uninitialized heap
> memory.

The rewritten explanation of the MAX_HEADER_LEN case is clear and
pinpoints why a long stream only slips through when the entire object
fits in that 32-byte initial buffer.

> @@ -247,6 +247,17 @@ void *unpack_loose_rest(git_zstream *stream,
>  	if (status != Z_STREAM_END) {
>  		error(_("corrupt loose object '%s'"), oid_to_hex(oid));
>  		FREE_AND_NULL(buf);
> +	} else if (stream->total_out != hdrlen + size) {
> +		/*
> +		 * A short stream would leave the tail of buf[] unwritten;
> +		 * a long one can end inside the header buffer, so that
> +		 * only "size" bytes were copied and the rest dropped.
> +		 */
> +		error(_("loose object '%s' has %"PRIuMAX" bytes, "
> +			"but its header says %"PRIuMAX),
> +		      oid_to_hex(oid), (uintmax_t)(stream->total_out - hdrlen),
> +		      (uintmax_t)size);
> +		FREE_AND_NULL(buf);

Because unpack_loose_header() only returns ULHR_OK after finding a NUL
byte within the already-inflated prefix of the header buffer, hdrlen
cannot exceed '.total_out', so '.total_out - hdrlen' will not underflow.
The new error message cleanly separates size mismatches from generic
zlib stream errors.

One minor note on the sibling path in read_loose_object().  When a loose
blob claims a size larger than core.bigFileThreshold, it skips
unpack_loose_rest() and goes to check_stream_oid(), which stops once
Z_STREAM_END is reached and verifies the hash without comparing
total_read against the header size.  If a corrupted loose blob hashes
over a bogus header and shorter payload, "git fsck" still misses it.
That is pre-existing and can be left for a separate change.

>  	} else if (stream->avail_in) {
>  		error(_("garbage at end of loose object '%s'"),
>  		      oid_to_hex(oid));
> diff --git a/t/lib-loose.sh b/t/lib-loose.sh
> index 3613631eaf..807fca6f05 100644
> --- a/t/lib-loose.sh
> +++ b/t/lib-loose.sh
> @@ -5,9 +5,12 @@
>  #
>  #   oid=$(echo foo | loose_obj .git/objects blob)
>  #
> +# If $3 is given, it is written as the size in the object header instead
> +# of the real size of the contents.
> +#
>  loose_obj () {
>  	cat >tmp_loose.content &&
> -	size=$(wc -c <tmp_loose.content) &&
> +	size=${3:-$(wc -c <tmp_loose.content)} &&

Using ${3:-...} keeps existing two-argument callers working while giving
t/t1060-object-corruption.sh a clean way to test both short and long
streams via "git cat-file" and "git fsck".

Looking good.
