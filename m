Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797206856;
	b=3vRYjyiAnOhPAknfb2BtL1yTW1hzPI+6P6E3ZzeJ/R6WouW8xLlVMRivEFt5NLk0W6Es
	 L9LcueH6UGwEXmxcIoyVV6L2ZcvoXB82I4Fn5kXHtcJDp52cGxJNlz4SIRnadtTogggK2
	 92qNFAqynV0zftAg57OSEl/aj1aXByYVROucjQp7oKAKykTO7yByGuPMu6clPy3BPAurR
	 AI5Vefx+yZfjhCIyWSGn2RRNal1hx/HudZ71H51LoBln80S5JmTGRYzFoI6UaaRVgoIh+
	 wi0zvVqdebXFun9H2IPtuVjaE2kNyQjQEoPN6XxXgXyANJclUAAt+Tgzx7NnaRIuWdA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797206856;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=/4PsR37ZsJToYQuqEI8H9cYSdF3gnzTE+scA0s9aodg=;
	b=LOAd8P7tI0S4gXB/cUpkYv50w2YxNxyl870YWHII+SkSWyhlEGMUTOULpjnOD8dr3AFL
	 XohJhxiKqu/QSy+gdmeiMKrGOPOo0NK0PD3PABN2dqrF00vudTE4+xT6B3Xjhu1xXhzMj
	 WBpoRPKGJx+1YnEIrqiWQhff5p/T42VjejifXE+OKI7ZWgtq6xqOAo2bSZSc6k2raI2qb
	 1xP23pwHyk3XDU5zycjkU83sZtzNOYkxbRTeX5Y6/xMdUDq/kju6V3JHQvNu0O47VlvrE
	 V23vetaMIFJfY8Z/K3JFH/1IV/VGRuB7zcZ9NSCFLqdHkOZvIZElhs3/Ic8rNnQOroA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EtslO+ot;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oXocSV3W;
	arc=none smtp.remote-ip=202.12.124.149
