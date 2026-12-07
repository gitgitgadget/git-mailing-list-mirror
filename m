Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796628358;
	b=2o+nhhVUFAUHpt5qDlLiBqEDdWUY+DCS2I3Vg23XawW2HKqcTkvDyd6dsgBLdAou7L8j
	 ZLNGoFLrdCGudqkktA/MZpUsgdjUDZxg+ugyw/5laTxJMMfucVBHtS17f+2BrQerXRdVk
	 ZwSrKN3KqZ8Sd30zukmM2nS978dWmfGbItT2HMYRXHOSgzqBKOTLw9/2YaCX7x9dXmXvh
	 LiFnXPRKoJgCd17yCh3lP9PpPkYCuz+0YOFaYKnLQ2AQA33OXjJjWpEwIu19vXPFVviIM
	 S+ZYSKw10IMvnUBWKpT13qtR8zpIKZI5jxtP/q+41A4zF2VJBaQTREgRZlVGd//dVQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796628358;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=KWr3C8y60Cup+La96kTzb49tryWRds2WvcTUU3utDao=;
	b=CEbBakfn7mfnVss+t0YaCvxBDy9/TjOML7LwvpX3zj8mwyeQYFxFp+Ybe4dSH/SF2SC+
	 h8reHHwwamSnkSyJsVO4197d87rOkeYcnulRj+PSMprcKfoVg4aU5fiAfW9tZNvAfdFgu
	 vQDuVI3Xhv0cdr13jfNEBl2Hec4bBaHQs5oFce63GwlkKjkFdFLytohuW0Pd+I8rI6pOT
	 E+mifhDZe9sLPEHSyh1Hcswrh7Tpe8AC7CuLfKHh1dCmB45lAS5kBJi/T80r0almK/3JH
	 YVMaxhRDv16stXndsFq2N3qaXwkL88jeDwCTqJ2qjAa2TDaYdxGZAlcrPTZsD7oky8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hD602qwW;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zieg4VkU;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A965F606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 07:25:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A965F606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=hD602qwW;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Zieg4VkU
Received: from phl-compute-12.internal (phl-compute-12.internal [10.202.2.52])
	by mailfhigh.stl.internal (Postfix) with ESMTP id CBF047A010C
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 02:25:56 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-12.internal (MEProxy); Mon, 07 Dec 2026 02:25:56 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796628356;
	 x=1796714756; bh=KWr3C8y60Cup+La96kTzb49tryWRds2WvcTUU3utDao=; b=
	hD602qwWH/UFMiTUgy7rACAi6orz6zOb1HiFeVCNAcntFYEiMLsRDPtIFfMYQ3I/
	3ckYBy8JnhW+Ep0rfuQDMj+P2RPDQX0Zc8riwRlb2Wo2v8d4sHh9lKBWeTkU5GIq
	PquffxfhH4qwxn/+mNy6iYOfLIGaL5zGf5ij+9IQ85nOpGUaCENQv/W1JmsD1+Qd
	p6vqwtCAFCcIO592WINvfG6W2MaeQ7sot0uOefJuIQ485354kC8cFUa54MnY7Y9Q
	t3a7ipvWvmzRblk52/HWsOBtDJZJAHIxs4lyBam4RYd+MASkKfwtHDW0W1KFyGGL
	PcWiaE/rCB4hLN05K1dv2Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796628356; x=
	1796714756; bh=KWr3C8y60Cup+La96kTzb49tryWRds2WvcTUU3utDao=; b=Z
	ieg4VkU6R41ZlX+lJ3Lmw68tSZjLiB5QR4ExSxtEsblW1A588Zy34+9j83L0tgB8
	b2H/R3pPpdWLrckUnWY3ytL7cQy0tWBf/xPjNbeN+MWBofEjl5slPQWCsoBoQRTG
	FmIriSytrvMe7bHG3RkoXjtk+WzL2gzsJAifj4o6p07g4ELgWF8/ILIStc9jfhyC
	S+wD8hXynUVvYBCcAn3G/xQFNrikoOxN8gFZGJh5cQGyyjaE36kwFPuHeo0yJA/Z
	WKufoAPBDn3r4b4xIHUTQZSWwOY756IYUBuxOnEz2mHfSvD3Ht7JzmJkkS32lT5/
	IGL4pKFvjw6bS6x0lrj1A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796628356; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:UHl+6b4Mm5QD2XbZeWUvnO+uojqvDo+QicNX3ThGx9rg4uu
	1uccIk0BoDko0trgzBC4er6rpHuP61595nz1XPJ5K8WhEp5U/CiR5jaCcI5V/uL2
	4L12xXZcJCn2KTI2c+3jftcWWD0VgYYyyj3hgYofIY/STQswCvo6rrgIpql5x0CG
	ldXdqq3F7qpjpbZcE7kt3Xiv8NrJAeYRSpYBGSR0sdvzekRbel+YcxpyQTwWpJAw
	18fPmcMFOW5Vh5TyNabZNn9Xxn1pBUOaGT4e+G+OnylUfyDDL8UpcrX7taHegGTe
	sFMYQYyAqoAJ9dFGEj88Qu9xFCTY9Hzkxk1zsig==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:M1nCAqnvBSKWhdN0uUZtsx+DF5UV0gy/cqNWd3rSNO4=:62zS7L5VTK5L0OY6CpLpt9oJsT8PEoGbL9hxOyDRd7Y=;
