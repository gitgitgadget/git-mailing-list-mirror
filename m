Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976399;
	b=ao2A5qkjhQ0BdZPLOt/HUPvgOc91QzYg0IG6aWGjruQhbbem3DeqROFqHshc8/riTcYY
	 EOqhHtXWNlawwP6UHX7YeD71YgSiDB/Y0O6P08w4iwYPgw5z2MGktimaaz8Mhj3JQi58c
	 IFEP6h7wflUgYYPTWzg5OvzXZVhUEV+3cJV07SUPm+w71asuNcXVcL9RLJyxv7vMJa6KD
	 ZaGq8artUQPEwqnYIbzuPhSEc+hRh2vZI75Z2IF7VVqUpcrjSNzPUsetEPSnuqXRrRPjX
	 SnG++rDOKwBMJZ9YVE0IunQ4xIlsLv61OXjfjRlYxEnOK7UGEwO5zSnKlgCPDrDv7lw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976399;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 In-Reply-To:References:From:Date:Subject:To:Cc:Message-Id;
	bh=4qvH+LTCGDl3vUmcnz+dk7lD4q9Omy7Df/zrtfh15c0=;
	b=VRsfbiwZcNzDXOEI5tiqPg5XdaQ1Vx4t5N14dxM2zWFocL6or54r5V3ZptB0svqMk6ON
	 9w3LBttWHMnVsd6TfZ8ahamtDvZV2byRM56q9+dLfYaT6ZqERx6MsZpmdRHjrprMBehX1
	 DvYlBNOzk0VDqaX/tybPT+gJaeVs9HkkrBr28IhA1XNQ4qvDgIvxrk5kwdxO4Xg8jTxXd
	 4TESgrydk6X0dQy7fBoYG54hnPQRYXavG71Nn/PxSGK0MliqW+odGFbiFQtugot7niw0/
	 OC2xkR2Za1Mw7YTTGqI1CCCSfspTOp+6kMjIEngalHd+EvBs0Aor0EUT4M7/CUjOz9g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Rzu+Yiup;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sUgw7QdV;
	arc=none smtp.remote-ip=202.12.124.159