Received: from fout-b6-smtp.messagingengine.com (fout-b6-smtp.messagingengine.com [202.12.124.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1019606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 00:07:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1019606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=EtslO+ot;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oXocSV3W
Received: from phl-compute-09.internal (phl-compute-09.internal [10.202.2.49])
	by mailfout.stl.internal (Postfix) with ESMTP id F3CCE1D00188
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 19:07:34 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-09.internal (MEProxy); Sun, 13 Dec 2026 19:07:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797206854; x=1797293254; bh=/4PsR37ZsJ
	ToYQuqEI8H9cYSdF3gnzTE+scA0s9aodg=; b=EtslO+otmebRorWWRXguF3avnw
	4sCpZzNcbzWaI0xqMs4T4YeA26XyWGOqZUEI+hB01n7JAD9S13i+MxvnO83PVUcR
	RUd9Pa4bo9HxjzC35tcaGEauDufi/R8ofE/M11SZmRr3CnXC5XVkKXPVtDdAkUcY
	EEtS7hr/JfjCSlBmZnrFMsjXCn7ui/9gDOatwoKecxSpdqjdHJkfTfSSnhMYBa3n
	0Kf1zqECz0PskWhbGAFXwIf49DPDx4JAEq9KdUfjgdn14ii6SjFGGsCJhEBoFDVR
	VKtM+B/xHaOCyvqSZCHxvSU0DlsL40QjmYVdyhNNoifMWTSvyDNJFQ1878vQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797206854; x=1797293254; bh=/4PsR37ZsJToYQuqEI8H9cYSdF3gnzTE+sc
	A0s9aodg=; b=oXocSV3WcOJQrSaeucSnhDKjSVnwB+eXXGjIEjT51+l3gxYgx4B
	7Yn18w4w3fRNGSf3DdxUjR8jkM2XWO1+44ypC2zJNMWdhI9vhrtyduzH6Kuw3wOs
	hCCd3MpcVwA+P8rTuVPaLZAFzwSfAacVNOltQ4zOBak2TtBcQviK4WIQ6Uqxb5Lc
	D4mWwzhYoV3TJp/ulMgM25LckOKjRAadoLwg0cyp0HgEMr8cZWRJskyCIlZEqLZc
	+Y8SHoaUHjs6oNmdpBxCYeIN60OvpnOR34aTbmYui0l7iYxo8bpeyQn5oeoNN0pw
	y8q+KAGf3ptbaWC77a9gjSquX3b4yr03TeQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797206854; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Q7bHZA+DLknenaz/xFGAm+bRyS8EdepNOZD1R24Y271kPXg
	sDwEYuIODh9Mp/H/PGeyy9HifnlR7AhRL9EDoQxyXAm0/nSXNARc8AQH4PNfPFxw
	szDicM4lc5rZYUlqZx7e6t/Gsi4zLoYGft0T8X9EVjV0l8AIhcqVAnztq7e2Fxh0
	xxYQ+vIppFxRz1+zC/XQfh1rx9Mv76gMen04QCTf0GcuyWly+qsDNAiGYT3nw9VQ
	Vmh89VpGiPpHb7AByzMeN2IRzoN3UJO7Pmz0HgDyF4GOueU+/u3Kl7pzEnx5CSKT
	ShMeOEBtdqQ/nOKlda/jvmsQ+CUQXhN25vS6Jow==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KPx8QIb74J3PM7gwhkf6IryC1MnqF2Qmd6sXXfC4+SE=:lB8bF+LX6nadYhJwr9q9d63NFKEGMmbFklgCWsiQy4I=;
X-ME-Sender: <xms:RjMfa326DQL5CYnX0LvlFaME50yf6Kbn8O3FYBNUH1H5F5uWdbUNSw>
    <xme:RjMfa9F1z-nJ-j9IP-X6UE5gmvy-2KBROI6e4NYejS9tWBAZ3qm-Qw__4r4K54iri
    R-_3yGRUj0zpTqwVsAKieKaoraRw3s1BUfES42K--5NWgE0R4OZMuE>
X-ME-Received: <xmr:RjMfa879xDlbie3EboxfpbePt1idSulDTEpxbUD9DXamSdm5SyhItji2f1gh8U4pxYIgwEkbeFgnPfO9FiMhXl2QZfXOzujI4g>
X-ME-Proxy-Cause: dmFkZTEAm1t/w5EGx8xejDpvNOGwqzoV8Dk/tjcYPgrHuGjrUyPeyfmYUhW/Uc11zMlKLw
    7YA/+L4YYfDGR8DwV442yOB3tFwm3wHOWb8snLlm57+1WsGfMPJ3jFKE6WjMtjVOYDPDec
    x1sgsRiifl9s1ke/5n+3+Qshppd0E917rjfn2ic/FcSSLXluuAhxEJ3NPwAQNx9MdUYGuF
    nV3E1eaafEe//OFgBx222JdKXGyLOf/Q93X4ffSBTpbOmP6jHortK49qCPZro6cd9GHFCS
    sR+w0RVJ/8/bxIGU6BLRAnwBlozJsvQfYiOE/wVsCO7gefgujMPU8AeMN1Y6WVe6nYNzXP
    yh7bNAey7ZU5k/CK++WPuSq83uf4Khh17eIeuFzLemm/gSD36s7Snikn9YiJHZAmoy2Ckw
    gykqltOGrRPQSAPc5BA/x9lkSzo3SKIxvodpJGWBAJtX8dQowKr64uf0RmSeIusGE6bhR9
    e4LDMBvZz4bbzd6SDWLVvpc4LeW+63HRXU34ytN4sgaS4QPWsUTRhW0iKf0LYXvwN9BxIJ
    J1Pz9DxJ36e2R0EfS12W9evBFmA9wFwppDmYTRm4g1CtNxn3om8FXUMriFezcl51+puuQR
    kVZ9FwfL/1JDoHWG+zir2kaAEkh87UObAKmPN2e4/jfN8FzcP9G1zKYqA2sA
X-ME-Proxy: <xmx:RjMfa7sy7wvdWRcRAz9KuuS4xE2Oo0JX2vs3nrum7cqHeiVnVd-XBA>
    <xmx:RjMfa17REZipABlLlTcp21QDgz5I-0SnQZcrgdZAO7B6xHlWOxru_Q>
    <xmx:RjMfa-Xm7paHuQtnf4VCp9zxPcuW8GIVMwhciS_5g_3_JXGtSpDRDg>
    <xmx:RjMfa_8gMeAU9A6KqUsRAqYrcJ7-m3q11b53LI5kfNnLHJaDMoHXTQ>
    <xmx:RjMfa4Yx1CJnWT_v64x22Ayk6XFmYz3zMC848GTVTK-7Hbml4nqEuQOc>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 19:07:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,  Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Subject: Re: [PATCH v2 0/6] object-file: move logic related to the loose
 backend
In-Reply-To: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
	(Patrick Steinhardt's message of "Mon, 07 Dec 2026 08:25:47 +0100")
References: <20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im>
	<20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
Date: Mon, 14 Dec 2026 09:07:32 +0900
Message-ID: <xmqqmrq8iv23.fsf@gitster.g>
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

Patrick Steinhardt <ps@pks.im> writes:

> this small patch series moves logic that relates to the loose backend
> from "object-file.c" into "odb/source-loose.c". On the one hand this
> makes the backend more self-contained. On the other hand, this also lets
> us quickly identify exactly those code units that still access internal
> implementation details of the "loose" backend by grepping for those
> files that include "odb/source-loose.h".
>
> The second reason is in fact the main driver. I've got two more patch
> series pending that do the same for the "packed" and "files" backends.
> With those changes in it becomes trivial to do a quick "reality" check
> of which subsystems are fully backend agnostic and which ones still need
> more work.
>
> The series is built on top of ebdc087dc99 (The 13th batch, 2026-11-01),
> but it conflicts with bc/restrict-hex-to-lowercase.

It applied cleanly on a more recent 'master' but had conflicts when
built on the Nov 1st codebase.  I queued it as ps/odb-loose-cleanups
based on 566b6997dd (Git 2.98-rc0, 2026-11-30).

When merged to 'seen', this does conflict with the HEX_KIND_OID thing
but that is relatively minor.  A much larger conflict was from movement
of a lot of code from object-file.c to odb/source-loose.c as
object-file.c had quite a lot of "ulong -> size_t" changes in the
meantime.

I think I resolved them correctly.  A tip for those who try to recreate
the merge at home is

 * A merge like "one side moved with subtle tweaks (like adding 'static'
   to now-file-local symbols), while the other side fixed the code a
   lot" will typically appear as

    <<<<<< HEAD
    The result of "ulong -> size_t" fixes
    ||||||
    Common ancestor (before the "ulong -> size_t" fixes)
    ======
    >>>>>>

   because the side branch being merged removes the code from the
   original file.  In this case, object-file.c is that file.

 * Store the first part in a temporary file B, the second "common" part
   in a temporary file A.

 * "git diff --no-index A B" >Q1.patch

 * Edit Q1.patch and give A and B the real target filename.  In this
   case, it should read like

        diff --git a/odb/source-loose.c b/odb/source-loose.c
        index e2203b7..1da7b90 100644
        --- a/odb/source-loose.c
        +++ b/odb/source-loose.c
        @@ -2,7 +2,7 @@
        ...

 * Eyeball the preimage and postimage of Q1.patch, to see if the
   preimage matches what is in the real target file.  It usually does
   not due to subtle tweaks (e.g., 'static').  Edit *both* the preimage
   side and postimage side of the patch in Q1.patch to match what the
   side branch did.

 * Repeat the above to take Q1.patch ... QN.patch as needed.

 * Now the "one side changed, other side moved it elsewhere" hunks are
   no longer needed, so remove them from the original place you saw
   conflicts in.

 * "git apply Q1.patch", etc., which carries over the "ulong -> size_t"
   fixes originally done on object-file.c to odb/source-loose.c.

 * Profit?

Anyway, thanks for putting this series together.  Let's see how it
plays with the other topics in flight.

Thanks.



> Changes in v2:
>   - Restore some comments.
>   - Drop some more unneeded headers.
>   - Link to v1: https://patch.msgid.link/20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im
>
> Thanks!
>
> Patrick