X-ME-Sender: <xms:hF8Wa8ykUPGdeJuZ0Fp-kppW59GJh3lxqziQ-TBmxxl6yOlaWh68Sw>
    <xme:hF8Wa2QSCeCpFTQ1yXLz5odBceERefHbl2TD6vgNASl3V8og-h21-3JmJsbRvnpKl
    XszYpgGusoOEPjeh_Ukd2wGZbx847E7NAIzTCV0UEBNTO7fNFOAn_U>
X-ME-Received: <xmr:hF8Wa7-i22pJn4-SgiPnJLrumv0cwbcbie_hMN0zQAS5ODW7X8y88xgbjhTeoVxQ9Ur0k2Q>
X-ME-Proxy-Cause: dmFkZTG38pALZ8Q1bsX/cDwoXqeeYcu8ZQTTIvoM4E6VzViy2sk3RrDGIJ0LIi3+rDGtwW
    Ndn0ZTNXa8wEACJltNSeSdL9rcJ369Z8vAaIs2NdvshldIeSrZhY7zZwYs7PIl3hxAOn5V
    IT+lh7Zzc7nF1tLEb+MIepO+NarBKpvxikTkC3dLh/WyLXAaz4tSlTOaFjWrcWc7BPYd7+
    huZhzQloC0n+B8cW5dtQKII+tlU0w/kjfuhF10YjlRLoraPKZ2+MFggcGql3b1gvm2An3B
    9HbPMol097HurKrWyH04MF1cgdIsp1bu4wBsaIk37fmMYspCn1+R2czzhkM6kV+Gxj4DCF
    Zr4gXooFelyBT0nSevHb5zEAQ2B1nbT2ivhzp2zRwXkUtII+vaJ4Ndc2Q59YIPln/V0AvF
    ZcP2sua0XBex+TlbWDJtbSI/pszAtsFvdtDTL/KXPX14z3hDy89iyco/sn3z0GIEwcZiqp
    9o+uAQVFek/maqUD3ggu7RAkvbelGSpQWwB/9Qgek7GN7Hcyg3Y8XwQP8dGt+1KQx5PQfj
    JfGOUje/xHOPZpigDbiFV9GGLThySm4Xy2rLpzNVOA1Z+Lulgahir1DL1uF3GJE1eOaSuj
    rxjIMcM5O27mWH04WZgDDauvb5bQS3PWzsTmcZS+a89QjGyA8YFVOyrzGqPQ
