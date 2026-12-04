Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399239;
	b=BCKSG+S5zRIJoGYJbvRQbeI+2EOVJZYnwLfDp/qL6GjWGbGGA7khzYt7ioQVC5uDAhUH
	 aZgO2hb7IWyzs1r/+5o3S4kosEdiWOWs4y/isjnsvJAIqMng/rf08G9fF3fe5biz7i7vi
	 YKJ8+9B4NWtRaOLlZ38St73zO3T5WRSebppsZ17zIK1UZa+KkE713ylr8vUtkl+3cowM6
	 g7P96qS+p6R81m2uOqE5ocTlHg0buZNXpub/6aLM9hskrZWm0pkcI6d8lmo73TAilAgO5
	 UsmAUHIUl7fHDSs5z1wBJkWj8BG660ZI7ywniB/uM3VlRrCV+lMUuwST7pJRrNWnGMg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399239;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=ODiD0hGDPnTYwovjT0SuOZjSeUZq/DyDapCy+NI6KkQ=;
	b=EtqsQ2ZEj2Z71VAYsKIqDRWIxbXwRdPHTR7l+VXrSjwvA5R5exH1l/rrH4fJV/vyBxrm
	 9gdhVg+ebrWPrCd4X4/oMAVvjH/FQOQZyHNQ4S0Gddpk/2uE9gQGH/LfJARCp/njV9R4h
	 jsK9Ch1X7xOZ7n2WvtJiRRpba1SbrVAuJymx9f1zapit4GFW2mFhHaydCRA2r2Zw/+Ced
	 7dGDlRWoo1gjdPH32djQCXHUtQ0/ejR8uUbS/6eyI9W2ZzFVvevsWoESySFG9TwUBJHvw
	 iR/YQEgUdtTwuIoLNOOlWblQVpS9Ofv39xbk445kGpVUxgehxzTRmigtO/SI6i60ZXA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VtE7r9vl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PfVpP2RQ;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C05B606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:47:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C05B606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=VtE7r9vl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PfVpP2RQ
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8AC81140013D
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:47:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:47:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796399238; x=1796485638; bh=ODiD0hGDPn
	TYwovjT0SuOZjSeUZq/DyDapCy+NI6KkQ=; b=VtE7r9vlFJGMb10fh/xelhsdaW
	gn6CvyVTU0HovrduxaxF6LLSPNIAfvFEs+8YIJZUMiEIC7YR6haRXUMQpKPvBNlF
	B0jhife9imC5PIxzqkZI54I/fw9pwwBDk24PTD4SavjqVF5LFUeOFyrtVJP4jztj
	gZMeSjrzFnHh8wtuVS/zIuj/wwW0dtbBuT7e+Chdn0Q1j8ZHh/WDJ/RD+hAZrwTX
	vw4SCfpkRTU88goEsWuUPNbXPjUJiDIazas9colR1o7bTWBc5Yy2wUt1WXAG2ByA
	IoQss0KlKajAm8rY/bH3Pc1hRhih7tlKefB5YApHnWcMsfrLxay7uMIGXfBA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796399238; x=1796485638; bh=ODiD0hGDPnTYwovjT0SuOZjSeUZq/DyDapC
	y+NI6KkQ=; b=PfVpP2RQpNMzFOuCIuReenNIQgjDPQoTp5NyN0GOKAHBnjDaMhW
	Gi401FQjhIbJhdKmGASaDcNdqhe9D+jKIp3t7MEYR9SBIgz95GKKzc3jgOIF2VVw
	xcr8p5MkRVwN/gso2oxl1l6n6KCG7xfqrfCI8/pr1gzLqi/sbi2eMb/JmdjnKGJQ
	Pf91+QpwP/f/mGk20DlCk0B/FQogG6Mpf1npqNFxPy0H/qiwTGMEVoABwu1lv1Zu
	uFbs3S7xBQcuQLMuAsuWdJI+b+F/+u3KHAh2AiBRcg8fdynsAP6p6h1iVuQeIPMm
	yIPgLZtfiSjSkGihVd5862HQ2mP0K19iy8g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399238; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bzgS6KC21dACmpXKsymepA/szpyYMYamAUmKCo8B278l1ku
	nNkI8w3OaQtxMqIUecvmlICLVN+XSMYK7x1cePvuSNwnhcBMqD2U83JOeODgbZni
	Wc6smlQPT2Wn7n4qI+165qqH1ePUI0IwdgVfMCiUHiQNWyaRc0m58lHQR3EbYlXL
	oJHrxrtWU1nwCoPi0NxZNbtqD/WIBwcLpsotxzMVIKWj6iR0IL8i2jBRDGuaS5I6
	fUzVVnef2qp2rbiFUC9eyJjJtGTvEM+ZywX+AAMTh3DHTvNqnAgpffRD1LD168j4
	K6RgtEhUEebLAVmEckamBFZmvG56sT35M+BXr5Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:s0jICDLHwDB4qc6xcuW4lc1zAN/jfTY0tPufXZRgqZ4=:13VJLVbbfFvrnhB/NH1yh0C+Z/CyWbbPuo8LZNJBebE=;
