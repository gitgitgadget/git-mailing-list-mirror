Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796166328;
	b=rIeXbxhwzFXJOlA0yedL+s0AyXjKY4tW3hnhbv5UXN20/aKlhK9IPnT/bYOwSWlsR9da
	 jlht9LGX2+Cu34QFKEZMCK5jI5byhGttFemxMHTOVQhzP663jlndmybbOf+rk4DnrUl61
	 MCzIOcDLSxheTRO+7pWM9dpF9Bx+ClXOyGIhCDaKKWrG91ZCIlncEr4YVqsoBisiUUt5N
	 j23EhK4nac4nA9XsHVriTm9V/cf+wo2+g14D6GAz+VU2ubGWe0uG7HXI6p8zHSmSUJS43
	 PxiESU0/A0FcJPUCKIe3ypgRQY+j1K9ENI8Gy3qzZkK76z61qpPi/LS4ZxEtSlI6NrA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796166328;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Date:From:To:Cc:Subject:Message-ID:References:MIME-Version:
	 Content-Type:Content-Disposition:Content-Transfer-Encoding:
	 In-Reply-To;
	bh=Pn1hI8Ntm23EaGeLM18SRb7I/9dcJbX8Vos6IqWK4rE=;
	b=BU3A0BGaQ0hX1BSv6mA0rRKRDe5DnEE05Xa9rumxQcOPb0qQxixSHUueCFyKjSE4P7yW
	 wHT+wEF/H96QqHj4E9Y8sfHUogY9Ls9lKP/yNQDZEwcx3VbKw8ClnjSBSDGd/OVubjsFH
	 PySDZCIusvjgYoQKz6jQ1ZJukGzdJRi/nH6mXHZliMVwdj5ZDFHSD2keE1TU+16Qhidrx
	 WRojEV1cU2klHO9q8X10Vp8kuNEZ1HQbNEaZIzDogoMNE0RulWIeBTSpZYzgTPi9lCZGM
	 rS/8yZzKy7uizppJMQY9i2lKGmlHmJgARAdK4RMDExl3uTQjJQ85QCAO4C4ELjj//cQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=k37WYSuR;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=jMzENyeK;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 05F17606A31A
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 23:05:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 05F17606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=k37WYSuR;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=jMzENyeK
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0BD6714003D8
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 18:05:27 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 01 Dec 2026 18:05:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm2; t=1796166327;
	 x=1796252727; bh=Pn1hI8Ntm23EaGeLM18SRb7I/9dcJbX8Vos6IqWK4rE=; b=
	k37WYSuR+PgpAHDFZmyBX9IJjM/nMlTUImlQLObABljSkWBSiXEapTSoW+WBVDAK
	QkWxUDmwn+8AmRq1o8bSDoGP2mLjpvunH7MUNec/i54/Lwwd52eg+YpUh2vUojA2
	+2w9U6V3YyzvhDgYq6HR4/6Pw+JUls2IcQdmEdjB27LL5i4nSYjraOImglcl2jOr
	+jOtNjbohhaJjkrT4Zr8beMDesADeDR8RXqHBtneMI/0ZuWF1rM2AsB5w0aRhN6m
	BeLx7GKJrXKJka31vWOQzGIc1YJtB+NzcpnK1FwowWBqcJE57UJBCH4yfMS+g/EL
	r9L4ruIGBoUOvw1HlaPohA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796166327; x=
	1796252727; bh=Pn1hI8Ntm23EaGeLM18SRb7I/9dcJbX8Vos6IqWK4rE=; b=j
	MzENyeKfk4Rv15pA/rqRGFmCvrZgzSE0IX9hqCy0xrU2YFxhY1wPHftdzUoyNGrE
	IXHN1p2lrdTlG3kNYHFLo5Sg/FT4EPySN4gGu7wQ3aGd4Lm/qXM1thijH+ha8Jp3
	ui3x/4hf2hKAdWHCsOx1WQw4W8XU+4mplMMTWKjwIhTJf7VA3zXT4tskdyo14+XR
	DZCpla0XX+D1ASmp+E7vrldxT/whMbpYY9MmT844t/ypDql6bNLP+/7JS/ukqNDU
	YgEk4N824eAogShWmSo1OJBXR3eb13ZHKtiprStchx+Gcijg2K0r6sX1at+w0m1C
	y53T5rEk+vnc9NdBmx1aw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796166327; d=pobox.com;
	mf=PHRtekBwb2JveC5jb20+; rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:OcBxlNqmmDcn28MMEfW+rVrf1IdfH1/mueO711lHFx5Yri5
	i4RlaiCcg+PVhBpB98CTKPH8VuwB4zvPF+oWTh6ZcmQrjUWmza/Vg5UPT4BjZYmk
	HztqwM+C08U+lxOW9UqSzSjK4UIAw0trjKDhQ/AJszzujww5bf5Cr+8Z5rY67MNx
	vX+DLaXFWw2TXd72IJb3FSNH8NowXU4pOqVIGAR4V09W0JHUATtxdRORuU6wu+H4
	vjh02PMvq0JGm0bF8zZZd5aG+QBk4ES4ENbgipAoPLVX+NaD6uVgd/Z8PDY5+md9
	91DqVaPK5UbW7EVW9Iv/rPr7ZQBrurMGi55lQ0w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-disposition,content-transfer-encoding,
	content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:fnjl+e6NX4IUFbLu2ULKAmtv7AQLTAcBVgzthocB/WM=:WeKbl1B7qjvwESZhGXLMu/XYhPGushUvXyxUAL6q90o=;
