Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797857406;
	b=FmG1lqVjvlTK1zIam9GE0uCEANapzFwbw1rvEknLybDVEyQtMEqenIsZ4OXbuefkwVK6
	 ve9BPkXiPIWNKThKPOxlYvT//v7tBtsD4XFWGnO4EhmVG13U3U02QcVFtqrxZTTuYLSWX
	 SvO0NgQdXh7hz37chtbbuD+/qU4irzRwM88ixghwAPBI/+UkqhpKsmdvmi692wPtllL8C
	 /MRVbd2P+Zz28rJh2DXMdio5DQRVyHAcCb61ijSWfe45Qbzb1H0OodJoW85Tamm0Bfyte
	 uwp9tMn0bll3cSOsYZqLY3wUcOcc0+bY6iWiY0nS1xh67FiUqeh7z/VLe7MkjDm2hCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797857406;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=649EVGkFH6nPcEf4jz9VgFYWCRDsN0zQ1OArWMEVHJk=;
	b=SRl6NcWCoaChiAQHK23Zam5Io8KSHtFLXe2MP09AGn6pOa3ijLEqGRNfltHkZovB5fHo
	 s+/HLWMUDwEtgUmKopmqQMiGcLxdzthk4WPjtE0QBrNAFRha0x8Fnk4rnAEsm/wOTU9v7
	 dDLFoq7BrUVfpMYpQC+gYUIRHjx/HOl2dpHDem/5aHsTxd9lkuEZqm5NdAaCw3kuscJFB
	 kdCBfe+2COyhwzblAgJLiTUcSCLGBoYusykFIXUrgarcMP+JnHtn+JlgzTVoyIKGGzabn
	 KHu4I8Mu+gaK8M/MPw8Wu5YH65ogXkXL+K5p725DiOWXV5qd9j2DZyMMt5V9R9vgXQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=rBXH8VZr;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gtE31Slr;
	arc=none smtp.remote-ip=202.12.124.144
