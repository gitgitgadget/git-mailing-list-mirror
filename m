Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797515381;
	b=JD3DsBMBrv7X4AHb5pRD2YdANIUEaDR7Ms/ljuU9puot49KLX2jnkua8zWddhYJF+q+x
	 aZ1zBGQx5X5QsYfT4GeoAA7h2d5Gud+7BAfcmciZ42iqfwIXUUthd6mDnwpPqVfB1N8Q6
	 48o/I4kioSL1uDP5jhZBo/cirvcWsWnd070KH2IWntIh5ZoyYAfn0Ug4pOgz00E7uwNv/
	 p9RYg93KyuEj77BWoZtxEaek6eiLrNR1aBTeKZQU+aFeuER5n9H7AkL6TEB90m8AICGTh
	 DLAna2qf9ZQt1eobHG8EHqNrXoMSOGRGtlnBsLzG2PYytrQF5yxoKFRzxamDckIdcrQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797515381;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=9+bQUKjMIz+Nrj2ys67kOGB6arwOGt7H4SubgnQlOWM=;
	b=SSr5yBNVlulXGZmX92u1j8c0n/C30xNQgaBLgnrQ9be3PCPXIZE8lNNpPF6sMrXJLlx2
	 r20XXiLGQL+CY7xwe3ZnPvL7gl5M51BbmhHxrXpsqEc+38KMiigBWnjsZImJo00JtE/0e
	 WJ8oiU2TURsXqzkRQ0DOQhqpG0d2Pj7mqv3zfYQkkSCPMpV2Uzn4lsusKAXC9GSk1qNTP
	 LgsbhjntugWslYxk5Rs1SHlB12TYVYUK7eBPdfTTZLE3UfboEmAwMudoH4kIRCXp+Muyb
	 OxVSgW5K7Ah2wWF55uHTTRlCS5SJpgQV6BqimTtEkBs4QZacf1+UG3XsGgM0K0BOyig==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="lPC/kCW9";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aTxbAAej;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A13D4606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 13:49:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A13D4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=lPC/kCW9;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=aTxbAAej
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E9E647A011C
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 08:49:39 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-03.internal (MEProxy); Thu, 17 Dec 2026 08:49:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797515379; x=1797601779; bh=9+bQUKjMIz
	+Nrj2ys67kOGB6arwOGt7H4SubgnQlOWM=; b=lPC/kCW9wUmbiTBxGipuEFQT1M
	y1FWxe9aV71S3X8KTgxlUjBKn6gYw/F86Y50vPjJp8Q6WIdVtDCcwLdPJP/VtJFF
	2jILYH2WRyja/IklKso8feXifYHLz31o9qFMGQ43EoXcDTzE09+CzUweEBR2LUgH
	U6UAn048bV8Sbxsvo7Cxba7n6tzgfSwfZy2LsdlX/7d0PIWwiKan7mL5bynMOZaW
	7EFTJPT/cDNGb58KKPdw3rvJsyuNnz6sxS2fJjzmu4cKITzZ2wdRd5zUl1T5+WzI
	loaXSysxcRYaS6SkqRfM1Y6ReU0lN78RP1anJ3maX2wXbcTJyPf4x2kbSEdg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797515379; x=1797601779; bh=9+bQUKjMIz+Nrj2ys67kOGB6arwOGt7H4Su
	bgnQlOWM=; b=aTxbAAejjTm5GeYgv8Pl9gD8fEcmIuVCdHnDBRK1U+PjbQo9dpc
	MYaAndLxsZ70B5+ang6Wn2lq8aiQNL6WDEu3XfbxeQ21+2WRY0fSqzsH9PLXsx15
	YOMB017wFWP30A0KWm9KNBdlb+h2nx5KTPfV4BoWOTfRPeXHv7JTfmYK9D4edhTw
	c+opz/ahYLCsIJk6y9E2h3a4JnBRI1apMrmzjiP+Zn2G1/5OqSZxbstxzKkukOlR
	8kbzaRlkDsOxDYiNoTgcpLSZW4peKVrXrTOHkkmxVQ0XoFEAPO+i9YCKpG+Ncyd/
	eY4uO55jUYA3xrSf2Rr7i94Uc5e326Y5TGw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797515379; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:R9iCwtm6usWG6uBEJXy8Dso6TARqnsb67FXde7l36x5oBQr
	l/iok9ASZsTQvIZixFRVkYeFVaL4uOOIo/B/3NQomGRCcqgTIEYAXMrh/SyVUF6z
	6/JXMpLC5YISQ0XZXmggvasJq46nrk5oIOAyFpSw+UYqnFN9lZVXbAX4dB2R+AjZ
	Geb8p/InEKT0pYwoy+IoLGFns50G6oMQfL9pf+2OF6kLle9eEGeTsgo8Cxg6AT+p
	KsP0d4n42qgYU2+/UxflG3rhiRhN01cMx262Vv2rl9pw774JdLr6NV2ngVWg/kF6
	TxLM5AIfM4D5w5ZbIKMMzoLUwqwzr43rNUYjkkg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:AO7ZMp7b2RnHSbMPKNW583MXmf9maelw3NRwFfD1tks=:WblWZQ05DxdNKEInzGsIJLtMYclwGVqY4QB7NfOegQ4=;
