Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798437236;
	b=h0DmKkL+6EpdlnDt9FEYhTWoyv9aRf5CJ71cO4efP9adhqVMEn+c1oR9jOVD4nm6Hmul
	 hiy2oGXns9rYKar5NedvYOXOgqqbaA2tB6efs1kSzqPQ/OK+gjznUJEXTxQw5zAPu9wKC
	 m7kRMaeazv8NmZsruJsnOAf/LEjXC424YuS8BwsQxykOCmfdGx6vSskYHBhZiSv44ZloV
	 dBlLisUDI8GF2WyTOH1ALi7xf5495GwJujEiAM2qgcQ0fqlIVu9Az5rwVOUOF8ctayyZF
	 jElDVI5h6UlJCc6ZpBU+LaNgqJpe518JosiGf0LZ5VJsEKKmsFrwixDZJ96FrU7TIfw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798437236;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=kzpPLZqlRyFcL1vQVkEH90bVhBR188IOO9jur4+yeL0=;
	b=xEt316+QgQK/KIjXCIu5iZwj6OnOiic1WjaYq2wiD0m2OUwCgf03cy0uH4a/7vogDlzO
	 XZ49rDTiMOpdbNF6m39yIPJ5c+pru0OWxJ3dyE/O/0N/UO+1wu/3lgwkSfJYYQKX+026M
	 NtfxRi1g8UObWlMhy7YGW408IqqfvBFoobp3528HKwKZ/sUVPSUSfqkoJI88+4dyTce0l
	 Du4k/XNUtUalX1n1lfnEWhoiJXcDIBXKYFEjpbfsxsJ/DLP+mkOUwSiGBrNaaRw5UjQGz
	 aicXxHSnEilfpT7jXmuCNeYS3s84SILxQKBNX3OtLbi+6LnBXTd5qf3ksCTCR8cpZEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=X6Hd5LWL;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dx1liFj4;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2421B606A683
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 05:53:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2421B606A683
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=X6Hd5LWL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Dx1liFj4
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.stl.internal (Postfix) with ESMTP id 4AB3F1D00161
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 00:53:54 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Mon, 28 Dec 2026 00:53:54 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1798437233;
	 x=1798523633; bh=kzpPLZqlRyFcL1vQVkEH90bVhBR188IOO9jur4+yeL0=; b=
	X6Hd5LWLSuyWINfZknhgekmyEA7MxQdPuzaW2GIarx+dh5JiA1VfrokmtWfhnzCe
	am/vaVWbsTolCBCOfJ9IJHFBQXpTJWianupRZG+H7eEbueVSHqgRxoEAox72SzAp
	/J/NkZFMGmFPIA3Hqy9xi0Xdel62BrECU4rRtXtr8/P9UCJz1LZI27e/OALby8ek
	SUcaGq+EEPWUxL2vyJexW4D/E+JTtkjxoBfv3lvqvnyAICuwmzY0LHEjr7SlRaYX
	Nbr25pdWH63lPDZLZhd6CmF7r/0N3yRGNzAfsnUHaZFnPkeDDv3esGCe5iAW1elU
	HPdbk4TvCUxBSTzTrrIHIg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798437233; x=
	1798523633; bh=kzpPLZqlRyFcL1vQVkEH90bVhBR188IOO9jur4+yeL0=; b=D
	x1liFj4KITTXb1xzpt4T9nNgBdtD+DEFsLPc4ks1vdXK6unfApqL4egqgrRphVuw
	Wtsc1NJvgyWRl0lOK2UhYxvSFlDGnHaAVYtX3xflDgtcOhMfao1o1ERFWvkyNQdU
	MfsHDFAsNQShDC4OSG0VcEjT1pfOVSXJqF1mQrnBCjiZhookT1ChetYome3A+2i2
	ZE5IsPnfVuUZerFwOdOUYNKbl3SFZAgYr993hiDFCIaUg4fNHC7iZzj8FPQaSmiI
	Sdv/2wDl9W+ly71sjmEtfFqKuzBY6UV5YGD0N3/Gf3pS6CC5iZOalqwLPQ1C3Kmx
	KpcuVg/1wkpR0aSlgGepA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798437233; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:H1RFOyo9juQ7FLlcMnr7rT4eHHx6PM876Bp1MJAL3K2C5e2
	fz5iqjJPogbAzA/Lb2ki1IPbK0JF8tiM8GwxQVTakOQi8MJCk8Tql85qkcxCO+Ef
	MlseBtGn5OI0O8NEVfQhohpxnPlzSNQMT1pZUkx4XsmygqO5xUigkhBwmMlIjOHh
	m2zROJYRohTmupL8l74FIJlXeljdn4zhmP8GG1LiJ33/PeBicxv8VN1gq7V0XqdT
	sYCGXHF7TM2TEt9lTvwLuC5cw2Kp00gOarbro7/N+brRDrSqURZmiubHBrrl6Oj2
	Iv/iis7t0OgPK4M0o26y0v2J3Fu12aMUXDgwTQg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:mnGXjl0JXk/u9N2L2qsgpmw14FeF+YBopHf6lMs/FDs=:S0H2tUAjdJY9LyxDF1mf2TGH8LBgDLBO0GoeihvoUU0=;
