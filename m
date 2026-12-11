Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025838;
	b=ZcViZ4DCoBf9H5oWfjwCM5deM5Ok2Fnv3HK9coTRFTOWvvxUVh+E7AuFJ64wIdFJ+Mew
	 /MoxBwDk4eGRgX04Z6fLyNFQIqLyq4q19iXRipQAOQjkFpuT7bSJrb3fSMbsHBKN41SVa
	 Q8OV2f9wlas7R72bmc9GwSmRJdai3MmDOBcvICI9MRWAxclblfqdZXSEZVjJbea7eGlrj
	 vNDMZnPE6DLru0b/O40jYSlC/6ECn6Al2mHXGXl0SZKzHQSBcxQFxMAq1TQpKST56KIMB
	 JqWACHNCRQ/qMgj2QXBfHHhiYyEeCHx5uJ50+zpYTiG/o2ySt3VinfeqyzyGr2z3vlA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025838;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Cc:Message-Id:In-Reply-To:References:
	 Subject:Content-Type:Content-Transfer-Encoding;
	bh=hng2MrHqJpONwoVIWmmcV0/b4F6RaG0rnWqNuiAQ2P4=;
	b=WyKblskOJrvfXZVwsXU6YfQJlCMQy2eiIIuuyz3JIPB8oMMG4XZLWPAJFDWgXnPp9vBJ
	 inoWBxnMVSp21NgXDlRU784/tcokFhTwJMg3QF2SxPNA/4lpwCUC4lWXqiyBf0jfWccsX
	 0fZpwNuDqRLbZHqjffS+Z5qEfKa5/ISjVii/FC+m1yuC2Z+qvICDBFkEZgEAdc2dgeFcj
	 QIJ2ZiHUu0umzkHBxlF8a3ecwnEn/GbF9Xb3oODCZ1+R+s73vtA6JsS0pqSvDYCbv9GSn
	 8i8hxnxa5QjZjcQKTDp9W+HE7uLnH4lYZyyE38UMqeg9XuV+FNte9GH2+SlqZIfbARA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Erfw2itF;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KGLpanue;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 4CEEA606A335
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 21:50:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 4CEEA606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Erfw2itF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KGLpanue
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.phl.internal (Postfix) with ESMTP id 7B7A6EC01B1
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 16:50:37 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Fri, 11 Dec 2026 16:50:37 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797025836; x=1797112236; bh=hng2MrHqJp
	ONwoVIWmmcV0/b4F6RaG0rnWqNuiAQ2P4=; b=Erfw2itFyAblbzigz0WZN+IY4h
	M0re7z6v3mC200VaNUUsPnexHDzIgGzpo4rrAwyEMh4eEwB9u5yHpisJ3pqjhOwv
	IjxFjOwPP3en1E10ce/ej/noMaaqFD9L7gQ+AP+bpC3psmk3pbAx/1uz93K+G4ZM
	tLMjIlY8HkMwyhhNEzUSg6ViPljR22BS/PlLwMMyosYfAQ8yPrGewR+RqnzAHL4A
	HnZATyJSF1a4Wb3EpJ26CFAe8WuBMS6RNwGm+mlmYwogfhYqUbm+jAmOefvnwzI6
	c1adECvMmnK6FXUbkvJYgrgmptZ9WUke/TjC/3AI4ik1gZxJ2WSu2m5507Zg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797025836; x=
	1797112236; bh=hng2MrHqJpONwoVIWmmcV0/b4F6RaG0rnWqNuiAQ2P4=; b=K
	GLpanueNFDTxzhJvqcWLvGkS/xjCSqWWMpel3pDsgyQYV1nm/6r1TGSLJW3ZSUUe
	XngVqk++9HLNLyubcR3PDOcf+44BQXKL3LOig6ddEeScNrPOU1/8oPHKKha3XAQL
	6eiw7ue600hpJ1/wY9JAbiZizIW8t3uM1EGgnl8iy/R0cEekEtyg7x5Xhefdgu3g
	AoO3/44LE2HKOHQCU58UVpPH/CnZhcdgvpiPlqmvIlNxgpOCsUYhttPVuNNt22Rk
	TbCAqiIL36HzLOQBaIHwo1aIIhAPjuyb8eUoNlFm9/tkA6y7hxXB548vpnMqLFEC
	maCR+XP7NwQgI4hyqghiw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797025836; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:PeAy+N6XUXDVTLf5usCHvlVjpgAJ0+dyJZ+Q0pMjSXgmWD0
	YDrt/CimzeuhYq3jf60GIaUbseHi/mAj7tPurbh8DRR4JUJfGEb+7lnBYYa/0ISI
	umQtmEwrP6L221OQPHOD8beKJDeEzs9e3TDJEmDk5HyOyWeqIL+xWr/EHUu/WNef
	O1VV+aV1ALJ2dzE/3mL3lK4rCHJHOa9a/0qHe4JdDG0e42vizu/lcUIUBXNa3xmY
	bIeKtiAjaNrP1f52dAnjoB+Pi9diBqRCw+Jmc4xgXzlKcRCDUT92L+eGESYvqrH3
	011mfj/xT0AF6Vsv/GUCww389/7wTZsdfiwkbiQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:SUPTNpi7XhNQdwOvsVKUs/7ZvRB6aiPrGlkk39cPFyk=:X+FTSaOUjtMDPRImfauhkAKP5wTVzUgsY6tDFAbyKXY=;
