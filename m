Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976393;
	b=IRo8Tgp4T4kJtWKzheK8TZ/Sla5cYkfjUxHty21e2/rP40P9SumNd+E/LxYFSVyOzwsJ
	 BwvopLv1cIkglvS5l3uPySMK/ABi9f9ZPrVz1E5DXIeU5VSb55rjuWVgAhBCOx2koVDmU
	 chN3JcuFxe5OYJ2JVcXtafia7bxhKwTUXmeIf43oSNpzDgy7Awgy7G9Mnil2xg3hvjzbA
	 MVGJxcM58wIv9odUw2GiWM0MaDDmnhzQZTVsQDXd8CCzpVxVmuZBD3xvKf/xLQmwtHfgW
	 tWd0p1TXk6At2RHjy5DT4a79CRYaapdvp6SmLTe/PD+wQTFWHcAR5s8pg/oMHm+2tYw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976393;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 In-Reply-To:References:From:Date:Subject:To:Cc:Message-Id;
	bh=FOizSpOTuvUt+YURVEeqEWi/oIDByfJDKKkVvuimay0=;
	b=cksY0gpvQ8nsw0a4qO8GNA1JPiCh0dCkd6d2LnsI9ASGcKLWwWrcE79qIOn0VpIvSw+a
	 3PKuebbHmeAKr77ZURWlk2QSFsjsJqLNq9wz3mkdvUtfohLDmVBeb0YCSm92v9uMRLul9
	 lQtDYBl+KaUOOrLSSr264caUAGMwUV54w1Gzn0nsmDF1H6dYzc7KP7n4TxFCoRt3Q4Xs1
	 GZiWOOUQgNVTngcl8RSjWuZ7hX6QWnWoMTdT9Fj7Aav0SAir4kmOdpv6GJwWRHcZB7M+j
	 2AxnbpfnC1WamcPH9KqsaNZVo8/+IELN4qiWRWUPd1gszs4KGTuWcf9qeiF/fR2i21g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=hrw+kzMl;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iBNaBesn;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2263E606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:53:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2263E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=hrw+kzMl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=iBNaBesn
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.stl.internal (Postfix) with ESMTP id 735C01D00193
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:53:12 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 16:53:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797976392; x=1798062792; bh=FOizSpOTuv
	Ut+YURVEeqEWi/oIDByfJDKKkVvuimay0=; b=hrw+kzMl6jYtawmgtVqBMQssqz
	xqTg1r8mdvMHAe2S0tWB2wkaJZQlbrk6naHi28ic3RGsQhRSlmUyY3s8+27MTzTb
	zKyakyURDRan++ZyPgHn1+4KFL6vcsnj8robpwJFoI4/VkL2/ALkXb/4eLxS66Xx
	MsQQakHmZPx4jolp69gEglu+WcBoh4MTtJH4qqnxWECT8G1aQ1cZrQ+NWUkpu+b1
	QAQ/YSSNnuJMykDTpDjbAGNyTKnHeTFBPxe3rNryQTjeC0yIIUjy0nhArGqsTPLH
	XGuwIppTgyATWBJWXDyRmONqvje5RwttDe7ksf3zOLXCiGD0A+fdFQnio0Kg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
	:feedback-id:from:from:in-reply-to:in-reply-to:message-id
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797976392; x=
	1798062792; bh=FOizSpOTuvUt+YURVEeqEWi/oIDByfJDKKkVvuimay0=; b=i
	BNaBesnYnqS3G5gnod3FnGdTFDZVWFTbZovKR724yfgsogkizFp/nmfO/9Eaivtw
	xRDVYFVmFP5U4GX8dVM5s6Hpu4gRwe+33mZn+5t3eeLvXNkcOXmoVG+vX7riaQ/d
	UhgFtkWZ3Bx1PC5Pfqk3U8RFweP5Go+vouh+8Lc2WkPsrQZyKf/8bLXVEr+DpnU0
	6B+SIxqcyEb8Fg6oYR9CLkPpEsrUvT2rtgYADNrVGt4Ohufg1JoK8H2vacE0pGEO
	4gbj9gv9jHGyc/befcNy7iRLqMRzuwp7YIHfJQPTnqgbBi4xOJapZLLlJX4grg9Y
	hW/XUNESBfeo2K/iEdlRQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797976392; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:f2jw19f1ZWX7WR+E5QcsPqjw11IQhepxftlG9VHhSrdALVh
	llDiCZ1sATD/lElHJzjkzW/PQzfHcm3KmRTCNzV8l5EPrKCWpXFMMUbl2cb8nH/t
	fa6JxMBel3ri98Bz/JUbnQNJxX5hBjrjJUUSZHQVKNGSCg8QWh0zxuiUN7oUGLd6
	/+mGQKIizNSppl6/A+apsc5ywQdZEjG5SfJSUA2UnDObYbjL2QueT9ZmLl/dh4v6
	HH/uhezPo14TinVl74BYhXq9GpeMCXwZiH+cIoFN3lEnoa1/7OBl3mzYdyUfYMFx
	1A+Mr0EbjG5BMcsdZnTwxw9D99cXpR3J1Ev8QSQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,date,feedback-id,from,in-reply-to,message-id,references,
	subject,to;
Message-Instance: m=1; h=sha256:bNEYSHeauzMoIsN9TVC/snOA6tetqc8JmzCOLJftl+M=:O17BvB2nLOE/mwQwl76kb3h6CjfTAAvfcsraEHyuadM=;
X-ME-Sender: <xms:R_Eqa0oBOItkz1K6izK8DILXueNmyqM0P6i-ldJrSXSoofViuqPmfA>
    <xme:R_Eqa1fcx88LLS7dyANo_dRzi5G6E-NJMafwsQEoYuF5yzf2Ae2hxEXcMwP5vVeqt
    FA6sD_wopysM6fal2DY7-23liLKCvEIcMMHHRK5c0hROPc85u27bmW2>