X-ME-Proxy: <xmx:hF8Wa1ouqqXPulxlIdFl1c9mjHbWcUyREWiTjq2EWNe5OSXFOn9TnA>
    <xmx:hF8WawkW2R-7ESsNhXTYQJ7F9CE1FqhTcYhat3Rxwh59YILImXKJdA>
    <xmx:hF8Wa0JjHlU9qfhCFO4DmRk4pa0Oo4jPbcl2wvIEcOVzuW2dbQgwiw>
    <xmx:hF8Wa9xBiiMPcsJ0O-IZCFMGNvBEtgYVRfQ5GxnJ2-sutTTGJrNsug>
    <xmx:hF8Wa4gMeFakJy-MmKNW2HDxC7ayFUU2wa1AH1Dp6AAY8pkhphBIeiG1>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 02:25:55 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 8d0116b9 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 7 Dec 2026 07:25:54 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 0/6] object-file: move logic related to the loose
 backend
Date: Mon, 07 Dec 2026 08:25:47 +0100
Message-Id: <20261207-pks-odb-loose-cleanups-v2-0-7783957b8d65@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/3WNQQ6CMBBFr0JmbU1bIlJX3MOwoGWQUaSkA0RDu
 LsF1i5f8v5/CzAGQoZbskDAmZh8H0GfEnBt1T9QUB0ZtNSZkioVw4uFr63ovGcUrsOqnwYWjb3
 ixeZGprmBOB4CNvTZj+/lwTzZJ7pxe9uMlnj04buXZ7V5R0RJ/S8yKyFjybo8c9pkJi2ieKY3l
 Ou6/gC5u8zHywAAAA==
X-Change-ID: 20261013-pks-odb-loose-cleanups-fb7e5b890389
In-Reply-To: <20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im>
References: <20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im>
To: git@vger.kernel.org
Cc: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

Hi,

this small patch series moves logic that relates to the loose backend
from "object-file.c" into "odb/source-loose.c". On the one hand this
makes the backend more self-contained. On the other hand, this also lets
us quickly identify exactly those code units that still access internal
implementation details of the "loose" backend by grepping for those
files that include "odb/source-loose.h".

The second reason is in fact the main driver. I've got two more patch
series pending that do the same for the "packed" and "files" backends.
With those changes in it becomes trivial to do a quick "reality" check
of which subsystems are fully backend agnostic and which ones still need
more work.

The series is built on top of ebdc087dc99 (The 13th batch, 2026-11-01),
but it conflicts with bc/restrict-hex-to-lowercase.

Changes in v2:
  - Restore some comments.
  - Drop some more unneeded headers.
  - Link to v1: https://patch.msgid.link/20261102-pks-odb-loose-cleanups-v1-0-fbbc86c29693@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (6):
      object-file: move logic to read loose objects into backend
      object-file: move logic to derive loose object paths into backend
      object-file: move iteration over loose files into backend
      odb/source-loose: deduplicate logic to mmap objects
      object-file: stop including "odb/source-loose.h"
      object-file: stop including "git-zlib.h"

 apply.c                 |   1 +
 builtin/count-objects.c |   2 +-
 builtin/fast-import.c   |   1 +
 builtin/gc.c            |   2 +-
 builtin/index-pack.c    |   1 +
 builtin/pack-objects.c  |   2 +
 builtin/prune.c         |   2 +-
 diff.c                  |   1 +
 http-walker.c           |   2 +-
 http.c                  |   1 +
 loose.c                 |   2 +-
 object-file.c           | 419 +-------------------------------------------
 object-file.h           | 100 +----------
 odb/source-loose.c      | 449 ++++++++++++++++++++++++++++++++++++++++++++++--
 odb/source-loose.h      |  41 +++++
 pack-check.c            |   1 +
 packfile.c              |   1 +
 prune-packed.c          |   2 +-
 setup.c                 |   1 +
 19 files changed, 496 insertions(+), 535 deletions(-)

Range-diff versus v1:

