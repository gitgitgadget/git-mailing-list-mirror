Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797332691;
	b=UPr7taFka+sVF59sXgkiKMPY2bI0oCDadpl/tYJpnaBODFnVDbpRmVGmCf6otuR7pCJ8
	 V+M/rSc01L3RvhR+mPOfF4ibjGC8TeZ8hQnnxP6uaunN2aIMykvKqVppmZN3FNRaNuCWf
	 3OM7ljHx5vD8kOLX1tX/fFOd6w/ZwNZt641ar1QTAWpLQaOr73c3QuPrPxK1LXq3vZ6Rg
	 /PqEqoZxzfGdVoeUQAW4oAUaPU96/XYHOELyF9HiZyoD4vBuu7/3mIiOiDkStvN8H7XLf
	 qR2OQKOvlwshoXFuG8Y14PlrH1l7hr2N94Mpdw90HOqa1eCnFr/PA7y55Qnm5xF8SYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797332691;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=ZJ8cgmZ9P6shTtU0bW648WkvPJvTui0Py+wMf/9uSd0=;
	b=ryNK2Ap2lxrE9NIXAS+DETXbWwXPS5p6ATQMKQ0JO6Vn0ysrmte3sHLamIHV5JOHDQvG
	 WD1rgZsdbzWSahuDpFfr3yFNI8Z/n9l5AQ6g2I+BPoCz5/mgI06VYXXW5hZ/Em7Ac61bD
	 hDtEgJosIcIna/TpuBPTu9lz9VDXRF69Ykep3B17hENCVdTmkiMOBCxUoXRHRnItOs/mZ
	 bH0K4SuHoFINsNtYZoqz1ZcLJhIqwYm6FcUKse/tHCCEDv79uojhO/ghizJtXoCM0rqJJ
	 kS+KC78DV5YdvTC5wFnJZkTFfwcZNmJH1MdW4yO6TcB7RZ+2b9ieea1khPQ23C0VNcw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=T8Glg4CB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bI+v4gK9;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 37A9D606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 11:04:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 37A9D606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=T8Glg4CB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bI+v4gK9
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 6C70BEC01BF
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 06:04:49 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-04.internal (MEProxy); Tue, 15 Dec 2026 06:04:49 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797332689;
	 x=1797419089; bh=ZJ8cgmZ9P6shTtU0bW648WkvPJvTui0Py+wMf/9uSd0=; b=
	T8Glg4CBT99rwJnFTaaoKoCHTeLy0ba0focr7auIsic+N7pnjymWbpyuAQDADnM+
	BcYLw51qr28Ra+AqBCetzkwOE5MEhXJbPmy/HPEuZb+2yL/pny6iYz0faLscfjIU
	7dqInwgZysyjuSSfDwtpCywE9zvvHFhg2jsByzC8L82Vs9Nex4SC60N3ZX33slNT
	OaaFAni7Qs8wnyqs6voAIKR9SxCSlzowJoqPzpzjEamP4wQSpl9lVIcMVcQxFPa6
	B2CdFh8prFw5Z890/D1ditqsAq3dZ7jM/zrMJAGCPz4rko/DTSIsbCgFMh3cbIgW
	zIL7ZSudsad3YmWjTrs49g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797332689; x=
	1797419089; bh=ZJ8cgmZ9P6shTtU0bW648WkvPJvTui0Py+wMf/9uSd0=; b=b
	I+v4gK9bd+yRm517D7cP7t4vpaMXXfL5gqiEt6eunCy58Egm5cVB1Jmi03Lvaf0Q
	13Xk1llNWyWw0kXbIKUt8evETkGEbRdB8up8ntR0hg+rHHpLsIY8EuSvmxsOekza
	mYNKpM3Qxyx+m9P9m24jlf+ctcrOqK6iXjk7lvdaUNGTyTrr+9COG/Xbyz0q+FRr
	L5vIPMU7rDmgMmuOZLaUrVouFa5efK+FBVBn2DBf7EUQIEt9xH+/KkL9RPp6pI3n
	HF+7GCAENi93x3OgArexjfrxUXG30thOyeYZVxfJKWth9KAK2pYDH83QBLiSS4kX
	amoY/Lhrq5ASKOeCK9fMw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797332689; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:aKh+VHvN83gB688+P9YXAMNh2OCr+pxq0zMcujkmkujRWqa
	xCCUNmWoSEpPztriRDx+UnUgisAwyoXeiOCz8BETuWMaXhjQUONYOICw9DNzmBWT
	Y7oyJGdO4fzzYzhvB91xGp6/6UG3FxtLgY/1d0JhpvwHskQaxcv7f2v7UskBYwro
	reGM2o2KSWz09zaMXLXugmCVVzVuOefxKvh2+iCzH0e5DAnbL4eGccFmITki/dix
	4khCNYrW3ifkMMrrJ/mnX3OYVmgJ57HnWVvFOvjbIZP0xaNayKY/efBim7iLDcb+
	1KhUHesauCB6as3omm2AO5/7Slh38mWPULB4F5A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:60hgt77Xke3R4as3v9cZEYGOF2JIwnS3Lo2+o4oPunA=:A2K4d01rENvDsfaZ8fd10/+5Eyjmb6II4YwFdPBwYsU=;