X-ME-Proxy-Cause: dmFkZTF5xfaIOGf44OZ6J3g8rdlLh1FXtDeUqvu/FWfFBJU4+oNwECp1e6JfjhZQLqgooa
    c4zAUxZruWE7fz1dzGQxGVa/1xFQTAg47PRnRaVHRV8P9dmRwMyWLAI2u8xwEhyZjZq/L4
    +/m8XcKSIZy+9YKngI7GzCMn8Nro9Rtrvd7tItf7GQP0RORXoieg7z2oAtNQjjd55/WsfL
    BDTHqLMxZWeAupToZ//8wjZy8HaXqGB3NRbBY/43MKMpT8xVjVm+N0D5TLgnLy+MO7buVO
    xC18fh8+XoWSZKB2b78t9NClX/yuTlG4jJT+AaBv5fVVq2la2J4akdFBQCRHprePyzYndJ
    SUgZ9GAP4DM15arjGMqnCE7fB6zDEOOpSeJ2zUqtdjTf9mBvzilEMK+lhuGPeHRs7V9SKg
    Wt2dfZauts1DsBRNTLAZsqSQVic9EK5m3zkveuyPlEj8uDQkEY8rt7IIdmPE+MxJqMOMDH
    K1bsBM/57Zl0J/6y8r7InW5O2N45uDGOXmMzvHswCrrUcczkljZ5C+kf9bF5T0l0KCWvJq
    VRglv7QFduk9lW0ol4m/JHIdMiUbjYRU8bJSvr16xrD3eP+EE1OW3vOmP7KTAn/7kxluW2
    +vRepAU3PqNQdJIw8E4qfiRcpxCDKXVLxBtXeID6MxWMvV2G1U5jYHBHJnNg
X-ME-Proxy: <xmx:R_Eqa4_JkBA2cXM03zJy-JLXC9xCa6SnC0NYaqjHpCHUcRQrVlK4JA>
    <xmx:R_Eqa6tpeWnsNy7Gs_uOH3mHuUculUpsYm_8SGFmBXYCoiNzrVJrTQ>
    <xmx:R_Eqa0ouhNnrqGqYZQcurZJ3nL8dqzPY-Wa_JOMZZSJ2ylhnFiOENQ>
    <xmx:R_Eqa2ovzhe_udhZDsAR-QBymNALJWZnrzLPRki6OyqWmDavSzscwQ>
    <xmx:SPEqa9ckUzT9hHdr60rngiteeBqIa2MKyc42vOXbWwjbqqujB78H9Css>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 8DDA51FC0092; Tue, 22 Dec 2026 16:53:11 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
From: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Date: Tue, 22 Dec 2026 13:51:30 -0800
Subject: [PATCH v3 0/3] run auto maintenance in git-gui
To: git@vger.kernel.org
Cc: Johannes Sixt <j6t@kdbg.org>,
    Junio C Hamano <gitster@pobox.com>,
    Birger Skogeng Pedersen <birger.sp@gmail.com>,
    Pratyush Yadav <me@yadavpratyush.com>,
    Marc Branchaud <marcnarc@xiplink.com>,
    Patrick Steinhardt <ps@pks.im>,
    Derrick Stolee <stolee@gmail.com>
Message-Id: <20261222215311.8DDA51FC0092@mailuser.stl.internal>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list

Replace git-gui's "loose objects" prompt with automatic maintenance after
each commit, as `git commit` does.

Patches 1-2 touch only git-gui/. Patch 3 updates Documentation/ and is
only accurate once the git-gui changes are in git.git.

Changes since v2:
 - Does not set --detach flag, to preserve git compatibility.
 - Refactors prepare_auto_maintenance per review discussion.

Wolfgang Faust (3):
  git-gui: run auto maintenance on commit
  git-gui: remove hint_gc dialog
  doc: document gui.GCWarning behavior change

 Documentation/config/gui.adoc | 11 ++++++++---
 git-gui/git-gui.sh            |  3 ---
 git-gui/lib/commit.tcl        | 31 +++++++++++++++++++++++++++++++
 git-gui/lib/database.tcl      | 26 --------------------------
 4 files changed, 39 insertions(+), 32 deletions(-)

Range-diff against v2:
1:  ced1390a46 ! 1:  cced8d73a8 git-gui: run auto maintenance on commit
    @@ git-gui/lib/commit.tcl: A good commit message has the following format:
     +	# Mirror prepare_auto_maintenance() in run-command.c
     +	if {[info exists repo_config(maintenance.auto)]} {
     +		if {[is_config_false maintenance.auto]} {
    -+			return [list]
    ++			return {}
     +		}
     +	} elseif {[info exists repo_config(gc.auto)]} {
    -+		if {![catch {git config --type=int --get gc.auto} threshold]
    ++		if {[regexp {^([+-]?[0-9]+)[kKmMgG]?$} $repo_config(gc.auto) _ threshold]
     +			&& $threshold <= 0} {
    -+			return [list]
    ++			return {}
     +		}
     +	}
     +
    -+	return [list $::_git maintenance run --auto --quiet --detach]
    ++	return [list $::_git maintenance run --auto --quiet]
     +}
     +
      proc commit_committree {fd_wt curHEAD msg_p} {
2:  ae940dadce = 2:  a12d38dd6a git-gui: remove hint_gc dialog
3:  c8b164639c = 3:  eeb3253037 doc: document gui.GCWarning behavior change
-- 
2.43.0

