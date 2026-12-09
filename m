Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.155
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796817874;
	b=HI0vw6aRnrtDgMMzopYs5HGuRtaeg+I8lGHXZQFYcBoOycivpfGVJ7dRYvsbY0jdIM+f
	 Is2ukSYx7fv17Xi7F4Hdqn7Y5njduH211LYwG7vEDycTaG++Ri3rnbUMgfhqW6sAtg3X2
	 9l4o6P+CUtnZmSpfQ4+N/dIKVdmYevackkocCQ09UWT2utyK/SIoNhgLSxBVsAt0wult7
	 LVrsseN4QRLYM15l/ohZYe+GkhL51doKue8G0AFM0v9yqTWZOC8uRYWWCtXDQIaNKbY+k
	 9KPQkvQph5M3t0RRJGGlQvomGiVNDrTliECLRbEeHK2evFN5i/NpFpwreMvD210Pydw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796817874;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=Heg70dM2kwYO603gX2mHWiK75JvVlL4RgKbjg6Dz6xQ=;
	b=CDSiMJBJ0lBIZbF5sYJBbQWS94FFueMGnQfIdKxmBPghYAT4+Si62ThssVzg02MNZNw3
	 zk/xuDF1GC1MsUxGWJCFr5OHVEfZcYRe1Jyf3eqU8AGKH7XVIzyrhtA7OonHVfSwQyPPF
	 JpZ3Eg1rxrFy+JcABaTMI1EtVvcU6E4Iay/3PStjPhAWZXHx/nbY/iFJnwRa2mrnSD9fw
	 eqHnWKOiBlcnTv8DommDODka91v/Gd/lT8NM91d1ERN7UzVj5YCQQ+MIs7b1wZHj8+4eu
	 6NFZl/FDE6Sse2QtiTKxOhM2nKAMYf9sygB1VHJWKn3aMx+SlB4Tms7cU1dQDMgK86A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=D4Xrf9M0;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=4AsYIUZ+;
	arc=none smtp.remote-ip=202.12.124.155
Received: from fhigh-b4-smtp.messagingengine.com (fhigh-b4-smtp.messagingengine.com [202.12.124.155])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 925A8606A336
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:04:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 925A8606A336
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=D4Xrf9M0;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=4AsYIUZ+
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id ED3257A02DF
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 07:04:32 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-02.internal (MEProxy); Wed, 09 Dec 2026 07:04:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796817872;
	 x=1796904272; bh=Heg70dM2kwYO603gX2mHWiK75JvVlL4RgKbjg6Dz6xQ=; b=
	D4Xrf9M0hkOGaED0XGQuGej//o5H3mcr+pXC2EwwmvQvh7mhiXU5aDit7uHDlRza
	PatqHdY9RUdX1qlmxLh6KcwUFXXU8uv8CpRiWPQ57jE8ZXszHNkizaw0P+prNDnN
	jN7rDPEwfwaXCEjKLGIS9TCMK0iHbdh4CgLgJRNJglhH9FuuEUEOYkCMTnbFdx9d
	dLRDdIAv/zEnCbu7PIweASEKYcSaXJTB6YzSbLUiu/i+dTgVOiSSsfQYxLBrzWzW
	vgoLTrembnHkTioa5nhIUX4Z+Z66E97q88p2FoqiDNKInKgazHOWFw5IdVLKggPA
	o9Wgg9dJVYY3NJcSe4PcvQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796817872; x=
	1796904272; bh=Heg70dM2kwYO603gX2mHWiK75JvVlL4RgKbjg6Dz6xQ=; b=4
	AsYIUZ+RiPys7sqYZ5mCQb6tBe2Pm3mophCamqCECsIgGcL7yd6x5Ooa1xT4IQgO
	coRwO8dkALfbP2T3UdWLUbe+n/2oHRd9heTo8fPKaEfmou0PN9TnwZjmaM3XD8I+
	WMFhtzrglrGQZMnwEgv9uer7x8/IIvRgnrCJcX83FXFt36SqKVVgC5IfuC83dx6q
	IqskoQCj1o/JFv0J4CdS2K/ukKtzaObil8MNO0+Yi/+HAIpofKk8K5//kA56fej6
	JTnJ2gBjCVQhVK8W9MsDSIT24TWwF2EjsdoF8ezRxFPwIXTCcUN5MyCMpTVuNTyU
	hMovDaczhfChNCTto2pEQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796817872; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:lnOqAmnptB/gWrIWot8ccp1ISwitkCOOQkeWcC7GtcM3lqN
	FStHaofJ48c/EaxR1uYFpZ/X9D+8HIPPVrfam+TLgRqqe/8sS6+vhtSweMo7FNlI
	FB/UV4Pup0onTVATOve85gbvOZQ4mQ1NEls74Lw/aQOzBxaMQ99FwQe322J4mMHo
	MIUznNrbEaj8OVN+STvqhXA4nQ+vifNWOk1aji1EMuZv6zYOJGTAEWb/JE5XJyux
	m6qIkaRrojuJ6ehPufzaEJWMcWf8sbr49na5lPh1zidKWzg6XErKl/dl5gFy3Y13
	dxGxnl6uPVcwl9fGx7m5bttbie+uum5a0ExLgsg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:K+5rv5dLgYiFrJ01gyrEDZq6Q4oEqOjkIeq5tAYfzpo=:jKshCj+UU+/hW1lx/M4B9bTa9YoNttTS5XVHnj+79ug=;