X-ME-Sender: <xms:0R4ha5Rj3P4bp9wFoI_gh9pvVqIphddyPiOXi8YiQ3bjEZMJGLadUw>
    <xme:0R4ha4z9UIKAClp7I56sfL4GcBl3EZE4GaXg2Xko7agldiMLrtog3hWp4NMF_CqO_
    yEsKZoHIFIdy-bnLarzkUqYQ10vaeMPcI3J3Ce3r6TZDwsZhYDpDg>
X-ME-Received: <xmr:0R4ha8eyoJnhVBAqfpp47ylpwj4MlKNYn442c_g-4okpZErGWYZwmzev3Cyl9H89v-5MRg>
X-ME-Proxy-Cause: dmFkZTE1LmPp4JR8bthr/juN9j8M1GhvbD/G80Lf+0ei5Ia5jpVKAsyLSy7AsinzbJ19XG
    iVeVvK7ldMkCji9rVCcw/7VYatQrz9tpyqHUiPp/qjqeZxCXyqQnYusaMGhj+owsFoVk9v
    yww+rzgm+v3wZtqLd3DU/n8tpnk/EHO/V2OeY2FphehTBQXIvPiH6V+kT1uZ+7nFg0VEXV
    gER9RVaM0vG7WDwNLU+mK1TH6cN2W2jgireFgcbvCJ7rctNVzBkIAQDYfq54ZYlKvoH09+
    o7g1zR7zb2YUqEtFH+mEpBXQ2YDWNdwvk0O6RpnNpLKyDELh6zV8OelBIFjaHuPR0G4nF4
    Lro8a3raHwjT94mv0wtC9XlDXhbUwetNh0A/0HKu4kg1uDTtvR4Ln4Msd3G2OZoBDTGc5a
    +Vm2t+GF5Oqlc62jE9wTd5XQJUXKZCpOpGdJ+KHsN406I9c8YwdS3CJZSf7bLBUdwmffkS
    K0LRCp9xT4i9AhcSBGWW4H6tgvREMvJSGrKZb7T6YR1z4640yLHAMjO3JTz8GxWHhm7Gwe
    gmHe0g/ss38abq5TEhKUg5F1wSIOCtIEFWaNV1l0mDfzectO8n6AMT7+oWbaFaIchXJWcG
    P8S8pSD+bweylLV7u/CINZJmEXf/VRb22cflFg/55bxRsENU/V/T+ptfk3Iw
X-ME-Proxy: <xmx:0R4ha8IxWVOhmMlujUv_iv3HK-6ilV7ulN5yft7a9ZwDmNAE8Y3BKQ>
    <xmx:0R4ha1H5TKQK6-z7zt9n9iz3Kki5hlJBqwoEviVoiDs39KjfdmtcIw>
    <xmx:0R4ha-rYCM-L7IGeYw6K-wFgWpePEexrzGjnkkRChBkUtt5hP_KHyA>
    <xmx:0R4ha2RK89ihOLWTUVJu0mlSjl9fWhFBMdkwrLyLTysgxtwfWSLYTQ>
    <xmx:0R4ha8rLLkPvMt4gufECgAKXbvr5dVKq-5h3a-HhfWNla0Gnf3Thzixn>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 06:04:48 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 219b23f6 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Tue, 15 Dec 2026 11:04:47 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v2 0/9] Introduce "objects" builtin