X-ME-Sender: <xms:tlIPa6o_dlCEic8D-tDw6sYUZv87hW6dtRCB4irQdx0E4ssc-J3dGg>
    <xme:tlIPawHPFU62kwWAsAtm5Ia90gBJDGMjGv2FjSNWwqy1j72WTLnZAMD3c2OnCaocM
    ioFRoNzxvC3-ic7McEG6S2H3PEkVl0Y5VmnjZ6BlXymxkt3acWc>
X-ME-Received: <xmr:tlIPa8kRrr56k4WflI9xc-UoXbEqGKlMH5VKuPuIAvEZlrxVX5eCYmJTcTMedgAnvDyZhsLBz52q6OLK1IO4pJWnf6CaBAxG6zFQDXMuPFnQ-UBUDH2c63c>
X-ME-Proxy-Cause: dmFkZTFU1FoHjxjEIRt2H0aFGzLJa8i+vHnbut6Tk3GYaY9S7gxb/fN+oHGu6z5o1JCNdh
    /XL+7QD4O1PhsH5z8pYYW+TDgrKaVgeFc/5oM3553eHpbQlM+F2ZFNAVXjuutbYDYwewdX
    zwOOYysvnK8zeELp/HXCKfp7PJOl8bvpYd753R9NaC00SKiot78ZI7Y3WvWaNBq6TWPzTW
    i6JaIHFOIRz23irE4kG2eAIHWDbmQeDmS8sTU9f3/ym7tiIWof0+rhsFsTmRXO7Zf79DVZ
    mxJZIo6TEP3DG3JPhyFmqt+4MdLJfs0UTRjXum+ysteTJj8HnSkV5Lw86B6krGnkQE/GdI
    ngBPpakA7YDTWaz9g1H26JTb3+rcAflY5GAU4d1hrR36ArR9NnZBsZslSD0z0TOZSkJqVs
    8B+c+6kmyeQahXAjIQ7NT8xsqTCNtUebnYhQ01/ZfU5RJwpfWkTv6FnKnmisWpDdZRwYn2
    xVeoynwTRa1ebWU/l7nnGOqR/UT9ecTwSMeuxd8mKM5Vf+uEXu7BioN4t3Zj3ymCivnZIx
    U0OngKWMHDwoO7y3pfbZJ1k94h/ojel3lL6C/LenvV6Gi+GDMSRwiwjmM3apfZNCY7KIyv
    OWYDEdLwNWNum6UWHv/8H5lzkOpJUV3cE7dklA+bQrybwIwizooTl1S+nlJg
X-ME-Proxy: <xmx:tlIPazmsLjCwaNS2Kc5-teGBKpHJWN6HShliIcpNGSD3AIf3eWAXgQ>
    <xmx:tlIPa9sFiA_A9fThJ7S_91dQjG3VhA0WYPjiIRezH9ou8iJzpugEOQ>
    <xmx:tlIPa2nBoiylj9KSceLwKpjv571qINhzvkX_DiGXWuNOGgDBNcEmqg>
    <xmx:tlIPa4u5rwP6_GNjfuGodaXi-AmKAW1VFtgbRk1_Q74r33CZW2w0xw>
    <xmx:t1IPa8w3FKojqgcOZOPWSgs37BkVCu3a9gPNpwo_Dto7RiYz48oFZHKf>
Feedback-ID: ia13843cf:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 1 Dec 2026 18:05:26 -0500 (EST)
Date: Tue, 1 Dec 2026 18:05:24 -0500
From: Todd Zullinger <tmz@pobox.com>
To: rsbecker@nexbridge.com
Cc: git@vger.kernel.org,
	SZEDER =?iso-8859-1?Q?G=E1bor?= <szeder.dev@gmail.com>
Subject: Re: 2.98.0-rc0 Does not Build on NonStop x86
Message-ID: <20261201230524.W1hmljSP@teonanacatl.net>
References: <059301dd81a0$a9109690$fb31c3b0$@nexbridge.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=iso-8859-1
Content-Disposition: inline
Content-Transfer-Encoding: 8bit
In-Reply-To: <059301dd81a0$a9109690$fb31c3b0$@nexbridge.com>