1:  6e56b34f68f ! 1:  24f4d64f412 object-file: move logic to read loose objects into backend
    @@ odb/source-loose.c: static int quick_has_loose(struct odb_source_loose *loose,
     +	ULHR_TOO_LONG,
     +};
     +
    ++/**
    ++ * unpack_loose_header() initializes the data stream needed to unpack
    ++ * a loose object header.
    ++ *
    ++ * Returns:
    ++ *
    ++ * - ULHR_OK on success
    ++ * - ULHR_BAD on error
    ++ * - ULHR_TOO_LONG if the header was too long
    ++ *
    ++ * It will only parse up to MAX_HEADER_LEN bytes.
    ++ */
     +static enum unpack_loose_header_result unpack_loose_header(git_zstream *stream,
     +							   unsigned char *map,
     +							   unsigned long mapsize,
    @@ odb/source-loose.c: static void odb_source_loose_free(struct odb_source *source)
     +	return 0;
     +}
     +
    ++/*
    ++ * Open the loose object at path, check its hash, and return the contents,
    ++ * use the "oi" argument to assert things about the object, or e.g. populate its
    ++ * type, and size. If the object is a blob, then "contents" may return NULL,
    ++ * to allow streaming of large blobs.
    ++ *
    ++ * Returns 0 on success, negative on error (details may be written to stderr).
    ++ */
     +static int read_loose_object(struct repository *repo,
     +			     const char *path,
     +			     const struct object_id *expected_oid,
2:  6f788c28113 = 2:  5ebf1056c24 object-file: move logic to derive loose object paths into backend
3:  a4fdc836433 ! 3:  4f926387406 object-file: move iteration over loose files into backend
    @@ Commit message
     
      ## builtin/count-objects.c ##
     @@
    + #include "parse-options.h"
      #include "quote.h"
      #include "packfile.h"
    - #include "object-file.h"
    +-#include "object-file.h"
     +#include "odb/source-loose.h"
      
      static unsigned long garbage;
    @@ builtin/count-objects.c
     
      ## builtin/gc.c ##
     @@
    + #include "commit.h"
    + #include "commit-graph.h"
      #include "packfile.h"
    - #include "object-file.h"
    +-#include "object-file.h"
      #include "odb.h"
     +#include "odb/source-loose.h"
      #include "path.h"
    @@ builtin/gc.c
     
      ## builtin/prune.c ##
     @@
    - #include "object-file.h"
    + #include "progress.h"
    + #include "prune-packed.h"
    + #include "replace-object.h"
    +-#include "object-file.h"
      #include "object-name.h"
      #include "odb.h"
     +#include "odb/source-loose.h"
    @@ prune-packed.c
     @@
      #include "git-compat-util.h"
      #include "gettext.h"
    - #include "object-file.h"
    +-#include "object-file.h"
     +#include "odb/source-loose.h"
      #include "packfile.h"
      #include "progress.h"
4:  8707e0b76c3 = 4:  b01c72c91e7 odb/source-loose: deduplicate logic to mmap objects
5:  40cc27bafcd ! 5:  1afe09e06c1 object-file: stop including "odb/source-loose.h"
    @@ builtin/pack-objects.c
     
      ## http-walker.c ##
     @@
    + #include "list.h"
    + #include "transport.h"
      #include "packfile.h"
    - #include "object-file.h"
    +-#include "object-file.h"
      #include "odb.h"
     +#include "odb/source-loose.h"
      
    @@ http.c
     
      ## loose.c ##
     @@
    - #include "object-file.h"
    + #include "git-compat-util.h"
    + #include "hash.h"
    + #include "path.h"
    +-#include "object-file.h"
      #include "odb.h"
      #include "odb/source-files.h"
     +#include "odb/source-loose.h"
6:  20e70ccfa6e = 6:  429b95dabc2 object-file: stop including "git-zlib.h"

---
base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
change-id: 20261013-pks-odb-loose-cleanups-fb7e5b890389

