Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796399476;
	b=DrlIYcYnkMl6/VCXlhmcljOgPVuadHwxJS41+qb7HENaMqd/7HYCo5rk7m8Zi+hHrqpI
	 b2sEc7s8SRpIVvqhr7ZBvgTqfhMQicJ9vmKEvgdKpazjtQbqznCCX/rbxafL2OZTvjPW7
	 R9MpRBvmjI6haYxfLfk7fVD3k5VHeqXYef48pa0S/PClDbACOxCC8GmrKo/puqnTlb6hV
	 AQwruMSFtRcCkQ4zKt07nfCe/3tgEIN+aqxmYdI99QT7MILUAn3/ucGuHikvWp/SCGZd5
	 +uZIkFRHUjmXV54MpOOptYS2jwyLLt30hqLa9VJ3wiGGpVNjPnA0C+OvpSJxUFvwoMQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796399476;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:To:
	 Cc:X-Mailer;
	bh=meo0mQWdL/YfzPJYYSHUr4fCkY5Jai8ZVpkBxcX5wcs=;
	b=UBQHtDt5bdF5cFIWT2mQflmFqXmnhYfnKw94YE36oc2WuN/tVhN4h2+5YoeanjKQxMrv
	 MS4KyR7AD28/7nwfO2xWOlGuHXk+dfNbqcHij58MqzKDvdDX8cJ9aahg3MMbjOjHp5UdA
	 c5mSEIO/2tGlqUt0hLAk0jlFzbg5ZGJDx62Ey1JNmdTQiUUF3pazSj3c2SlPvKrZyG/4M
	 JGhE9RBW59OP4Fv5Y7o2NEHPI9DpvPY6YsK6RJ+RwvEyfOfMp3Pmhm1C9VjmXHLhsoj8Q
	 fFxEtnISQNZfkGo40Nr0wABn9AKf5bqF+/HmcuqOP5/B4lRE9F1J53XsVMnYMs6BktQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Dk47lQJ2;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j8jBkR4o;
	arc=none smtp.remote-ip=103.168.172.152