Date: Tue, 15 Dec 2026 12:04:36 +0100
Message-Id: <20261215-pks-objects-builtin-v2-0-c5b31a759bc2@pks.im>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/32Nyw6CMBBFf4XM2jG0oVVc+R+GBaWjjA8gHSAa0
 n+34N7lSc49dwGhwCRwyhYINLNw3yXQuwyatu5uhOwTg861VTovcHgI9u5OzSjoJn6O3OHhaH1
 pC2W8JUjLIdCV31v1Uv1Ypm2zplajZRn78NluZ7V6/x9mhTkqY6hRpfOupnOy9vyCKsb4BciD2
 hfFAAAA
X-Change-ID: 20261204-pks-objects-builtin-786d96415d6e
In-Reply-To: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
References: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
To: git@vger.kernel.org
Cc: Toon Claes <toon@iotcl.com>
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
 Documentation/git-objects.adoc | 197 +++++++++++++++++++++
 Documentation/meson.build      |   1 +
 Makefile                       |   1 +
 builtin.h                      |   1 +
 builtin/gc.c                   |  83 ++++-----
 builtin/objects.c              | 388 +++++++++++++++++++++++++++++++++++++++++
 builtin/send-pack.c            |   4 +-
 bundle.c                       |   3 +-
 command-list.txt               |   1 +
 git.c                          |   1 +
 meson.build                    |   1 +
 odb.c                          |  19 ++
 odb.h                          |  60 ++++---
 odb/source-files.c             |  40 +++--
 send-pack.c                    |  16 +-
 send-pack.h                    |   7 +-
 t/meson.build                  |   4 +
 t/t5380-objects-pack.sh        | 254 +++++++++++++++++++++++++++
 t/t5381-objects-unpack.sh      | 239 +++++++++++++++++++++++++
 t/t5382-objects-optimize.sh    | 109 ++++++++++++
 t/t5383-objects-verify.sh      | 130 ++++++++++++++
 transport.c                    |   3 +-
 upload-pack.c                  |  25 ++-
 24 files changed, 1473 insertions(+), 115 deletions(-)