X-ME-Sender: <xms:c-gja9ncyoJa5Of512OQ6cElCgqASAstyZ47x9jrePZ1XZ3g2nUBfQ>
    <xme:c-gja_2-BRzOK_iuie3YH7848aQwmfrvVDsWm6QzKtDjxL9BJ9xvUABou960DrauL
    Ny5PebUVk7P2nVvi41hzfMDesn73YHjBBmfyhvWSwNela_wUHpDYw>
X-ME-Received: <xmr:c-gja4qtL_34uCCOr9UPb-3thhYmxSuMfo4bhcq2IVES2dBQQQdLxfY80rFU3TvsbxIlYIY>
X-ME-Proxy-Cause: dmFkZTEkjIC0xp3eK3GC064vopaNMn5iRMYEh5f6uePjsZmbXGn2sGoenAwPAMNt27quHd
    fPQU/jqHrzY6y3qqf1M8sxfh5eg22mAEWKmnfCO+JNxXjAP89RuhBrE+TF8SriVxQzybzy
    Hbx/UC1DraI5t+gX7jkSigkKWt8ORTrivIMTAs51iUGeQ97Q3EhUJv2ccOdcq42LtSLNei
    jexCEf/M3vc9n+pdYlFciK8JNvzIQuxiv4DrcN/wZxcXVGXNDeqKzxjVGuVoB2RpopGmPt
    EKFV6TCmwRZCTldTIygBOkooGb79dmOpZEyprFs0f2NPYn0k25fiwXLi2jFE4UltCaWsDX
    UkvRErq+vrzbMzBUQAoPNZ+SvoxmayrskpCNyWu+Wd14jisqZRCPPU7PdypZt17p86UwWP
    GyaxY1JTLTAvsWy0ArcvaNpfoW5PR4Ksc1U5dPJkCyklA3NFl9wYWzQiRVIIXPW/Mrs6Jm
    ENGGPUw9YsAqoqOS6p2kC6NSkSTL4npK2AC4eyrz8Lf6ImR9r/rAVpvI63A+EYAhlO+bkg
    OTYu2P85YLFOA0iAZchAif3tv9pahuRLstIubWQVhuOXT4ZOf7BTXX1fi0cO0hq9Nv/GHO
    3EZ8yy8J8vfwtJu8YEY1Ps/zRGmMZ2DGt+GxAfWRYL/CqXT0WYYyDTLg01cw