X-ME-Sender: <xms:0EMZaynkEE6707Vrog7hz7jRCde4DU_uYV2np40kU8MKDF32V-SbmA>
    <xme:0EMZaw28KLEbInA_RYwtGkjhDmnhVCt36R3tAP4mHM6hJRnGKG8Ll-WmtChLAaQ4M
    vGN0-Zd1MhWtwCkZwEeJyA6QD4Mo78InS7b-ouJWcknJ6NZg5_jGw>
X-ME-Received: <xmr:0EMZa1rNMRd6MgFeOYqcxObEXRyXuXe_fmd2XvLHHraeb5dCtqaTTBkYEiL6lT4Zrrm48g>
X-ME-Proxy-Cause: dmFkZTEGEUVo4PPKZOXDGkGJ0nMDWHtGKyB1eHuXt7Q0dgL/vYyVU5dx2g6ClILlMj14d7
    MtGUQL4jLapbtrNRKoQynGmMgxzeaNneQJ4K1kmRyhSm12w7FYNhEE91pMxJBsFWFn9H9t
    Mrh6IjwOs4DlUHVhEzLmKO0U614tU0So3MASgjaAXxp4tC9CZZCMc0ZXxrRKHGUwIjPK+N
    lHerx/wxrq5zodD7XOAYI8otMfLmQKD60ksuBDQrBKcc3ndkRm7BRUdDe3FjRXqlrXq1Nj
    y1cX28UmUxelRFUTQbN7ezM7ebOShE7JHAd07O530CVEkzmkHjDznrq292PNmw6uwZTGb6
    vJjfcGWWscKIVwWlodLiCRhdLrwTNRzhGJR6/C9XTdzhM/E06LLHq1X70VowCqwmY1L74o
    VK2NC7rIzhDkvQVmJRqa43ITVtSlj4WA/iYT+WF4dUINiu6Z3YA7c3toxMnLrwErqh/muD
    qXgjtXAHXTPHEveY3e/nHBiFB5HxaNO4Ou4GdugMSGkVAbEjl5ZvYJP8eHjQMU3dWImcbI
    x8wKEQQ7txuBpgGZN3Yy7/MBn+qT/xUDbK1kIPF1YYtWPJUTyIUjKdczu8FImM7eMaZGwP
    0Zxqjwe5Mr036wOttt2sp2Vj9nbO9Wd6v0orXu8jHrEYpz8amzOuqKWINnNA
X-ME-Proxy: <xmx:0EMZa1dZy9KN4XKqpbfz6WBst8HganNtvAE2yTcNC0a3q7HcMHsYjw>
    <xmx:0EMZa8ppTu5ZAJvqCiSkiEKJYj7IL879AGzNs49vhsyPVw7GYOQMlg>
    <xmx:0EMZa-HUPOs3crFwF2b9gXL0BVX6iWBXsrdyCenEJzkwK7h7MJyGcw>
    <xmx:0EMZa0vdf7XQbm_QX_Y61Ba6TY_J5PClPM93Bbde9chQ1ogZ6KmF9Q>
    <xmx:0EMZaxJofxvizrYJ4G_j0TknmerNxAWjhtOlP1WTF2rJmctlIbfEGQ2n>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 9 Dec 2026 07:04:31 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id bc1acac8 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 9 Dec 2026 12:04:29 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v4 0/9] Introduce pluggable commit graphs (pt.1)