Received: from fout-b1-smtp.messagingengine.com (fout-b1-smtp.messagingengine.com [202.12.124.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47CC4606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 12:50:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47CC4606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=rBXH8VZr;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gtE31Slr
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 8DA951D0014E
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 07:50:05 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-06.internal (MEProxy); Mon, 21 Dec 2026 07:50:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797857405;
	 x=1797943805; bh=649EVGkFH6nPcEf4jz9VgFYWCRDsN0zQ1OArWMEVHJk=; b=
	rBXH8VZrTW8DHYuoN94PGRi+aEQhlu4WMjVZQNOvw9UBzSfi3FJUG8/Foz1+u6ZK
	UtxYNZ1SZcV2Kn/ed3ferMQEilt2yRvtX65daP4r7y4eJjPhpusnGIzRS0JCQrT3
	HDRfCnNo3ZIT1G52sN/TzxdaSKvQq1HHfpOOQ/QG2bDbmUZ75hvtnFBBEaUVdNGY
	tbGGfFlNRQJLCKxURGqyq1c3QBXQDPW4C9WepH9rn86C1Qjlqy3SuYx5PF2AjFJg
	NcvtG2xMdayBzp8cU3bzzImFvWmw5cZQd6aPiy0LyLIc6EETioogrV11R63gWUWi
	mlTdtD9lFpQBNCSUGolmiA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797857405; x=
	1797943805; bh=649EVGkFH6nPcEf4jz9VgFYWCRDsN0zQ1OArWMEVHJk=; b=g
	tE31SlrF4mvDjggMF47TzZv7fzGvr5qUdl0qbPqbeL9Kxkw0gjCXYitdfejNEzRF
	DRx9Ju1rrLU19vhy4MADUON2HDCFXlIu7FvwmX0QUcTOlyKcZzxpXsBtof8wWnes
	A0DhSEGpqDNJO5FOEzN7QOl/F9QXizP7jI+/I0PiqjEcVLM20g1G8MXwFMY+sj7H
	5vHUAzIjGi2trN4C2zbG9fSHn13KY99Sxg85gOohvClHf4p3Gz8H8ZMcNCihHbWm
	A6H5lKdM0I5DtMGAd3uZ4f5NeD/57w1Y127GkWLGjSI+WZ+F4Vu8PTlKoGQ0ouc8
	Jhroog+qZJT5agY6vKA9w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797857405; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:hIGV8jcRe4iP/xHAq6tDWg+HzJiuIIXo+piMc4SK+LaSxcM
	kOt4JSuHUlB/zHKqWj+LSW+p9PtKXgh9zpiLQj2lOl1p2PMCT8ciYzu7zS/+IWgJ
	0SZBIccdvkjUJ4KUEtlcyeBFHVm9EHubU60peIF1AwjJoPkOdmRSU2GQocWCrBq3
	+n8vH2jhYEXirlUlBISJNMhmmXXFIop/eFcf71oP+PFU9NzODhRLoUBak7QlUSoq
	gf2x0fI4HeNZtKdHjkeYSko+/Q5TL0kEXb99vONHg0SFgF242C3vQfP1rWdOVlF/
	6b+ppPs4viLENBiCZ5RdQCTDOHij3YrQNVbW2Sw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:ySa14YN81qeaBdW7D2p7xgBCEuydcaHQd2y6D0sx+Ow=:sguUSFictADkTJ+rvl5VAO7ewpsNJrTNf/dEggOfuXs=;
X-ME-Sender: <xms:fSApa5zhqY_8eS2fS_PmhZLePJIla1zx7NxXTehzPoedEYTAIr7uLg>
    <xme:fSApawsvqcHocafIuca-jYfSKZlsrDP9KewH1yEJzKekp7L1_M5vwM089nDyzTlhI
    zN8CuZCd7bTRZ86uN8tLFMXK1HdrHxNsatq2CisanbZid1biksT0Q>
X-ME-Received: <xmr:fSApawvy7pFf_Tq0eEDJJn0xZHBl5K4ZkqNwzxvNur7Xv3mntVmAqQ>
X-ME-Proxy-Cause: dmFkZTFGkN8h00fwKrxWMDI1jtkDZ1ca7eFKS3bl/zPmks8FFG2H2m/DPfqF7zL8hQ9U3P
    Qx4jWZxlRG4QEvWDUsXLiNbSiYO4W+1I1vgghM44dTKqvB0mn0VQbwIS61iBbRYz12pi08
    k8h+CukJhfZZpWw/xs6uSELckYCGe64xy6k6JpnF34rAYUxjwTAtLMPMzUnBLnGpn/NBNj
    xx8l0U+JHuLQJhWEfmdS8XTJfERTAFoEgauYJbDTuu8XAjjS+XC2bR5M1e0w27kJ9xfdbr
    B4kAKb8Zmdl9WtH63yD43pegpaBMY1xm45itq+sM/SvqL8cifSCraHsj/RdktNA6GzagFo
    n6v/YMTus3sT/JVPy/vslrF2Z+xUmkHUvpPF4Pzmt6h9JZd2zd8+weL4U+k6HKHdJ+d/kP
    DCc9+0pY0/UQj+0ogrRDZ2BOSIvC/g/490g67hZkuiAvk4f1DHCvSfmMK1QxzQCv2rRrbS
    cb9JZXsHx5/QWJ10uGT4UksuNGr3pCocggp+07ZmqIlNdsw8u8V7bChNovya594q1UA5ys
    2U56aza9bTab2RmYn1Dr5D++PUOXeBmkAXo/Qt/0+AhjFrGgDi6KoFEnrmlLOtniuRUGvN
    g+jK8r6q36k5FeCzB8LlVYfBxpr7+UPig+WOWjL2onbXCf+mzdGTcAyE5uaw
X-ME-Proxy: <xmx:fSApa1N0IWVMht95C9qhfqentgtgwNFjwhZ7K9NxdLHQaJ4NQJpBKg>
    <xmx:fSApa-2Upr5WIttLmOj6ps64r2IMCiarYe4LuSkL-wl0K92i-7oXRA>
    <xmx:fSApaxPYx7HsE19owmR90rQaSIv_dgpU6slp1gwq1iA9D2unezvvLg>
    <xmx:fSApa-0bj1fCRsvYBACNyznBN6ihmtjFcEkYEkiEb9XvVLyERShW4g>
    <xmx:fSApa3UAXtd9ih0pxQBYGVuID8rIgJXWBxuqNMZk7as6iUWfV_AxSBjU>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 07:50:04 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id c8faff42 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 21 Dec 2026 12:50:00 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v3 0/9] Introduce "objects" builtin
Date: Mon, 21 Dec 2026 13:49:49 +0100
Message-Id: <20261221-pks-objects-builtin-v3-0-756c807fd16a@pks.im>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/33NzQ6CMBAE4FcxPVvDFlrEk+9hPNB2lfUHSAuNh
 vDutpgYD8bjJDPfTMyjI/Rst5qYw0CeujaGfL1ipqnbM3KyMTORCQUiK3h/9bzTFzSD53qk20A
 tL7fKVqoAaRWyuOwdnuixqIfjO/tx2SQqNRryQ+eey22A1Pv/EIBnHKREA5W2usZ9bG3ozhIfx
 BcA8jcgImCkzqEuZaWN+ADzPL8AB4uhOAYBAAA=
X-Change-ID: 20261204-pks-objects-builtin-786d96415d6e
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

Hi,

back when introducing the ref storage extension we also introduced a new
"refs" command. The intent of that command is to provide a single entry
point for everything related to references, but also to provide a home
to new functionality that is required in the context of pluggable ref
storage.

We have recently introduced an object storage extension that is the
counterpart for objects. And same as with "refs" we will over time grow
functionality required to properly manage pluggable object databases in
cases where we don't yet provide high-level commands that can work
generically across different backends:

  - Commands like git-pack-objects(1), git-unpack-objects(1),
    git-repack(1) and git-prune-packed(1) have lots of options that are
    highly specific to the "files" backend. There is not really much
    hope to port them over into a world where a generic backend can
    support them, and raising an error on every option not supported by
    a backend is not a good user experience.

  - Functionality is only accessible via other commands and either hard
    to discover (like `git maintenance run --task=geometric`) or not
    accessible at all as a standalone operation (like git-fsck(1), which
    also performs lots of other checks).

  - Some functionality simply does not exist yet, like the ability to
    migrate between two different object storage formats.

  - Overall, functionality is distributed across probably a dozen
    different commands in general.

So same as with git-refs(1), this series introduces a new git-objects(1)
command that allows us to give a new home to all of the above use cases.
It's of course not complete yet, but it's a starting point from where we
can then iterate, same as we did with git-refs(1).

Changes in v3:
  - Actually honor default config.
  - Move generic verification of flags passed to `odb_generate_pack()`
    into `odb_source_generate()` instead of having it in the "files"
    backend.
  - Set up environment of `git objects verify` the same as we do in
    git-fsck(1). Most importantly, this keeps us from fetching missing
    objects from a promisor remote.
  - Link to v2: https://patch.msgid.link/20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im

Changes in v2:
  - Honor default and gc-specific configuration. This required a
    refactoring first to extract the logic to populate optimize options.
  - The usual commit message tweaks.
  - Improve options to not claim that "--shallow-boundary" accepts
    revisions.
  - A couple of test fixes to make the new commands more robust in the
    light of alternative backends. Those test failures were found with
    our multi-version concurrency control backend.
  - Report progress by default in `git objects optimize`.
  - Link to v1: https://patch.msgid.link/20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (9):
      builtin: add new "objects" command
      odb: convert `generate_pack()` bitfields into flags
      odb: add ability to pack individual objects
      builtin/objects: introduce command to pack objects
      builtin/objects: introduce command to unpack objects
      odb: rename "incremental" optimization strategy
      odb: introduce function to initialize optimization options
      builtin/objects: introduce command to optimize objects
      builtin/objects: introduce command to verify objects

 .gitignore                     |   1 +
 Documentation/git-objects.adoc | 197 ++++++++++++++++++++
 Documentation/meson.build      |   1 +
 Makefile                       |   1 +
 builtin.h                      |   1 +
 builtin/gc.c                   |  83 ++++-----
 builtin/objects.c              | 395 +++++++++++++++++++++++++++++++++++++++++
 builtin/send-pack.c            |   4 +-
 bundle.c                       |   3 +-
 command-list.txt               |   1 +
 git.c                          |   1 +
 meson.build                    |   1 +
 odb.c                          |  32 ++++
 odb.h                          |  60 ++++---
 odb/source-files.c             |  28 +--
 send-pack.c                    |  16 +-
 send-pack.h                    |   7 +-
 t/meson.build                  |   4 +
 t/t5380-objects-pack.sh        | 254 ++++++++++++++++++++++++++
 t/t5381-objects-unpack.sh      | 239 +++++++++++++++++++++++++
 t/t5382-objects-optimize.sh    | 109 ++++++++++++
 t/t5383-objects-verify.sh      | 150 ++++++++++++++++
 transport.c                    |   3 +-
 upload-pack.c                  |  25 ++-
 24 files changed, 1501 insertions(+), 115 deletions(-)

Range-diff versus v2:

 1:  d0af0a5f1cd !  1:  a78db32dca3 builtin: add new "objects" command
    @@ builtin.h: int cmd_multi_pack_index(int argc, const char **argv, const char *pre
      ## builtin/objects.c (new) ##
     @@
     +#include "builtin.h"
    ++#include "config.h"
     +#include "parse-options.h"
     +
     +int cmd_objects(int argc,
     +		const char **argv,
     +		const char *prefix,
    -+		struct repository *repo UNUSED)
    ++		struct repository *repo)
     +{
     +	const char * const objects_usage[] = {
     +		N_("git objects"),
    @@ builtin/objects.c (new)
     +		OPT_END(),
     +	};
     +
    ++	repo_config(repo, git_default_config, NULL);
    ++
     +	argc = parse_options(argc, argv, prefix, opts, objects_usage, 0);
     +	if (argc)
     +		usage(_("too many arguments"));
 2:  ea1af71aa3a =  2:  13ab91032e7 odb: convert `generate_pack()` bitfields into flags
 3:  267d6a37662 !  3:  f7eaf6d330f odb: add ability to pack individual objects
    @@ Commit message
     
         Signed-off-by: Patrick Steinhardt <ps@pks.im>
     
    + ## odb.c ##
    +@@ odb.c: int odb_generate_pack(struct object_database *odb,
    + {
    + 	if (!odb->source->generate_pack)
    + 		return error(_("primary object source does not support generating packfiles"));
    ++
    ++	if (opts->flags & ODB_GENERATE_PACK_NO_WALK) {
    ++		if (opts->flags & (ODB_GENERATE_PACK_THIN | ODB_GENERATE_PACK_SHALLOW))
    ++			return error(_("cannot generate thin or shallow packs "
    ++				       "without an object walk"));
    ++		if (opts->haves.nr || opts->shallows.nr)
    ++			return error(_("cannot limit the packed objects "
    ++				       "without an object walk"));
    ++		if (opts->filter_spec)
    ++			return error(_("cannot filter objects "
    ++				       "without an object walk"));
    ++	}
    ++
    + 	return odb_source_generate_pack(odb->source, out, opts);
    + }
    + 
    +
      ## odb.h ##
     @@ odb.h: enum odb_generate_pack_flags {
      
    @@ odb.h: enum odb_generate_pack_flags {
      /*
     
      ## odb/source-files.c ##
    -@@ odb/source-files.c: static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
    - 	struct child_process *cp;
    - 	FILE *in;
    - 
    -+	if (opts->flags & ODB_GENERATE_PACK_NO_WALK) {
    -+		if (opts->flags & (ODB_GENERATE_PACK_THIN | ODB_GENERATE_PACK_SHALLOW))
    -+			return error(_("cannot generate thin or shallow packs "
    -+				       "without an object walk"));
    -+		if (opts->haves.nr || opts->shallows.nr)
    -+			return error(_("cannot limit the packed objects "
    -+				       "without an object walk"));
    -+		if (opts->filter_spec)
    -+			return error(_("cannot filter objects "
    -+				       "without an object walk"));
    -+	}
    -+
    - 	CALLOC_ARRAY(generator, 1);
    - 	child_process_init(&generator->cp);
    - 	cp = &generator->cp;
     @@ odb/source-files.c: static int odb_source_files_generate_pack(struct odb_source *source UNUSED,
      		strvec_push(&cp->args, "");
      	}
 4:  77445120759 !  4:  1d36d694c3e builtin/objects: introduce command to pack objects
    @@ Documentation/git-objects.adoc: This command provides low-level access to object
      ## builtin/objects.c ##
     @@
      #include "builtin.h"
    + #include "config.h"
     +#include "environment.h"
     +#include "gettext.h"
     +#include "hex.h"
    @@ builtin/objects.c
      
      int cmd_objects(int argc,
      		const char **argv,
    - 		const char *prefix,
    --		struct repository *repo UNUSED)
    -+		struct repository *repo)
    +@@ builtin/objects.c: int cmd_objects(int argc,
    + 		struct repository *repo)
      {
      	const char * const objects_usage[] = {
     -		N_("git objects"),
    @@ builtin/objects.c
      		OPT_END(),
      	};
      
    + 	repo_config(repo, git_default_config, NULL);
    + 
      	argc = parse_options(argc, argv, prefix, opts, objects_usage, 0);
     -	if (argc)
     -		usage(_("too many arguments"));
 5:  46c2ed5f088 =  5:  2ce32c6c77f builtin/objects: introduce command to unpack objects
 6:  43f0a224948 =  6:  ec47493652f odb: rename "incremental" optimization strategy
 7:  0137d8cf491 =  7:  5d3868292ce odb: introduce function to initialize optimization options
 8:  296f2b152f3 =  8:  4e684836319 builtin/objects: introduce command to optimize objects
 9:  99042e5cc84 !  9:  545c3d8addd builtin/objects: introduce command to verify objects
    @@ Commit message
         parts should or should not be checked, it does not have a way to very
         specifically only verify one data structure. Doing so can be helpful in
         several contexts though, which is why we have introduced commands that
    -    allow us to verify specific parts of a repository, only, This comes in
    +    allow us to only verify specific parts of a repository. This comes in
         the form of "verify" subcommands for git-refs(1), git-commit-graph(1)
         and other commands.
     
    @@ Documentation/git-objects.adoc: The following options are understood by the `unp
      ## builtin/objects.c ##
     @@
      #include "builtin.h"
    -+#include "config.h"
    ++#include "commit.h"
    + #include "config.h"
      #include "environment.h"
     +#include "fsck.h"
      #include "gettext.h"
    @@ builtin/objects.c: static int cmd_objects_optimize(int argc,
     +	if (argc)
     +		usage(_("command does not accept positional parameters"));
     +
    ++	disable_replace_refs();
    ++	repo->fetch_if_missing = 0;
    ++	save_commit_buffer = 0;
    ++
     +	repo_config(repo, git_fsck_config, &object_opts);
     +
     +	ret = odb_fsck(repo->objects, &fsck_opts);
    @@ t/t5383-objects-verify.sh (new)
     +	git -C repo objects verify
     +'
     +
    ++test_expect_success 'verify does not lazy-fetch missing promisor objects' '
    ++	test_when_finished "rm -rf server client" &&
    ++	git init server &&
    ++	git -C server config set uploadpack.allowFilter true &&
    ++	cat >server/.gitmodules <<-\EOF &&
    ++	[submodule "sub"]
    ++		path = sub
    ++		url = https://example.com/sub.git
    ++	EOF
    ++	git -C server add .gitmodules &&
    ++	git -C server commit -m "add .gitmodules" &&
    ++
    ++	git clone --filter=blob:none --no-checkout --no-local ./server client &&
    ++	git -C client rev-list --objects --missing=print HEAD >expect &&
    ++	test_grep "^?" expect &&
    ++	git -C client objects verify &&
    ++	git -C client rev-list --objects --missing=print HEAD >actual &&
    ++	test_cmp expect actual
    ++'
    ++
     +test_done

---
base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
change-id: 20261204-pks-objects-builtin-786d96415d6e

