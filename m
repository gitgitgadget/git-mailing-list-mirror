Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582856;
	b=UcQvX6//a4TOQMN+WeD58Gfky8qSgLKlQFgpjIgCNVNEFuHQiL/KVU08KxyUh1SXf+gd
	 mq/E1IC1u3tkOzFCdHgZfIPfJt7ZvbbmzfW47SeJR0YWvI1fypbSPWxhK/YUSTgznR0NE
	 A4Ez65wfgr8ZdixmkARpHJ1GRCvKU2okDLchFuOJdsGinfa3ekSm5227u3Q3hahMzkkiP
	 GcqL2DaADm/cy5NFDYCtJwP0tPFSRboXFxGEHaVZMfB7QktPC6ixw5xg5/fV8FEVM+gXf
	 N4LzHrucofHhMhnWjgUYWS29caG7N6EwzpgeWXo2m0S4YeDynrH1eCA20W4BbxmLKUQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582856;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=KIOERpUOgTOmngJt0NCdafzk3JigHSNssZ3D+6n1yKc=;
	b=lq49Ra4gLhzuhtI9kiqsLUX3iLedhk9uamNxFl8C6jRJ55B4V3RFRd5shKh6EgwPVikX
	 fodxI92o9npSVdjbKE0o47IL+599l2k2bEUULptolfttWdyb0YL8vOWQn6jL9eYrepKmv
	 EckVu7jT+VcU5Jle2GD1OVXXfhqQjUe7YpZf5ydRYY79skaSN3AVKXOvr8t4xoLBj4J9F
	 ZgGOF/o5osHB6fMNFn0mh+O8ty0vlKKx6F/3wvxtTE8eHWNQR+FUQd2mJd+hUi/9T1Zn2
	 /VlY4x5jcr7bL4twboCr3o7LPMMJ+NigFY9m2nKKtQKd7xyoY/UD1wBXAu/M8r5nZ/Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bbb+SBmm;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=loCv1MYC;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A48BA606A32F
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:34:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A48BA606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=bbb+SBmm;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=loCv1MYC
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id DC44AEC0278
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:34:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 18 Dec 2026 03:34:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582854;
	 x=1797669254; bh=KIOERpUOgTOmngJt0NCdafzk3JigHSNssZ3D+6n1yKc=; b=
	bbb+SBmmFGlAqekYEGwPjSR3s8K+VUZN7HfV7yYpNg3EKJhwzNun9TclOh5D03Rh
	8YvghTSyCofdsqK9/YfIZRkvHM4/4JwZUJmYLLETLdm5iJ9J6C1iYMnnWpXIRg29
	AFuFxSpQXjVj08aOexvKysFIwXQEv31SFqC2lj0F1ShkL4XWJDtgQ3Qjl0i8p2N8
	149zy5g5Hq8D3+W4j6ms3tNa3bhIn8vEKnTNYXzlEqez1E6L5nCEG3k4IlewFaxs
	0fYjZhGp1c1OgsC7fiHcDviXkH5y0XzmqnLG8AiU+znQjTZ8hz2WSyYqsRGuuFMr
	wMlKKItNsAqaNuBI5EcNYA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582854; x=
	1797669254; bh=KIOERpUOgTOmngJt0NCdafzk3JigHSNssZ3D+6n1yKc=; b=l
	oCv1MYC/z67fyyE3mE6JsPsiCzumzy7Q5a7JTjLUUlu9vYGC6zBwbT/KE0W0wRMp
	hqHVL+VNR0qDxiPdJW/Xxrv/wi25BFRAVjAWk2pOj5mkc7oRdm201XZvcoU4oTMU
	FST8rR2dUR5TzNWci4l0mtXsLkSki+vUiBJ1Z8argy1Xc/hXBnnWJOhhFFjMXqZb
	biOILN+2PBY7sKkUGW8nO3Tv4mqKbxM+8KW1IW0VxhlkGcIk+GjExQk/yZWT/+H7
	pl954ik2aeRYljAvXcitb1BvI3KDhrumUI9DdLc1YzGHOrjFvv49czgpXKqlyOwr
	h0ndcdHxN7ProFfrnKmDg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582854; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:BsjRWJcr4bmzxg4hUStc6pYPAd3KgW7OM7GLNajDeD4ds9o
	jR84JoaURotzb0spJoMAFAdFOgZGYPl+Nhu0WEMsqPm4ZGqX+TiVBkR9nCsnlUGy
	0QZbrItNPfRvu739LzO9E35gMHadjqaT/d35IMevMuy+0JRMNntTUgEFAOWD9evr
	Q3eMZQvr28+2aASg5m50P7sW1y4uAb64Mwkob7XYzpJAx2h+szl+IkJmgMdx5xP2
	9vnPG9dUmhw8nXTLiPwHNlGVyXQYStMEWXlv7DfA7hNuRHyAqLs3QnHxJmFkhnbm
	yBzIBbfrsYIsIgO4h78qOz9AC8GV4PZandFLCMQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:7tp8IUbOOF86IFhrJ/Lxz9X0UNMSyY1ImmY5ZrPhRnc=:E9Qw2QBv8EZ1wfYPmXpxegwZN0uQ5XzTxbRAxcN425E=;