Date: Wed, 09 Dec 2026 13:04:18 +0100
Message-Id: <20261209-pks-odb-pluggable-commit-graphs-v4-0-1ba9a154d865@pks.im>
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
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/4XOyw7CIBAF0F8xrB3Do1Zw5X8YF5QOLWofgUo0p
 v8u1fhadXmTO+fOnQT0DgPZLu7EY3TBdW0K2XJBTK3bCsGVKRNOec4Yo9CfAnRlAf35UlW6OCO
 YrmncAJXXfR0AVWlUvsks1UiS0nu07vpc2B9eOVyKI5phYqdG7cLQ+dvzhcim3nstn12LDChoK
 axh1lJJ5S5drFxDpqnIfzA+/3rkCRPMcpExrZTgf5j4Ypxm85hImFyX2hppUKj8g43j+ADcRZA
 XdwEAAA==
X-Change-ID: 20261110-pks-odb-pluggable-commit-graphs-e9dc9674f0ae
In-Reply-To: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
References: <20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Justin Tobler <jltobler@gmail.com>, 
 Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
X-Mailer: b4 0.15.2

Hi,

this patch series contains the first half of patches required to make
commit graphs pluggable. Originally it went all the way, but now that I
had to iterate a bit and add another patch on top I figured that it was
growing too long to be properly reviewable.

So I've split it up into two parts now, where the first half refactors
some existing interfaces for writing commit graphs. The split is
somewhat arbitrary, but I think the simplifications are sensible by
themselves. Later commits start to split out some functionality, and
those are less sensible as standalone commits.

This series is built on fbd2d1e765d (The 18th batch, 2026-11-09) with
ps/commit-graph-write-refactor at a9993c1000d (commit-graph: modernize
function names, 2026-11-04) merged into it.

Changes in v4:
  - Document `graph_read_expect ()` helper function.
  - Link to v3: https://patch.msgid.link/20261204-pks-odb-pluggable-commit-graphs-v3-0-85dafc8ce396@pks.im

Changes in v3:
  - Add two commits that refactor and extend our test helpers that read
    commit graphs. This allows us to more directly test that we really
    only load the expected number of graphs when some of the layers of a
    commit graph chain are corrupt.
  - Some polishing for `commit_graph_validate_chain()`, which has now
    been renamed to `commit_graph_finalize_chain()`.
  - Only compute mergeable and chainable layers when writing a split
    commit graph.
  - The usual commit message polishing.
  - Link to v2: https://patch.msgid.link/20261120-pks-odb-pluggable-commit-graphs-v2-0-31f2341a9932@pks.im

Changes in v2:
  - Add another commit on top that fixes verification of trailer hashes
    with commit graph chains.
  - Drop the second half of this patch series.
  - Link to v1: https://patch.msgid.link/20261116-pks-odb-pluggable-commit-graphs-v1-0-a83fc1ff0808@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (9):
      t: deduplicate `graph_read_expect()` implementations
      t/helper: report number of layers in "read-graph"
      commit-graph: verify all trailer hashes against the chain file
      commit-graph: simplify linking commit graph chains
      commit-graph: simplify reading a single commit graph
      commit-graph: expose function to finalize a commit graph chain
      commit-graph: decide mergeable and chainable layers by depth
      commit-graph: introduce common exit for `write_commit_graph_file()`
      commit-graph: derive layer info from the passed-in chain

 builtin/commit-graph.c             |   2 +-
 commit-graph.c                     | 398 +++++++++++++++++++------------------
 commit-graph.h                     |  31 ++-
 t/helper/test-read-graph.c         |   9 +
 t/lib-commit-graph.sh              |  82 ++++++--
 t/t4216-log-bloom.sh               |  15 +-
 t/t5318-commit-graph.sh            |  34 ++--
 t/t5324-split-commit-graph.sh      | 120 +++++------
 t/t5328-commit-graph-64bit-time.sh |  10 +-
 9 files changed, 379 insertions(+), 322 deletions(-)

