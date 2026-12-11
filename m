Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025813;
	b=vS9Kg9Mj4jDvd+/Ewxv/4BnzQWMTHR0pipFtEw8Po4IovkU4hDhK2Pdoc6tLQIoX5I4p
	 2AR0iOnXyKhd9KVXu/m4eRPHGM2pECEuNOiDfhZyA91tufg1u6sglQb4QUIQgU1nL6KDK
	 Q9RTk6bb32KsmGXYsV8D0v36s1NQ4ysqLTnK1nEyuEFsKGwfiiItMdvR8riQeNyuJ4yVR
	 xLZpP1av7CPNCtP297CAkoJs6xPVenM3XU6AqRMBUjBFXHmNh+PcUobhvUqAic+3UQ4FA
	 Mqaf5WeRVpsw49/oZvlCHjrv9DONZWUmLIV6PRjgcYA1r+fe+GwydbqqBkjUHAoHnXw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025813;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=+ThJ4ea2XzCg7Gu3FnorSKZjLf6sGf1YMV+jNDw8hL8=;
	b=MLRUPZ7xX+gM6zLjml2yqqC+WKRwTCo2GfDNphk13rQW3AD8dP+Ae3xTYBepLnLeLaV8
	 FHbNsjdBDm5/ZuvewT0p7MY+yybANpPcyquNPrnDAfP99nwOWmx26Xo5dnPLaY7wZX2iA
	 AzCZvVNxbeN2cnzICcBRJgxADULPHvHZjzW0tL2aHCGNkAzk/9Cz6HKXTnmPMGSDOnpDe
	 HuAhG98yZUEB1ze7dTYU/90yANP63qPCEZbfxVL/hWA58efwHOQfgFcatYPzcuc7Ib3hD
	 14RI0XSWO4ONjPq3PPbX6dR4ruymOiqlNX35yCGV3EdBaScpJkLihTxxfJBKQv7UKFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b="GwEC5l8/";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ol5FzCfz;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 06A2C606A31D
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 21:50:12 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 06A2C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=GwEC5l8/;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=ol5FzCfz
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.phl.internal (Postfix) with ESMTP id 2BA5AEC01AA
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:50:12 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 16:50:12 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797025811; x=1797112211; bh=+ThJ4ea2Xz
	Cg7Gu3FnorSKZjLf6sGf1YMV+jNDw8hL8=; b=GwEC5l8/jlhF+pzKwTWbmFxmmM
	h+kT1KXyEMT6wQWtFmb8bzxnwm3SiwXJpDWXroLsgqJXhcjyx/9KyyA2qbuxALHF
	Wbaf/gZeNoGFPndDc/4BQGBNqpkVnuZ9CGz0Ld/vrEowkyzELIqlUYf029nUPPTZ
	9RyvBvoMV+GXrMCEHr92k/0DEzVzeEnfXpk98qe28wEQWBtJYOuHP676qNJPhxYe
	BGvMepc3K4Cr8yR95MOwFMJGRcY7Cb0ZcQK0JK+tAcIsVuvc2lUuoc9LsEc7Sdqz
	puSKlfy+SqvcNor0+nBUYsNEUQ45nRfugBlS+KMUr1Qw+kLodZVzqmE62HyQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797025811; x=
	1797112211; bh=+ThJ4ea2XzCg7Gu3FnorSKZjLf6sGf1YMV+jNDw8hL8=; b=o
	l5FzCfz4PWR5viuYQ1EFQ/IIB6sWdGkREvfl6Gen+V28DWhQvTnHhm0NHE4Yv+LM
	T6/FH9DdfYhB72+WBGF6N0TxE2J/W3MpQSYCplRUpgf/6mHxOzW65QD4wpRD/BPp
	AVbYBQZIriMxbhdGMgAVe/2A4EI+5Xiex55G1ZbAi0VjCE09haMhwra18rXx0nN7
	rwaN18n2lg8FnE6q9cvXJ56Smm21HzwjjS+ey6Q4cAKB/b8Ws5+zozvE4+YpPgWC
	LDvPY9wM7Tl0Y1dXkZX4T5VM19q17ACLzbizWYTtJ5mr4+lE0H2c6DgSBDUNpCNw
	1e2isqenQZsKlIa64MPXQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797025811; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jlKh3loofwXlGMoZ8Dzzl3kiNc9gYseLSlIkwC9aCBVJOJe
	L87Yi47StYogkXrta37qiCw3xX94gmqrJBt2MBm914bPWXWXDwrbE4zqduhFEuoA
	gg2WaH/NxPfGIA2TmeQPUStllJRs5Xjpi2OCNIa2VyHqyyFTnfac2E73lreAPfjQ
	j/MJo5SGOXR91LE3Ysq+gpJ88rO0fr44OslMj3Iz2uJM8g590SrHjC4GdvN2MxqN
	FX9FTY9ee30DWBsuALFOpNwq+7///IWFnWrTWaq9mdZd32ePgkxMYkr1qZlPkMiB
	i5SqScQWhc3m3bjT64cz1W3qdqOFupgcjosVzbA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:VX3Xw75+3cU4AQ3jGwZhuXajRZ8VcSMSpoHOBa6APO0=:8mSjKhbYmTv/JWIn8Y/l/jJwMln/wEwxFHOqaWXwfJc=;