Range-diff versus v1:

 1:  296735c5a0d =  1:  a42e5754214 builtin: add new "objects" command
 2:  e05eb6bacfb !  2:  51247114098 odb: convert `generate_pack()` bitfields into flags
    @@ Commit message
         A bunch of the options that can be passed to `generate_pack()` are
         defined as bitfield. This is rather uncustomary, as we usually use a
         flags enum for such cases. Besides being out of the ordinary though,
    -    this also makes it impossible to set those opitons via `OPT_*()`
    +    this also makes it impossible to set those options via `OPT_*()`
         directly because it's not possible to take the address of such a
         bitfield.
     
 3:  a5f2e915156 !  3:  0196a53157b odb: add ability to pack individual objects
    @@ Commit message
         Introduce a new `NO_WALK` flag to plug this gap and implement it for the
         "files" backend. This flag will be used in a subsequent commit.
     
    -    While at it, drop the unneeded empty line that we used to pass to
    -    git-pack-objects(1) after "--not".
    +    Note that we also need to change how we handle uninteresting objects:
    +    we unconditionally write "--not" and an empty line even in the case
    +    where there are no boundary objects. But with "--no-walk" we now end up
    +    calling `read_object_list_from_stdin()`, which expects each line to be a
    +    valid object ID. Consequently, we have to avoid writing those lines in
    +    that case.
     
         Signed-off-by: Patrick Steinhardt <ps@pks.im>
     
 4:  88169dcbd6e !  4:  6dfdc4e47e1 builtin/objects: introduce command to pack objects
    @@ Documentation/git-objects.adoc: NAME
      [synopsis]
     -git objects
     +git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
    -+		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
    ++		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
     +		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
      
      DESCRIPTION
    @@ Documentation/git-objects.adoc: This command provides low-level access to object
     +	repository. This option, combined with --thin, can result in a smaller
     +	pack at the cost of speed.
     +
    -+`--shallow-boundary=<rev>`::
    ++`--shallow-boundary=<object-id>`::
     +	Denotes the shallow boundary that shall be used when computing object
     +	reachability. When given, any shallow information of the repository
     +	itself is ignored in favor of these objects. Can be given multiple
    @@ builtin/objects.c
     +
     +#define OBJECTS_PACK_USAGE \
     +	N_("git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]\n" \
    -+	   "                 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]\n" \
    ++	   "                 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]\n" \
     +	   "                 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>")
     +
     +static void read_pack_boundaries(struct repository *repo,
    @@ builtin/objects.c
     +			ODB_GENERATE_PACK_INCLUDE_TAG),
     +		OPT_BIT(0, "shallow", &pack_opts.flags,
     +			N_("create packs suitable for shallow fetches"), ODB_GENERATE_PACK_SHALLOW),
    -+		OPT_CALLBACK(0, "shallow-boundary", &data, N_("rev"),
    ++		OPT_CALLBACK(0, "shallow-boundary", &data, N_("object-id"),
     +			     N_("cut off history of the pack at the given shallow boundaries"),
     +			     parse_shallow_boundary),
     +		OPT_BIT(0, "thin", &pack_opts.flags,
 5:  59baac60632 !  5:  84ebae2e841 builtin/objects: introduce command to unpack objects
    @@ Commit message
      ## Documentation/git-objects.adoc ##
     @@ Documentation/git-objects.adoc: SYNOPSIS
      git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
    - 		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
    + 		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
      		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
     +git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]
      
    @@ builtin/objects.c
      #include "parse-options.h"
      #include "replace-object.h"
     @@
    - 	   "                 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]\n" \
    + 	   "                 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]\n" \
      	   "                 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>")
      
     +#define OBJECTS_UNPACK_USAGE \
    @@ t/t5381-objects-unpack.sh (new)
     +		^base
     +		EOF
     +
    -+		git objects pack --thin >../thin.pack <<-\EOF &&
    ++		# Generate a thin pack. Note that we have to disable the use of
    ++		# bitmaps, as the bitmap walk never generates thin packs.
    ++		git -c pack.useBitmaps=false objects pack --thin >../thin.pack <<-\EOF &&
     +		tip
     +		^base
     +		EOF
    @@ t/t5381-objects-unpack.sh (new)
     +test_expect_success 'unpack --dry-run does not write objects' '
     +	test_when_finished "rm -rf repo" &&
     +	git init repo &&
    -+	find repo -type f | sort >files.before &&
    ++	list_all_objects repo >objects.before &&
     +	git -C repo objects unpack --dry-run <tip.pack &&
    -+	find repo -type f | sort >files.after &&
    -+	test_cmp files.before files.after
    ++	list_all_objects repo >objects.after &&
    ++	test_cmp objects.before objects.after
     +'
     +
     +test_expect_success 'unpack --dry-run does not change already-existing objects' '
     +	test_when_finished "rm -rf repo" &&
     +	git init repo &&
     +	git -C repo objects unpack <base.pack &&
    -+	find repo -type f | sort >files.before &&
    ++	list_all_objects repo >objects.before &&
     +	git -C repo objects unpack --dry-run <thin.pack &&
    -+	find repo -type f | sort >files.after &&
    -+	test_cmp files.before files.after
    ++	list_all_objects repo >objects.after &&
    ++	test_cmp objects.before objects.after
     +'
     +
     +test_expect_success 'unpack --dry-run with truncated pack fails' '
 6:  5a78c4252cc !  6:  511b0afe2c7 odb: rename "incremental" optimization strategy
    @@ Metadata
      ## Commit message ##
         odb: rename "incremental" optimization strategy
     
    -    The "incremental" strategy that can be passed to `odb_optimize()` is
    -    essentially the algorithm used by the old and venerable git-gc(1): we
    -    pack loose objects into packfiles, and eventually do an all-into-one
    -    repack when we have accumulated too many packfiles. The name for this
    -    strategy is misleading in multiple ways though:
    +    When passing `ODB_OPTIMIZE_INCREMENTAL` to `odb_optimize()` we select
    +    the strategy used by the old and venerable git-gc(1): we pack loose
    +    objects into packfiles, and eventually do an all-into-one repack when we
    +    have accumulated too many packfiles. The name for this strategy is
    +    misleading in multiple ways though:
     
           - There isn't really anything incremental about this strategy, as we
             perform full repacks very often.
    @@ Commit message
     
         So overall, the status quo is very confusing.
     
    -    Rename the strategy to "gc" to create the connection to git-gc(1) and to
    -    disambiguate it from the "incremental-repack" task. This is purely a
    -    code refactoring, the change does not have any user-facing consequences.
    +    Rename `ODB_OPTIMIZE_INCREMENTAL` to `ODB_OPTIMIZE_GC` to clarify this.
    +    The new name creates the connection to git-gc(1) and disambiguates it
    +    from the "incremental-repack" task. This is purely a code refactoring,
    +    the change does not have any user-facing consequences.
     
         Signed-off-by: Patrick Steinhardt <ps@pks.im>
     
 -:  ----------- >  7:  e34864b6577 odb: introduce function to initialize optimization options
 7:  86bd1a872f7 !  8:  de83f4cc667 builtin/objects: introduce "optimize" subcommand
    @@ Metadata
     Author: Patrick Steinhardt <ps@pks.im>
     
      ## Commit message ##
    -    builtin/objects: introduce "optimize" subcommand
    +    builtin/objects: introduce command to optimize objects
     
         Over the last couple years, we have significantly changed how object
         databases are getting optimized. Historically, this job was the
    @@ Commit message
             not want to perform.
     
           - The "geometric" strategy can be invoked by executing `git
    -        maintenance run --task=geometric-repack", but that's not exactly
    +        maintenance run --task=geometric-repack`, but that's not exactly
             discoverable.
     
         Introduce a new `git objects optimize` subcommand that allows the user
    @@ Documentation/git-objects.adoc: git-objects - Low-level access to objects
      SYNOPSIS
      --------
      [synopsis]
    -+git objects optimize [--strategy=<strategy>] [--progress] [--auto]
    ++git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]
      git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
    - 		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
    + 		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
      		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
     @@ Documentation/git-objects.adoc: This command provides low-level access to objects.
      COMMANDS
    @@ Documentation/git-objects.adoc: It is up to the backend to decide how the unpack
     +--
     +`gc`;;
     +	Perform the optimization as git-gc(1) would. This strategy typically
    -+	yields to regular full repacks and is thus generally not recommended.
    ++	leads to regular full repacks and is thus generally not recommended.
     +`geometric`;;
     +	Perform the optimization by maintaining a geometric sequence. This
     +	strategy leads to less frequent full repacks while still maintaining a
    @@ Documentation/git-objects.adoc: It is up to the backend to decide how the unpack
     +	optimize any objects at all.
     +
     +`--progress`::
    -+	Report progress on standard error. By default, no progress is reported.
    ++`--no-progress`::
    ++	Report progress on standard error. By default, progress is reported.
     +
      The following options are understood by the `pack` subcommand:
      
    @@ builtin/objects.c
      	N_("git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]")
      
     +#define OBJECTS_OPTIMIZE_USAGE \
    -+	N_("git objects optimize [--strategy=<strategy>] [--progress] [--auto]")
    ++	N_("git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]")
     +
      static void read_pack_boundaries(struct repository *repo,
      				 struct odb_generate_pack_options *opts)
    @@ builtin/objects.c: static int cmd_objects_unpack(int argc,
     +		OBJECTS_OPTIMIZE_USAGE,
     +		NULL,
     +	};
    -+	struct odb_optimize_options optimize_opts = {
    -+		.strategy = ODB_OPTIMIZE_GEOMETRIC,
    -+	};
    ++	struct odb_optimize_options optimize_opts;
     +	struct option opts[] = {
     +		OPT_BIT(0, "auto", &optimize_opts.flags,
     +			N_("only optimize objects as needed"), ODB_OPTIMIZE_AUTO),
    @@ builtin/objects.c: static int cmd_objects_unpack(int argc,
     +			       PARSE_OPT_NONEG, parse_optimization_strategy),
     +		OPT_END(),
     +	};
    ++	int ret;
    ++
    ++	odb_optimize_options_init(&optimize_opts, repo);
    ++	optimize_opts.flags = ODB_OPTIMIZE_VERBOSE;
    ++	optimize_opts.strategy = ODB_OPTIMIZE_GEOMETRIC;
     +
     +	argc = parse_options(argc, argv, prefix, opts, objects_optimize_usage, 0);
     +	if (argc)
     +		usage(_("command does not accept positional parameters"));
     +
     +	if ((optimize_opts.flags & ODB_OPTIMIZE_AUTO) &&
    -+	    !odb_optimize_required(repo->objects, &optimize_opts))
    -+		return 0;
    ++	    !odb_optimize_required(repo->objects, &optimize_opts)) {
    ++		ret = 0;
    ++		goto out;
    ++	}
    ++
    ++	ret = odb_optimize(repo->objects, &optimize_opts);
     +
    -+	return odb_optimize(repo->objects, &optimize_opts);
    ++out:
    ++	odb_optimize_options_release(&optimize_opts);
    ++	return ret;
     +}
     +
      int cmd_objects(int argc,
    @@ t/t5382-objects-optimize.sh (new)
     +	'
     +done
     +
    -+test_expect_success TTY 'optimize is quiet by default' '
    -+	test_when_finished "rm -rf repo" &&
    -+	git init repo &&
    -+	test_commit -C repo A &&
    ++setup_unoptimized_repo () {
    ++	test_when_finished rm -rf "$1" &&
    ++	git init "$1" &&
    ++	git -C "$1" config set maintenance.auto false &&
    ++	test_commit -C "$1" A &&
    ++	test_commit -C "$1" B &&
    ++	test_commit -C "$1" C
    ++}
    ++
    ++test_expect_success TTY 'optimize shows progress by default' '
    ++	setup_unoptimized_repo repo &&
     +	test_terminal env GIT_PROGRESS_DELAY=0 \
     +		git -C repo objects optimize >out 2>err &&
     +	test_must_be_empty out &&
    -+	test_must_be_empty err
    ++	test_grep "Enumerating objects" err
     +'
     +
    -+test_expect_success TTY 'optimize --progress shows progress' '
    -+	test_when_finished "rm -rf repo" &&
    -+	git init repo &&
    -+	test_commit -C repo A &&
    ++test_expect_success TTY 'optimize is quiet with --no-progress' '
    ++	setup_unoptimized_repo repo &&
     +	test_terminal env GIT_PROGRESS_DELAY=0 \
    -+		git -C repo objects optimize --progress >out 2>err &&
    ++		git -C repo objects optimize --no-progress >out 2>err &&
     +	test_must_be_empty out &&
    -+	test_grep "Enumerating objects" err
    ++	test_must_be_empty err
     +'
     +
     +test_done
 8:  e996f33bdf7 !  9:  21160bae188 builtin/objects: introduce "verify" subcommand
    @@ Metadata
     Author: Patrick Steinhardt <ps@pks.im>
     
      ## Commit message ##
    -    builtin/objects: introduce "verify" subcommand
    +    builtin/objects: introduce command to verify objects
     
         git-fsck(1) can be used to verify whether a repository is well-formed.
         And while it supports several flags that allow the user to specify which
    @@ Commit message
     
      ## Documentation/git-objects.adoc ##
     @@ Documentation/git-objects.adoc: git objects pack [--progress[=<verbosity>]] [--include-tag] [--shallow]
    - 		 [--shallow-boundary=<rev>] [--thin] [--delta-base-offset]
    + 		 [--shallow-boundary=<object-id>] [--thin] [--delta-base-offset]
      		 [--filter=<filter-spec>] [--[no-]walk] < <rev-list>
      git objects unpack [--verify] [-n | --dry-run] [--max-input-size=<size>]
     +git objects verify [--strict] [--[no-]progress]
    @@ builtin/objects.c
      #include "list-objects-filter-options.h"
     @@
      #define OBJECTS_OPTIMIZE_USAGE \
    - 	N_("git objects optimize [--strategy=<strategy>] [--progress] [--auto]")
    + 	N_("git objects optimize [--strategy=<strategy>] [--[no-]progress] [--auto]")
      
     +#define OBJECTS_VERIFY_USAGE \
     +	N_("git objects verify [--strict] [--[no-]progress]")
    @@ builtin/objects.c
      				 struct odb_generate_pack_options *opts)
      {
     @@ builtin/objects.c: static int cmd_objects_optimize(int argc,
    - 	return odb_optimize(repo->objects, &optimize_opts);
    + 	return ret;
      }
      
     +static int verify_object_cb(const struct object_id *oid, enum object_type type,

---
base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
change-id: 20261204-pks-objects-builtin-786d96415d6e