X-ME-Proxy: <xmx:c-gja8ftjiN99iDaKTa_RYOAcf9qQHn_WcqqoGeP7jDpKtTSAWqsgw>
    <xmx:c-gja3o9MQDXNDKxZ5KsCvTytDeU6qLp5Qfb93URRWcxXIaozw9qLg>
    <xmx:c-gja9EWQRklOCfPrJK87sCkGIbBMWPwrllkgpN33qv7u2TPi0TSAg>
    <xmx:c-gja3uQzQnzoF58kny1Q0ORHnNPTLZ8bEg4uc1icZTVCKzn8Ez6yA>
    <xmx:c-gja0JkVdeBXKK7SUh4YvZM8plvqNQbeveDYEVxsA98xyNz1Q0g6WVo>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 17 Dec 2026 08:49:38 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 80caa354 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 17 Dec 2026 13:49:35 +0000 (UTC)
Date: Thu, 17 Dec 2026 14:49:31 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Ophir Bleicher via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Junio C Hamano <gitster@pobox.com>,
	Ophir Bleicher <ophirble@gmail.com>
Subject: Re: [PATCH v3] difftool: handle invalid paths without crashing
Message-ID: <ayPoXCPjZOxdcGM2@pks.im>
References: <pull.2503.git.git.1795354765127.gitgitgadget@gmail.com>
 <pull.2503.v3.git.git.1797511177067.gitgitgadget@gmail.com>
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
In-Reply-To: <pull.2503.v3.git.git.1797511177067.gitgitgadget@gmail.com>

On Thu, Dec 17, 2026 at 12:39:37PM +0000, Ophir Bleicher via GitGitGadget wrote:

Please make sure to respond to review feedback directly instead of only
posting the next version, as documented in MyFirstContribution.adoc
under "Responding to Reviews".

> From: Ophir Bleicher <ophirble@gmail.com>
> 
> An invalid path can cause make_transient_cache_entry() in
> builtin/difftool.c to dereference a NULL pointer, resulting in a
> segmentation fault:
> 
> $ blob=$(printf '%s\n' DEADBLOB | git hash-object -w --stdin)
> $ tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree)
> $ commit=$(git commit-tree -m BADCOMMIT "$tree")
> $ git difftool --dir-diff --no-symlinks --extcmd true "$commit" HEAD
> error: invalid path '.git'
> Segmentation fault (core dumped) git difftool ...

This is starting wtih the description of the problem now. Good.

> Check the cache entry returned by make_transient_cache_entry()
> before trying to use it to check out the path. A failing
> make_transient_cache_entry() has already emitted "invalid path '%s'"
> when it returns a NULL to the caller, so all we need to do is to
> return -1 to our caller to abort the command.

And here we document the solution, and also call out that we already
emit error messages. Good, as well.

> diff --git a/t/t7800-difftool.sh b/t/t7800-difftool.sh
> index 0079aa9da4..a1b093a385 100755
> --- a/t/t7800-difftool.sh
> +++ b/t/t7800-difftool.sh
> @@ -929,4 +929,12 @@ test_expect_success 'difftool --rotate/skip-to error condition' '
>  	test_must_fail git difftool --no-prompt --extcmd=cat --rotate-to="3" HEAD^ &&
>  	test_must_fail git difftool --no-prompt --extcmd=cat --skip-to="3" HEAD^
>  '
> +
> +test_expect_success 'difftool handles invalid .git path' '
> +	blob=$(echo DEADBLOB | git hash-object -w --stdin) &&
> +	tree=$(printf "100644 blob %s\t.git\n" "$blob" | git mktree) &&
> +	test_expect_code 1 git difftool --dir-diff --no-symlinks --extcmd true "$tree" HEAD 2>err &&
> +	test_grep "invalid path" err
> +'

Good, here we now both verify that the command fails with the correct
error code, that is without a crash, and that it complains about the
invalid path.

There's still the open question from Junio whether we really want to
print two error messages like we do now. But I think that's certainly an
improvement over the status quo, so I'm happy enough with this version.

Thanks!

Patrick