Received: from fhigh-b8-smtp.messagingengine.com (fhigh-b8-smtp.messagingengine.com [202.12.124.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0B4D7606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:53:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0B4D7606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Rzu+Yiup;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sUgw7QdV
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 612657A015F
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:53:18 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 16:53:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797976398; x=1798062798; bh=4qvH+LTCGD
	l3vUmcnz+dk7lD4q9Omy7Df/zrtfh15c0=; b=Rzu+YiupuGKgLlhjY3ZlL45YPD
	E0Uo5li/YcNrvXq68sIRj7GJANvly/HC8DZ0p7DJ8YkrstGvzDdAUI27VfPl/TRC
	8wQFEADPPJmkLK6DhgqaF1I+80PtBAzR+Ws6C5FpEvfUVAUmVjFNG++tseGxhtoH
	IgVI3B7C/Efv1xVyRTJyIX2sLGcF7Xr5kgB1PauQu+2UefoBp/eCu1ezz90baWun
	O6N5IbKBQw4I9rIYvzpW2ztX1SlXaherrFqf/9JE6iT/ruuORvx3dn7rC43DSln7
	ModP7GYvw9FLwNSMfOXxvlOgh+XUkm5Y2cTYUM2WqNAK34Rwes3DiykvPERQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
	:feedback-id:from:from:in-reply-to:in-reply-to:message-id
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797976398; x=
	1798062798; bh=4qvH+LTCGDl3vUmcnz+dk7lD4q9Omy7Df/zrtfh15c0=; b=s
	Ugw7QdV7OnDf+x1jojiPNhi6YXtgWSL+I42mLuSMJfHwnz7W/4/rkQ2+Ak3ez4IO
	sZgGWnuYJa+cH5BqVfd6tJn5lBzzV1PBuiKFDUz94vHqdDESx2yld1EdEgpd3L4O
	lTTr0k6Z1ejWtIpq0UE1O8pVQqYFKCGXzn4jdB9iigENN9Oxm4/TdeXezGhfoImz
	QyEUe5gylNivtEclw/sTEaMccW5rP51k12TiPUfcu/l8XEWMRHrso/eWEGvZCAXJ
	ylJi/n2K5/W5ivXkgFEtEd+2hYo3PTrHfuQumNETxARe9SjP/1U35fwyli8T2YTI
	Ld7pAS4bke+O1ur2PfEtw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797976398; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:coh0AtIstCz12UDsWPQJ3Fg8+rFtFtxomcm37DRlSTIggEY
	nD/5nbKJ9M8Uxm/VezBeIQNV2iJGtySwgwCYYcEYFV7AkIf4Zq4EdwUKFAgu7lGD
	izRP/wP4frgf5U7Q4ebtvotsJKrgUQRiZPofoDFTw86ORkxpo+9bk+gwNc2No9ab
	2sigZp6B6e+4e4XNqqFTb2ZddUrPmcFdYq3VEcFsrQCrEQiSRxOHEv39A9WmaQ/t
	sA+JBeWuZDirn6Qxl4hqyK40cl2Ih/rjJJQ8qT8Iiyr36WU9YWUwdbhNmmnglqVu
	2aENUe9nC/U9gS78n+sYvo9TWEHN2dwWE11ElWQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,date,feedback-id,from,in-reply-to,message-id,references,
	subject,to;
Message-Instance: m=1; h=sha256:d4LbhJ7Ua5hYuKYgFmmDND2dgPYTq5v14cb0HHOteFk=:Y1LXoQcU+778U5Ur0+ilafVF2n6BjjXbCK8Na61PIRc=;
X-ME-Sender: <xms:TvEqa-OhyoxKIgUTCgDJW51c9AS668s-0H_OopRMW4uuM6jOqa4NMw>
    <xme:TvEqa3yzi_JolZ_rAwOW8Dxrqm9bN5TxBFMjwGj5crHnjeaP24S_UfOZnhPLJPHwO
    VN8SEY-OJ5PbQs3NvoOC4NVQ5SUj-2x3u9juENn0wfxX0fml3XAYPSP>
X-ME-Proxy-Cause: dmFkZTGJPT+6Mt4W/XPxM1ZnNfcJ/3Sa9WyQ/WL5DLka7YXJwdEQ+D7Df3He7QvIy3BSj4
    Dj4dLYa84j7DrvtD39zkA3h5CUbhNuxezebJl0wVI3GqmhBhoMeFrKrS3mwAkvRk49GMrs
    4qrIV3VlFik8mLw0yw+KNB0y+btOzGVo7sP3iqke/vMP6LAQCc4KBaJByX6AcDvzBK5vLK
    vjfWpDVgt051XY4ya5A8XXVyOkTqk7A4Y2ctXoGZIlcGf4GJKjEh8gru6P3trYFBkFNFkU
    zJBxI9iVrs+XmKSrcup6Ta9LqGhBeuIIeYci/rXMYGCXsyuqjwcvhX9sGIoheBhgx/zGaH
    o7vfgO/6QyM6Osuq79PsH2kxMP+PrQPCMrTnGHCwkeSeDKF7lpPfPq2uvgbkI/m0ZOcmr9
    og6uU4YpljRfmPJZm/3grpzQB0Niv0TvfQjHQGzOQsAchXY7PuL8BLymdbrKodpnyjU0y5
    HyQoN9IiS2ztUe344/4G5mg8928Et/3hefwjGROBlvZOozUaLGeEbizd4TeC4cJM0+LA95
    +y3YEBy6ufQXwRFBehV5bVnM/B3x8gz6vD4C17EfsHSl1uZKdaYtYotWcOyY62V2bWloMH
    Do2HRtItt/lsCMDLvk+VBlfzYACpXCoA/tB2bu2xgr2yUdNff9m3wk9zXxSg
X-ME-Proxy: <xmx:TvEqa3i_TK-Mj-HcCdJmo1w_L28HQ-oGJ9XH80udqTvYSYsqN8jObw>
    <xmx:TvEqa-BzPJ9hEbKRDibqD9VF3P6tS3WpPGP03q7mJBpNTHAp6FszvA>
    <xmx:TvEqa9skl1evqfl_LgpW1JdEat4T3AupYJpTmJhMWME67UkcS07OCA>
    <xmx:TvEqaydxE9vluMm32q_dySBdr_JdSbDB-kITLHCrfMdvpL7FPibgeQ>
    <xmx:TvEqa4RZveONl33UUGaOjMZtKmBsZdOLlI9kb0M7JpSwrowOupodzNRg>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id F1A061FC0092; Tue, 22 Dec 2026 16:53:17 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
From: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Date: Fri, 11 Dec 2026 01:49:17 -0800
Subject: [PATCH v3 1/3] git-gui: run auto maintenance on commit
To: git@vger.kernel.org
Cc: Johannes Sixt <j6t@kdbg.org>,
    Junio C Hamano <gitster@pobox.com>,
    Birger Skogeng Pedersen <birger.sp@gmail.com>,
    Pratyush Yadav <me@yadavpratyush.com>,
    Marc Branchaud <marcnarc@xiplink.com>,
    Patrick Steinhardt <ps@pks.im>,
    Derrick Stolee <stolee@gmail.com>
Message-Id: <20261222215317.F1A061FC0092@mailuser.stl.internal>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list

This implements the same behavior as seen in builtin/commit.c:
run auto maintenance between rerere and the post-commit hook.

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
 git-gui/lib/commit.tcl | 31 +++++++++++++++++++++++++++++++
 1 file changed, 31 insertions(+)

diff --git a/git-gui/lib/commit.tcl b/git-gui/lib/commit.tcl
index 89eb8c7b73..15ad7a7c29 100644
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
+			return {}
+		}
+	} elseif {[info exists repo_config(gc.auto)]} {
+		if {[regexp {^([+-]?[0-9]+)[kKmMgG]?$} $repo_config(gc.auto) _ threshold]
+			&& $threshold <= 0} {
+			return {}
+		}
+	}
+
+	return [list $::_git maintenance run --auto --quiet]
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
2.43.0