Received: from fhigh-a1-smtp.messagingengine.com (fhigh-a1-smtp.messagingengine.com [103.168.172.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8133606A322
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 15:51:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8133606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Dk47lQJ2;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=j8jBkR4o
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.phl.internal (Postfix) with ESMTP id DE2AA1400184
	for <git@vger.kernel.org>; Fri,  4 Dec 2026 10:51:14 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Fri, 04 Dec 2026 10:51:14 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to; s=fm1; t=1796399474; x=1796485874; bh=meo0mQWdL/
	YfzPJYYSHUr4fCkY5Jai8ZVpkBxcX5wcs=; b=Dk47lQJ2vKSh/I/Kzxjoq3ygwf
	myg5LsY+/GB5Zql8q0HioQFFuzS4HrIfnpFFBifo4/I0sQeeN09p03qrwyqWxHnI
	x4VzWVuYtW0d7arhfLa9dNdx91vN+mCev5vT9PCH/XFn3zlowJHDct71opIzLCpZ
	8tXyVSnH6gh3WACN9D3J3VoogFQoRchTkXsfqTw9klDoaAbpp+AmHm2AZ4sacwhT
	xAP5BmNfOW55NyPy/arp9vPr2MMKnMQ3TnaPkNhVqC0nClFyvATCavPcL6VZGvvm
	k0drBhj2baRAGf+X4kGw4/zEU4/gen1zSD2eB8xJKNcrYpYh5cPAI4G3kEZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:message-id:mime-version:reply-to:subject
	:subject:to:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=
	fm1; t=1796399474; x=1796485874; bh=meo0mQWdL/YfzPJYYSHUr4fCkY5J
	ai8ZVpkBxcX5wcs=; b=j8jBkR4ohxgO0priUuy9jg6+KhYu4dHqE3CIoGEuAw5C
	ybjymhLNsXoeONH3Yusi/rPssyBgHz5Cj/njZlF4cGBsJi3OFtpOss9kh5QC9wJG
	zT7WS8IdnpZLmoYdbFtoxb5A78L7GTT1pnmN+1WN/qvm2cI5KmfGZmOBaDYJO0gC
	r8+EjpQNtwGy2A50gNHfQCP3uJCPJcUxqkrCtusNKJp21swsisCgWGYw0fDxOpj/
	AaaCqNkQ96zFFY//7y0EtSnqL/FUxMtlLLatMptSa4OD2iIks4vRlIhBXJ38Qb+n
	6FDaAdnth1OAz0f17LOGwvfDYesw6PZDtB0kqdmNjQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796399474; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:m6pw+XjoEzOdbG4fYWI+Tp4txz3DC+VnxlROTcQ6i3ge6lH
	vObysMpPfpcHanB4pfMQJjPIMJ8REuh0wVapd8sTwcdERrI93LljppO5gu6sO/9d
	EBeFJjmLqw5BdOI+aAtHo7g0n+6xKTrmPbaWddEGJ1bDvE8xIDoqLVXgFXlF3gJ6
	uwVLNyGh4mgrZZGdh4xGg1oaxwDY15anpiYz/QeGotMTU4/Z0hpW9uuaszeI8RsW
	yl99zPBhm7VTwk1lwOg3S4WXxDymCGrnrwhMn/GocbfD42fJQumdPicPdrLgbGHd
	80fWa2wA19s3/jOty7LB6DS7ICphBHU/gpa2LNQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=10;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:6KWY6iwMX+5m0sSu1qm9PeI1xoYCCWZ9GlO6nlGc31Q=:SAsoArFoSj9+oIxlYDPST+2vlKMYgYQMGQcoSoHoVSQ=;
X-ME-Sender: <xms:cuESa4CP8hqM8Qa2aiaVAYu-7ijy3DfL-q9utUH0XQAHIzszN5-7aA>
    <xme:cuESaxcu1FZnKSpdIa-hKHa7yXUEbSAfnCxu8i9MKVBRDamhWCxgPvvDigX6_5vQt
    w--oxnnGKk0gx-zQzXEA_ge2ALydB7VNqe3_ohYjjYtl4wlEdsbiZA>
X-ME-Received: <xmr:cuESaxO1FoUAZMUawKr06BpU6COdRnExnpm5xGD_YeFYa5JX6sDrcCV0RDHpTVIH_Z1-DA>
X-ME-Proxy-Cause: dmFkZTFf9jULVVWu2JgjEjOWtqALxAuem/ErgTaCjb9Wmkcud8NgjDnHgXXL/k7IVsEjlg
    CMw2d2KEeX7c/gp8OTgABGkkJpX58MggrSYx/c5YcB5lSlYcHzMMC9It6df1/6e0kABEJa
    cRmldo2BItvT2HzLTNp7kC1W3hV+4Kt+xgqYRAqtObG7IJYbQVU3SISaBUeaP5i8gdS7Ti
    EeSc1w3VJ7BaHAKBJDuQ5SBAjKkxiVey92djXamPEHFlWu0QYkACyxj6DLxsrArPXlaVEH
    yb3v09Ojg5ENE3wtNrZcn1h8CpOBsvErD2TP+t4rJsOaFRzreHecZeN/jlgz6M2A7cJ2Cd
    2uKgzaRRdBFx+lPfYQEdo9LYH+jo4aW4AsLAC2IHSyztpRi4kRqqc8m4/rur8WK6XFCJJ5
    g84S6OLg2NSg+BZaT8OYANFVUhh1sCJypFcNSfILl6wCBhpM/+YOzY1ts1fa25AjPZ86Cg
    KSQcuYjnvrvrlNKzDs3/RZJhOg2uHQ3R9sYG8XA+RZn00p96QpRnxctBI94lO6amR1Tsrz
    odh7hD73PlBtcEbZluXwkr9ZVHu+Jfw5HoJPDRFy2vEl7478VAjk1nfoChDbgOxTCfUklW
    Ztj2+xPunE3IGne6dEkb1dpUh46DRKBjq4mhYk0nPvh7sTr/4GRqAI0RHU4g
X-ME-Proxy: <xmx:cuESaz6sU-EkXbwC2nwnydpL5Q3_hdRWliHndG-EnRXmRtKRz3h-DQ>
    <xmx:cuESa9L_rEtFsqTsyMIo9_Rbt0lqkY4QNC3P_w85Ng0IkzaL9gn8Dw>
    <xmx:cuESa1eFwlleCwnKq1bHG22SieC8g9heit305NmlTYvGtaywSyysew>
    <xmx:cuESa4f50WgZ7eIYlb9v1qzwuq5PUi8vT8U7V8JTB4_ku9rLHCApGw>
    <xmx:cuESazCHo4uw0IBgIiYSzsLaQCG6LtDrChN1hACYAQupvKLDRANBNrpR>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Fri, 4 Dec 2026 10:51:14 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id e2852c6c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Fri, 4 Dec 2026 15:51:13 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH 0/8] Introduce "objects" builtin
Date: Fri, 04 Dec 2026 16:51:03 +0100
Message-Id: <20261204-pks-objects-builtin-v1-0-155ec19bdbae@pks.im>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/yXMQQ7CIBBA0as0s3aSQipqr2K6KDDqaEMJQ41Jw
 91FXL7F/zsIJSaBsdsh0ZuF11ChDh24xxzuhOyrQffaKN0PGF+Cq32Sy4J24yVzwNPZ+IsZ1NE
 bglrGRDf+tOt1+lu21vxWUMoXOaGKHXcAAAA=
X-Change-ID: 20261204-pks-objects-builtin-786d96415d6e
To: git@vger.kernel.org
Cc: 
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

Thanks!

Patrick

---
Patrick Steinhardt (8):
      builtin: add new "objects" command
      odb: convert `generate_pack()` bitfields into flags
      odb: add ability to pack individual objects
      builtin/objects: introduce command to pack objects
      builtin/objects: introduce command to unpack objects
      odb: rename "incremental" optimization strategy
      builtin/objects: introduce "optimize" subcommand
      builtin/objects: introduce "verify" subcommand

 .gitignore                     |   1 +
 Documentation/git-objects.adoc | 196 +++++++++++++++++++++
 Documentation/meson.build      |   1 +
 Makefile                       |   1 +
 builtin.h                      |   1 +
 builtin/gc.c                   |   6 +-
 builtin/objects.c              | 379 +++++++++++++++++++++++++++++++++++++++++
 builtin/send-pack.c            |   4 +-
 bundle.c                       |   3 +-
 command-list.txt               |   1 +
 git.c                          |   1 +
 meson.build                    |   1 +
 odb.h                          |  52 ++++--
 odb/source-files.c             |  40 +++--
 send-pack.c                    |  16 +-
 send-pack.h                    |   7 +-
 t/meson.build                  |   4 +
 t/t5380-objects-pack.sh        | 254 +++++++++++++++++++++++++++
 t/t5381-objects-unpack.sh      | 237 ++++++++++++++++++++++++++
 t/t5382-objects-optimize.sh    | 104 +++++++++++
 t/t5383-objects-verify.sh      | 130 ++++++++++++++
 transport.c                    |   3 +-
 upload-pack.c                  |  25 ++-
 23 files changed, 1401 insertions(+), 66 deletions(-)


---
base-commit: 566b6997dd4710b625c0882cf10a7443bf52d183
change-id: 20261204-pks-objects-builtin-786d96415d6e