X-ME-Sender: <xms:BvAka9uEo6mGkF7ZSdm-y1EUnQvXeLfK7yh3y6yueuc809gqbVmt_A>
    <xme:BvAka9cTD-sRH1q8jD9l0nnN8ErVpW9wm4_sIaDDGgtaNCh2-tuzh5SGqNcHxgw6t
    WDN0EBb4a1XjTUf5lw-lwGII3vZzRfDrgTiQRCzr-Z09EaYgcnObTcX>
X-ME-Received: <xmr:BvAka1yqXMva6LP_lusMvIDWdeaz6q_8fbdX4z_pK4VLjHsCFXOlish92i9uABAbbRrthQ>
X-ME-Proxy-Cause: dmFkZTGj8ZHeGfMzftEdTNxDkRPXo9a7mXfbwFQjChLoq0bbCXR+qTmRdqoGg4ji01icF5
    aP10wzKjslw4uuWSn++2KDdr2MBxtaU3la+5km4ad+Fz2G9qN5HB3lCqGh+5i1xDJdMWsE
    DwAoqdzZH7Rke5EtcWxHPtDENpf9TT7PmnezD4PEd95BdjuFLg5AiTQsl4V6hzoN1rV4HH
    dRidNpp86+uOV0ZnV+MnqL+PMlp9EXWiYD2cvsCxisMGngYBwGliI81rmenEmVgZuYciTo
    XbSGbiYWerwXocUwIb3ITmG/9nrPIRqua0Ckojk/pDhuLBmFTnggxdRyU0NYgINdq+9+D+
    6b//Vc+JDP0hq1xY40lVy5GruVTgZAG2NB3cbyDhGbO9a8uaeeSNQBD5A5A2FHUoRI01QE
    3Ez2CqU+gySt2vf78/RO/zP3dzC7juu/tu8DG6ZglcCmb6l9NXL0p2Ti6oTHhQyzQZLKRA
    wOhdSX5PyscqMYfHjEtloGlZ+VKsYPDj4NdTNSXqmzZrA4knDLpO3b0hAaA5+1rekzvNg5
    lOyqYXqi623sxgAu9KmBlGZj9Oitw3FYcDuXGPqR7PniGNhb53T2muba5Q4bI38lHk3wlF
    wRfFCzNcKIgu/2hugnWXUgiYncDR8AqThcHHZ6HfkhoUrcYAoNj4V/ZwmFSw
X-ME-Proxy: <xmx:BvAkazE_c4W63h2HG_PHRu9TetovU4JjElricALJpv3Ejj-Mmbsu-A>
    <xmx:BvAka5wjRckw2pKERnZlS3Jg8XSn_E8-BcgWg7S2VLqTEqUIiU4vzw>
    <xmx:BvAka0uf1Dp9X56hcvnnNeHiiSfYNnY2d8-qmxjyzh6LGnvmYZLYPA>
    <xmx:BvAka21ItH6NvJ2fW6HGT3QGoV_3fcd1hlZp5fhKaeuj3H1aRx6rUw>
    <xmx:BvAka2ACH3hPlwfom6VKBAuw9m6Voo5xRdcwOJK_GE5f2OUStJCIBoAx>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:34:13 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id f93be829 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:34:12 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v3 0/7] packfile: some lifecycle improvements
Date: Fri, 18 Dec 2026 09:34:02 +0100
Message-Id: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42OQQ6CMBBFr2K6toYpoODKexgXbRlgBIG0tdEQ7
 m6LiS51M8lP/n9vZmbREFp23MzMoCdL4xBCut0w3cqhQU5VyEwkYg8gEj51lk9SdzX1yJt+VLL
 n1klH1pG2vBSyVFgeJEDNAmQyWNNjFZwv72zv6oraRWpstGE5muf6gYfY+1vmgSccgk8VqYIsr
 09hsKMbiyYvvqxwfrJEYClVKMykzHNRfVjLsrwAomfvficBAAA=
X-Change-ID: 20261120-pks-packfile-global-statistics-92a9be97a11f
In-Reply-To: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
References: <20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

Hi,