Range-diff versus v3:

 1:  91ed69202cb !  1:  3d7c310a9b1 t: deduplicate `graph_read_expect()` implementations
    @@ Commit message
         Signed-off-by: Patrick Steinhardt <ps@pks.im>
     
      ## t/lib-commit-graph.sh ##
    -@@ t/lib-commit-graph.sh: graph_read_expect() {
    +@@ t/lib-commit-graph.sh: graph_git_behavior() {
    + 	'
    + }
    + 
    +-graph_read_expect() {
    ++# graph_read_expect <commits> [<options>...]
    ++#
    ++# Ensure that the commit graph exists and that it contains the specified number
    ++# of commits. Supported options:
    ++#
    ++#   -C <path>: Read the commit graph from the given repository.
    ++#
    ++#   -c <chunks>: Require the space-separated list of chunks to exist.
    ++#
    ++#   -v <version>: Require the specified generation version.
    ++#
    ++#   -o <options>: Require the space-separated list of options to exist.
    ++graph_read_expect () {
      	OPTIONAL=""
      	NUM_CHUNKS=3
      	DIR="."
 2:  f46c3b6215b !  2:  968d7925f0e t/helper: report number of layers in "read-graph"
    @@ t/helper/test-read-graph.c: static void dump_graph_info(struct commit_graph *gra
      	if (graph->chunk_generation_data_overflow)
     
      ## t/lib-commit-graph.sh ##
    -@@ t/lib-commit-graph.sh: graph_read_expect() {
    +@@ t/lib-commit-graph.sh: graph_git_behavior() {
    + #   -v <version>: Require the specified generation version.
    + #
    + #   -o <options>: Require the space-separated list of options to exist.
    ++#
    ++#   -l <layers>: Require the chained commit graph to have the number of
    ++#                specified layers.
    + graph_read_expect () {
    + 	OPTIONAL=""
    + 	NUM_CHUNKS=3
      	DIR="."
      	GENERATION_VERSION=2
      	OPTIONS=
    @@ t/lib-commit-graph.sh: graph_read_expect() {
      	COMMITS=$1
      	shift
      
    -@@ t/lib-commit-graph.sh: graph_read_expect() {
    +@@ t/lib-commit-graph.sh: graph_read_expect () {
      			shift
      			;;
      		-c)
    @@ t/lib-commit-graph.sh: graph_read_expect() {
      			shift
      			;;
      		-v)
    -@@ t/lib-commit-graph.sh: graph_read_expect() {
    +@@ t/lib-commit-graph.sh: graph_read_expect () {
      			OPTIONS=" $2"
      			shift
      			;;
    @@ t/lib-commit-graph.sh: graph_read_expect() {
      		*)
      			BUG "unknown argument for graph_read_expect: $1"
      			;;
    -@@ t/lib-commit-graph.sh: graph_read_expect() {
    +@@ t/lib-commit-graph.sh: graph_read_expect () {
      	fi
      
      	cat >"$DIR/expect" <<-EOF
 3:  48e0b5ba4a5 =  3:  80741a3f7a2 commit-graph: verify all trailer hashes against the chain file
 4:  9f7c2623a94 =  4:  8642bdd26dd commit-graph: simplify linking commit graph chains
 5:  db00036024d =  5:  96e7cfe26d8 commit-graph: simplify reading a single commit graph
 6:  6d8458dfaad =  6:  f9e6ffd1311 commit-graph: expose function to finalize a commit graph chain
 7:  821ec510540 =  7:  e8f5b83a0e3 commit-graph: decide mergeable and chainable layers by depth
 8:  633b1ab0503 =  8:  5d1122af0f0 commit-graph: introduce common exit for `write_commit_graph_file()`
 9:  ed784dde928 =  9:  0dc51c899c8 commit-graph: derive layer info from the passed-in chain

---
base-commit: 0c2ef2cc2023eab2fe8bc54d542fe4f93314f186
change-id: 20261110-pks-odb-pluggable-commit-graphs-e9dc9674f0ae