X-ME-Sender: <xms:huASayy70M8LeNUJl1quML3eyj6XoskENvCxLf2ZPqDDOwKzf9yM6g>
    <xme:huASa-cv4uw78tzb3kI2Ae8h9Sia0PvdeZ8--Q0pqQVzegUrXX7SHwq98gjLK6hjt
    QXTZOyPdeb-FB3tAFaYxVhgG0XMEroxLsGMSF97EqualCon-dsISu8>
X-ME-Received: <xmr:huASa2I4JrY7rHHjnoiRJIrH46lGljFmYBrZ0n7380Iy933EvyKr1tgrJPBTKTGmFH4_FQ>
X-ME-Proxy-Cause: dmFkZTE2CksDmoRZgaLvOYqeiL2yXDakirArXvoPlD061gq5H07h0TGDhwnzSsYkZyB/Hu
    Lrpt4v7X2c3rpFsfCGCUlGOPWjcn+n2knc+NVLdIS7N46OPZkcWJzO+FS1f4a9EoG5+65V
    hMwzIPr+GAe+R1wke2F9GgigIDxSjrnCAS7jhc1n6sph3tT7Uff3+RiTw0Xh6iO6bQJKvt
    89BiRv8ASsmRcPl0ulkuu2honmlJQ7VaKJmdQ+MDd7FJkhxlxGJ44y9pQy7odWx/tgKY5+
    PKUVQFp2WGMKjJV1iXV498BlYg2WEHrTowFnFA92hyIgsfgnq3qtIvj5Plyq0M+7mUiLeI
    6bg2EVKzHgemrD86KfrHt6hQ439Wb2gwu8goqh00jBTSf/j1It/c51bnhTxhJTU7zSNF7e
    uVLZNZoUU/eiMncUPFF5ictcOBeforjEYqcyZMQPm/2T0b9HlK2GNJI9Oyq8Z72VA1XjWY
    L7DgH1f2o1oQpfs2f19u7c0fg2TkVR4oTgdCbXfcs0Kwt5JHnpIO+YV+/e6ALjwi3Sspjk
    CgiZ/tndjON+kHT7oAiMJkP0YVyrwAT06/RkD84Wjf33nCGmetvq1U0Qas7kn1pp9GLm8k
    0Sf7wsxpB4EuDrrFn+cXUJpFLZ3mOCCzC3dmSTdbUbRb110B6b8jp9CJT+ag
X-ME-Proxy: <xmx:huASa3GLDMVxqK03sEV7sUA1TYbEGRGMgcIQyEib6TWqni1o2jX1MQ>
    <xmx:huASa4rQYlNYOm6T8Ek0-n2oEF0iVpcg58EQkuloQbiB8MLzMM78bg>
    <xmx:huASa4R5Ow8NUZJWlaKtD2fGjdMdYWaeRIR4snJeQsrrQqw2tifsyw>
    <xmx:huASa9NMARsfhHih8nD-sxIsQ2RqlxjasrcUbxSgs1OpOS-PyXRfag>
    <xmx:huASa9W8OhS0DLxHQlvCjtPp5Fqh_plbnH8ZBEtZMDrtReRGzPoY6XSF>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 4 Dec 2026 10:47:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c39b636f (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 4 Dec 2026 15:47:16 +0000 (UTC)
Date: Fri, 4 Dec 2026 16:47:14 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH 3/6] t7301: demonstrate "clean -i" ask mode deleting past
 EOF
Message-ID: <axLggoDepprG_SCO@pks.im>
References: <20261122140347.41990-1-gitster@pobox.com>
 <20261122140347.41990-4-gitster@pobox.com>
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
In-Reply-To: <20261122140347.41990-4-gitster@pobox.com>

On Sun, Nov 22, 2026 at 06:03:44AM -0800, Junio C Hamano wrote:
> After builtin/clean.c:ask_each_cmd() asks a "remove this?" question, it
> reads the interactive answer from the user to decide what to do.  This
> is done in a loop to remove potentially many items.
> 
> But this assumes that strbuf_getline() clears the buffer when returning
> EOF.  A "y" answer on an incomplete line causes the command to delete
> every remaining untracked item instead of stopping on EOF.

So... I could type "y^D" and that would cause all subsequent files to be
removed? Awesome.

> diff --git a/t/t7301-clean-interactive.sh b/t/t7301-clean-interactive.sh
> index de59ba3724..73e923d212 100755
> --- a/t/t7301-clean-interactive.sh
> +++ b/t/t7301-clean-interactive.sh
> @@ -381,6 +381,26 @@ test_expect_success 'git clean -id (ask)' '
>  
>  '
>  
> +test_expect_failure 'git clean -id (ask - EOF without trailing LF)' '
> +	mkdir -p build docs &&
> +	touch a.out src/part3.c src/part3.h src/part4.c src/part4.h \
> +		docs/manual.txt obj.o build/lib.so &&

Quite a bunch of files where it would have probably only required two or
three, but okay.

Patrick