this small patch series polishes our lifecycle handling of packfiles a
bit. The original motivation of this patch series is really only the
last patch, which fixes how we handle process-wide limitations. But I
took the chance to also polish this subsystem a bit, as a lot of its
parts feel rather dated nowadays.

There's a minor semantic merge conflict with "seen" that can be sovled
like this:

diff --git a/odb/source-packed.c b/odb/source-packed.c
index 77f8227ae52..e24f6cc7ef9 100644
--- a/odb/source-packed.c
+++ b/odb/source-packed.c
@@ -898,7 +898,7 @@ static int odb_source_packed_map_oid(struct odb_source *source,
 						       &hash_algos[src->algo] :
 						       repo->hash_algo;
 
-		if (open_pack_index(p) || !p->num_objects)
+		if (packfile_open_index(p) || !p->num_objects)
 			continue;
 		/* Only v3 indices store object IDs in both algorithms. */
 		if (p->index_version < 3)

Changes in v3:
  - Address some commit message nits.
  - Link to v2: https://patch.msgid.link/20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im

Changes in v2:
  - The usual commit message tweaks
  - Drop a useless forward declaration.
  - Add another patch that fixes accounting of open file descriptors
    when fstat(3p) fails.
  - Make `packfile_free()` NULL-safe.
  - Rename `unuse_one_window()` and `close_one_pack()` to
    `unuse_lru_window()` and `close_lru_pack()`.
  - Link to v1: https://patch.msgid.link/20261120-pks-packfile-global-statistics-v1-0-19beb83b145f@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (7):
      builtin/fast-import: stop reporting packfile statistics
      packfile: rename lifecycle functions
      packfile: inline `open_packed_git_1()`
      packfile: fix open file descriptor counter when fstat(3p) fails
      packfile: introduce function to free a packfile
      packfile: maintain process-wide limits globally
      packfile: skip closing packs marked as do-not-close

 Documentation/git-fast-import.adoc |   5 +-
 builtin/count-objects.c            |   2 +-
 builtin/fast-import.c              |  10 +-
 builtin/index-pack.c               |  16 +--
 builtin/pack-objects.c             |   2 +-
 builtin/pack-redundant.c           |   2 +-
 commit-graph.c                     |  12 +-
 connected.c                        |   9 +-
 http-push.c                        |   2 +-
 http-walker.c                      |   8 +-
 http.c                             |   4 +-
 midx-write.c                       |  22 ++--
 midx.c                             |   6 +-
 odb/source-packed.c                |  14 +--
 pack-check.c                       |   2 +-
 pack-mtimes.c                      |   2 +-
 pack-revindex.c                    |   4 +-
 packfile.c                         | 240 ++++++++++++++++++-------------------
 packfile.h                         |  28 ++---
 repack-geometry.c                  |   2 +-
 repack-midx.c                      |   2 +-
 t/helper/test-bitmap.c             |   2 +-
 22 files changed, 186 insertions(+), 210 deletions(-)

Range-diff versus v2:

1:  e7832dda77f = 1:  8508d1bad5a builtin/fast-import: stop reporting packfile statistics
2:  43ecb48e716 = 2:  612b8767f33 packfile: rename lifecycle functions
3:  5dcddc10f1b = 3:  d9909bffcd5 packfile: inline `open_packed_git_1()`
4:  b69cb8d6fc3 ! 4:  7103792f0bf packfile: fix open file descriptor counter when fstat(3p) fails
    @@ Metadata
      ## Commit message ##
         packfile: fix open file descriptor counter when fstat(3p) fails
     
    -    We keep a counter file descriptors held open for packfiles so that we
    +    We keep a counter of file descriptors held open for packfiles so that we
         can close packfiles when we are at the verge of exceeding the maximum
         number of open file descriptors.
     
5:  030a5fdc0b1 = 5:  be22bd2781a packfile: introduce function to free a packfile
6:  613f15ad8c7 = 6:  9fdc22ce5ec packfile: maintain process-wide limits globally
7:  c78a66f9757 ! 7:  1d44c02dfd5 packfile: skip closing packs marked as do-not-close
    @@ Commit message
         completely ignore the `do_not_close` bit. That bit is only set by
         git-fast-import(1), and as that command allocates its packs manually it
         wouldn't add those packs to the list of all packfiles, and consequently
    -    we won't ever try to close such a packfile via `close_one_pack()`. But
    +    we won't ever try to close such a packfile via `close_lru_pack()`. But
         that feels like coincidence rather than proper design, and the result is
         rather fragile.
     

---
base-commit: f7de81456940dd6f3274e461149bba12965de609
change-id: 20261120-pks-packfile-global-statistics-92a9be97a11f