X-ME-Sender: <xms:LHAcazBAkrXyWSQwhkxQBem4L0X_KL2Ev0eDC_697qBPn-UbSuApJA>
    <xme:LHAca0VIv1xh3lt9WN0nTHQ0wZrklH1g9OKOn5agJKr4rkr14V_ZHNHYthA3qg1Bh
    Hxm23kryFjNWNzFbMQ7briphq2ux7FECE1odt7AtxyKX4Cl2_lmF4I>
X-ME-Proxy-Cause: dmFkZTEuZLynZjAqExFR9emsxOojrNprL35SfOJ97VdO97iPv32dEEYQZOJw7T2bLHZZcU
    uVg4RxYO+5571sQrCW0aJDtBUHYcNrbe5VhcG6G+QOz9VzAmWrWQh512YVKXt/k+m+TwpG
    ClnibgY+UWX5Zwcl49RrNBZn7rWkGGPMHdU5OSHPysyHXbENod0f8JaHZkY0gfSK3IDYt/
    kKxLU2IFg+6EbeV1PZ/k1v7y9AQDPLBh3TUhbZnjSEdwB8zAFgSt+SG/R3tP0TsW1QYjfn
    E4p2WZnlW1b1d/9S0gjuZjjZgP2uotbbONChhk/FtmBN3D/e+o39lCe/gf1EiZyCpHZVnj
    I7NU5WW2CdlUhaBt8O04MLQT/CxET46pATS8hYc2Rb8T08LQe9PyJpPrEsj0iT0QR2s+60
    UDTd6MKVYZ/2ILzreXL8xdLgeHm+DJAuUExG1U6Rju9sw3eUasIgW5/wUht0+UDaUzlQDC
    /OCGZmaKg1m49183g5/NyXGePGqYO9Fu22NxLmsbnoVcRSj/mS2ya8nheI7ahVxv2xvVgH
    VzbPc8ssYHkZIedQC4X35KfHnV8dvouGet0ee5cYlphw4c1S87e7mIoIoZj6xwZolt3C2W
    7gUR9Vp5dRiofAqUg0fqHHZJ5Xj9ITxFwxI6Oq3PtSi+YeAN+LcXLe37zjTg
X-ME-Proxy: <xmx:LHAca-uS-mSXmbkGO04UCUfohkGbdnytufFeZ2jyLBkuuwB3UrwB-A>
    <xmx:LHAca8wfQT1WjXkvzMSpJh1FeBeYGdolR2MECtfjydWmjuwg4llxyQ>
    <xmx:LHAcaxCh0TUZBcd9sgGNTq7fUVQSWIYY6qH-AYVf_8bO4lNRYX5fvw>
    <xmx:LHAca6cS5ipekKZpU7ePF72vy6UXjoXMfjONyzhfzJJMqbaBMzvfuA>
    <xmx:LHAca0ZHOl2BD_yrD3IlfyY4T-wkD1JKWYWcP26aSUNgrLjHgvZDwUO9>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 932451FC0092; Fri, 11 Dec 2026 16:50:36 -0500 (EST)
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
Date: Fri, 11 Dec 2026 13:50:35 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Cc: "Johannes Sixt" <j6t@kdbg.org>, "Junio C Hamano" <gitster@pobox.com>,
 "Birger Skogeng Pedersen" <birger.sp@gmail.com>,
 "Pratyush Yadav" <me@yadavpratyush.com>,
 "Marc Branchaud" <marcnarc@xiplink.com>
Message-Id: <5dcabeec-52d3-4ae0-becb-b719a5db42db@slotsi03m44>
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
Subject: [PATCH v2 2/3] git-gui: remove hint_gc dialog
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

Now that git-gui runs auto maintenance on commit, large piles of loose
objects are no longer a concern so we don't need to bother the user
about them.

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
 git-gui/git-gui.sh       |  3 ---
 git-gui/lib/database.tcl | 26 --------------------------
 2 files changed, 29 deletions(-)

diff --git a/git-gui/git-gui.sh b/git-gui/git-gui.sh
index 15dd2b3a84..7013668dbb 100755
--- a/git-gui/git-gui.sh
+++ b/git-gui/git-gui.sh
@@ -4010,9 +4010,6 @@ after 1 {
 		$ui_comm configure -state disabled -background gray
 	}
 }
-if {[is_enabled multicommit] && ![is_config_false gui.gcwarning]} {
-	after 1000 hint_gc
-}
 if {[is_enabled retcode]} {
 	bind . <Destroy> {+terminate_me %W}
 }
diff --git a/git-gui/lib/database.tcl b/git-gui/lib/database.tcl
index 78732d8651..9b4cc98df5 100644
--- a/git-gui/lib/database.tcl
+++ b/git-gui/lib/database.tcl
@@ -86,29 +86,3 @@ proc do_fsck_objects {} {
 	lappend cmd --strict
 	console::exec $w $cmd
 }
-
-proc hint_gc {} {
-	set ndirs 1
-	set limit 8
-	if {[is_Windows]} {
-		set ndirs 4
-		set limit 1
-	}
-
-	set count [llength [glob \
-		-nocomplain \
-		-- \
-		[gitdir objects 4\[0-[expr {$ndirs-1}]\]/*]]]
-
-	if {$count >= $limit * $ndirs} {
-		set objects_current [expr {$count * 256/$ndirs}]
-		if {[ask_popup \
-			[mc "This repository currently has approximately %i loose objects.
-
-To maintain optimal performance it is strongly recommended that you compress the database.
-
-Compress the database now?" $objects_current]] eq yes} {
-			do_gc
-		}
-	}
-}
-- 
2.52.0