X-ME-Sender: <xms:E3Aca_jvArbgAWtUkoIH612upzRljG7jOq6D1RXqV0-nAe7ZPch4zQ>
    <xme:E3Aca23QB0ebOxICmUgYJII_mxCOIRIcJir3HysJsVoZ42vRZIXOYnnvCLcet7YCX
    urr-7fOd18EIy5Zcp4PCGlQMp-b-sdMAYPayZ53XW3JyBnoX55jbnO8>
X-ME-Proxy-Cause: dmFkZTFDmNt89WNyVCwpSKsbqpE1hSv0DUrKP3P97q9wt6/1BUmPA2UwelTQ03/vQXsgO5
    JvPyZ/MlLZwxigMhZZACWaN4olP1sbsxvHewqqfxoy7PEwfnEFA23BFqfCLYa7qWXuFOxr
    SFuwGNQack7kgs/EkbK5/dOVW/J4RESVtROvWYhsDhOrvKysYV0nzGzwwFihDfbOp8WfRD
    FlOh6XzBhPq5zey4nYZ6ukA7Qt/GLM8jUXW5fxBFe/5BxnX1dqqZyIdKqOB4DrjBLjI5u+
    6yBFow8szMaHFROzS1WgxDmT4iu/nWrMANHctnCgWshWQGiDxX/CoAwfvsO6h4ZHg0QvaC
    abGIIQog8LyV+qlzMq1K5qhGVx/u2xKAFmhFLLnvBSURoft+I2bsiysaInvKOsrffeGJ4i
    zSEvSmebDSrQm528uvpJoDqTkxDqx4Z0UXecjYTpVrrXC+d+QlRyivQDjvzQxDC7HBQkTi
    WUjL8VURH63uDYFk0kWHGrNoZqyX9d/+JOLSPSbCiorssyMklzZQinbdwt98CImaaos7rv
    N8wvU4aUxC0/nu3mtJpI4q4v09qINKt+DBe6flXm+XkFoAIZAfkdbUlWdzisfoMOS1hLDn
    BX4ajVZLVQ+IMGJuh0KfzBVjghRY529LeZQkxx5e+XUOg8YHkXJZGPUN2LTw
X-ME-Proxy: <xmx:E3Aca53TV6ia9WMVSZfhHIkT19RWZjdFL9Ksv2AibTIDk3Xu5bgGVA>
    <xmx:E3Aca6FFKUWkR297GrNuxkysjYX5qwggMuJ1S-yuwR7LzzMF6M5q2g>
    <xmx:E3Acawjay31uk67LgoM6Ozkiklebkrr6lGwxwb40fjCcr7fQmpCsZA>
    <xmx:E3Aca1ADx4WsH3DiQU7KFlNk-B5oPydg_S7YMcI36KXsnrrm1joUqw>
    <xmx:E3Aca90E0UW9nUjkQVr-E1HR5Jib-298NYSHsLL-v9LAgm-aDCdGjP2a>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id DE7361FC0092; Fri, 11 Dec 2026 16:50:10 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Fri, 11 Dec 2026 13:50:10 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Cc: "Johannes Sixt" <j6t@kdbg.org>, "Junio C Hamano" <gitster@pobox.com>,
 "Birger Skogeng Pedersen" <birger.sp@gmail.com>,
 "Pratyush Yadav" <me@yadavpratyush.com>,
 "Marc Branchaud" <marcnarc@xiplink.com>, "Patrick Steinhardt" <ps@pks.im>,
 "Derrick Stolee" <stolee@gmail.com>
Message-Id: <e9382edc-4217-423b-b0ed-a3a9235459ce@slotsi03m44>
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
Subject: [PATCH v2 1/3] git-gui: run auto maintenance on commit
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

This implements the same behavior as seen in builtin/commit.c:
run auto maintenance between rerere and the post-commit hook.

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
 git-gui/lib/commit.tcl | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/git-gui/lib/commit.tcl b/git-gui/lib/commit.tcl
index 89eb8c7b73..2fb39e5996 100644
--- a/git-gui/lib/commit.tcl
+++ b/git-gui/lib/commit.tcl
@@ -362,6 +362,24 @@ A good commit message has the following format:
 		[list commit_committree $fd_wt $curHEAD $msg_p]
 }
 
+proc prepare_auto_maintenance {} {
+	global repo_config
+
+	# Mirror prepare_auto_maintenance() in run-command.c
+	if {[info exists repo_config(maintenance.auto)]} {
+		if {[is_config_false maintenance.auto]} {
+			return [list]
+		}
+	} elseif {[info exists repo_config(gc.auto)]} {
+		if {![catch {git config --type=int --get gc.auto} threshold]
+			&& $threshold <= 0} {
+			return [list]
+		}
+	}
+
+	return [list $::_git maintenance run --auto --quiet --detach]
+}
+
 proc commit_committree {fd_wt curHEAD msg_p} {
 	global HEAD PARENT MERGE_HEAD commit_type commit_author
 	global current_branch
@@ -477,6 +495,19 @@ A rescan will be automatically started now.
 		catch {git rerere}
 	}
 
+	# -- Run auto maintenance (e.g. garbage collection).
+	#
+	#    gui.gcwarning=false used to suppress a dialog prompting the user to
+	#    do_gc, so we take it as a sign that the user does not want git-gui
+	#    cleaning their repository.
+	#
+	if {![is_config_false gui.gcwarning]} {
+		set maint [prepare_auto_maintenance]
+		if {$maint ne {}} {
+			catch {safe_exec_bg $maint}
+		}
+	}
+
 	# -- Run the post-commit hook.
 	#
 	set fd_ph [githook_read post-commit]
-- 
2.52.0