rsbecker@nexbridge.com wrote:
> The built for 2.98.0-rc0 fails immediately on NonStop. This appears to be a
> portability issue.
> 
> /usr/coreutils/bin/bash t/unit-tests/generate-clar-decls.sh
> "t/unit-tests/clar-decls.h" t/unit-tests/u-ctype.c t/unit-tests/u-dir.c
> t/unit-tests/u-example-decorate.c t/unit-tests/u-hash.c
> t/unit-tests/u-hashmap.c t/unit-tests/u-list-objects-filter-options.c
> t/unit-tests/u-mem-pool.c t/unit-tests/u-odb-inmemory.c
> t/unit-tests/u-oid-array.c t/unit-tests/u-oidmap.c t/unit-tests/u-oidtree.c
> t/unit-tests/u-prio-queue.c t/unit-tests/u-reftable-basics.c
> t/unit-tests/u-reftable-block.c t/unit-tests/u-reftable-merged.c
> t/unit-tests/u-reftable-pq.c t/unit-tests/u-reftable-readwrite.c
> t/unit-tests/u-reftable-stack.c t/unit-tests/u-reftable-table.c
> t/unit-tests/u-reftable-tree.c t/unit-tests/u-strbuf.c
> t/unit-tests/u-strcmp-offset.c t/unit-tests/u-string-list.c
> t/unit-tests/u-strvec.c t/unit-tests/u-trailer.c
> t/unit-tests/u-urlmatch-normalization.c t/unit-tests/u-utf8-width.c
> /usr/coreutils/bin/bash t/unit-tests/generate-clar-suites.sh
> t/unit-tests/clar-decls.h t/unit-tests/clar.suite
> 
> cc -c99 -o tools/precompiled.h.gch -c     -g -O2 -D_LARGEFILE64_SOURCE=1
> -D_FILE_OFFSET_BITS=64 -Winline -I/usr/local-ssl3.5/include
> -I/usr/coreutils/include -I/usr/tandem/xml/T0625L01_AAE/include  -I.
> -DGIT_HOST_CPU="\"NSV\"" -DCURL_STATICLIB -I/usr/local/include
> -DUSE_CURL_FOR_IMAP_SEND -DNO_D_TYPE_IN_DIRENT -DNO_ST_BLOCKS_IN_STRUCT_STAT
> -DNO_NSEC -DNO_GETTEXT -DNO_SYS_SELECT_H -DNO_POLL_H -DNO_SYS_POLL_H
> -DOLD_ICONV -DSHA1_DC -DSHA1DC_NO_STANDARD_INCLUDES
> -DSHA1DC_INIT_SAFE_HASH_DEFAULT=0
> -DSHA1DC_CUSTOM_INCLUDE_SHA1_C="\"git-compat-util.h\""
> -DSHA1DC_CUSTOM_INCLUDE_UBC_CHECK_C="\"git-compat-util.h\"" -DSHA256_BLK
> -DNO_PTHREADS -DHAVE_LIBCHARSET_H -DHAVE_STRINGS_H -DHAVE_DEV_TTY
> -DHAVE_OPENSSL_CSPRNG  -DSA_RESTART=0 -DHAVE_STRING_H=1
> -DFREAD_READS_DIRECTORIES -DNO_POLL -Icompat/poll -DNO_STRCASESTR
> -DNO_STRLCPY -DNO_SETENV -DNO_MKDTEMP -DNO_UNSETENV -DNO_MMAP -DNO_PREAD
> -DNO_WRITEV -DNO_INTPTR_T -DNO_HSTRERROR -DNO_MEMMEM -Icompat/regex
> -DSHELL_PATH='"/usr/coreutils/bin/bash"' tools/precompiled.h
> c99: error: Invalid input file extension"tools/precompiled.h".
> Makefile:2947: recipe for target 'tools/precompiled.h.gch' failed

This seems like it may be the potential issue mentioned in 8d3a673147
(Makefile: precompile "git-compat-util.h", 2026-09-15):

    Use the ".gch" suffix for the precompiled header file, because
    that's the only suffix GCC looks for when searching for a
    precompiled header.  Clang apparently looks for both ".pch" and
    ".gch" suffixes.  If we ever encounter a compiler which only
    supports a different precompiled header suffix, then we might make
    the suffix configurable via a Makefile knob; but until then it
    remains hard-coded for the sake of simplicity.

I don't know anything about this, but some light checks in
the git logs for 2.98.0 pointed there and it looks like a
good place to start. :)

You might be able to confirm this by changing the suffix
from .gch to .pch (or something else if your compiler has a
different preference).

Alternately, you could define NO_PRECOMPILED_HEADER to skip
this optimization.

-- 
Todd