X-ME-Sender: <xms:cfkxayiB8vP0jGu-MhYqNwsGE09ATuon4xoorLqmfcnMEEW4ngcmjA>
    <xme:cfkxa6fl_DDLZnGzsgW90WrSyrQMvlHZFztEgtJ7-ocYykvWDAXbCItDR224mIqR2
    J_CZ5H8RyIoIH-wwoLQZf-UiXPyGlL-BBUKli_UI2S4QZ5wOnn4VA>
X-ME-Received: <xmr:cfkxa3fac86PqNYwgsIHQ2pjuBn9ThBrknXQ6EYRiH7xO3C1jaUsaNUGrIH1_f4Z5ffDzb2--7IFIs9GZ7jAsdp7rwjJo6EVxg>
X-ME-Proxy-Cause: dmFkZTGqC2+lKsJnrxEX3HvGGzkRZpzj1ABr4KHhWdYRZa1OiAlFkhzriyAWGT9d8oLocN
    nfs2XnRG/2K9pexTtZhO/bjYE97hhFaE5lSr3GxpdyEILL5CPRF5xF8dhzqVGQcq/yxPGg
    rNeC6gtwa4+3QLszUVCd4bD8eSR/cLcyLIFLalOrJgvLN3SvvSliVBzINR3acJXoBie+nJ
    I9mzy22JG46duExQe6iDn1rb+IEaiZo+99uZ1Ixfz6UZa8tauUORJLdpzdiheFXnKDAA8u
    Yz0QWHax/zi6Jlnbm+yCJDY3lUiJa7rhZ9ZmaauSBCSswRxyF1OhXDz6lL9F0S57116SEJ
    O51CsZV+C9gF96vH1QCAvSGm0XslUBkf12SHy7V4D08dK0k48q9ET9G9ziho4IbX+93zKN
    n4r/uAXvvcF0PuE2DR8OdfjMHDE3Dq3LdtDJ/wb5KlS3PHGUNJcepntFg1lXM0RxO08LpG
    4QtZPtLZH5PeTCQgCTYMtYni6+x4viNRR86Ffo5H/vpH90BWZ2i02yr9hF6nT4WQkurwgZ
    bhpOy08g2v7uAmultzrhduafgVf4YQFPZWRQRZcNjYmgv1ZncX2VS/vWwrb96lOferyd/H
    dP5kJvz7L8GvVMGQb+2GmtjBB3pwryk5q3ZGNhPY1AaOY2JbJj4MnUdJGj+A
X-ME-Proxy: <xmx:cfkxa09yGX7LpkawsxP9v2bM5jlFCJFefuva-zGzs6x97W_eclLnKA>
    <xmx:cfkxazkhvtrmtlU5JEJJI15gkdwknDtCg0N5gj9abgHuHw5EFQhssw>
    <xmx:cfkxa2_c6g2CGL4_bNKzRIx8LaKAdw2Nw0YXHU1PjerjAuYyGI01og>
    <xmx:cfkxaxmfMtVxR5fbRMzduXPU4QhlahUXjdGtpFmWdXPaD_V8_samEQ>
    <xmx:cfkxa--XQNGA3jn8eBRSit3BvteU2TBbMbngiayumgCwfL-2_aVUNxX1>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 28 Dec 2026 00:53:53 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Toshi <me@toshimaru.net>
Cc: git@vger.kernel.org
Subject: Re: [RFC] Add a config option to control CLI display language
In-Reply-To: <CABFfzquL6SYqCMBwYntE4J8W1VfpEYWMo4CH+wOhCS00A=U-bg@mail.gmail.com>
	(Toshi's message of "Mon, 28 Dec 2026 11:19:10 +0900")
References: <CABFfzquL6SYqCMBwYntE4J8W1VfpEYWMo4CH+wOhCS00A=U-bg@mail.gmail.com>
Date: Mon, 28 Dec 2026 14:53:52 +0900
Message-ID: <xmqqld5aj6hb.fsf@gitster.g>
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

Toshi <me@toshimaru.net> writes:

> With Japanese CLI translations landing in Git 2.98.0,
> users running a localized OS environment (such as LANG=ja_JP.UTF-8) who prefer
> Git's output in English—or another specific language—currently have no way to
> configure this in ~/.gitconfig.

Why?  Are there many software packages that allow this?  I've never seen
those who want to run most of the operating system in one language while
using the C locale on only selected software packages whose configuration
systems allow them to do so.  Without being convinced that this is not a
particularly strange thing to do, I am not interested in going in that
direction.

What makes Git so special?

Or is the Japanese translation for Git so horrible?  I'd admit that even
though I write much better Japanese than I write English myself, I
haven't carefully studied our ja.po file.  If that is what motivates
your "I do not want to run Git in ja_JP", perhaps a more productive way
forward is to contribute to improving the translation.
