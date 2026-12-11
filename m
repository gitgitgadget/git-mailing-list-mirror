Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976403;
	b=FKbUqkGhGUkLLFSOF+0muTOLQycNmXjL1mOZHDEOfurTIc5N9K5QugcUklbU0JBiMukl
	 cWVoysydPNwSQapdzFstQz+g4CAA/LWXwfXRk59IOMWbJDApaBOhVdZEbrGzpm0N0Q3+r
	 N3L/2qI3f/dsrru+EhmjGPY2LKJtYNZlvNqanHa0uSR66TmhtASXrgUHXneVMYMgkGRIu
	 hlU4pwoHUKhRPXcJ6QQKf05bGN+Rb7DdJULCu2agepdesRxdyuGf434yBCj8gBi4Msgr6
	 VugokOfdkuKzVy1IlEIaG0yWLdUHs3PB+vADLErv9AZsSEgxztvbIqwOxUJtO/CuWoQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976403;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 In-Reply-To:References:From:Date:Subject:To:Cc:Message-Id;
	bh=2VncZ8ja1u6tuUroXpMEFXghKKJTz2PvM+AED2VixdU=;
	b=gEmPu/tEjkyoEF2I47CKIDVW/54Bfl1XBna+pWpaTbFqX5BnmZx1An34TkUOYUgAyUuq
	 m4zB6+rBP17e14MrWc2mdRjf2knVqiDqF/3gIV0lRxmsb+atuh/1MF4ZuVYRVD7Nxqt0/
	 Asm08vEFxl0kDvvQaJqe10W5nrD83lOMLbzlogocq7xtH41T5mNWUTROa++URFo1mmYrY
	 EJJepsx0xkbu8o+106uekqfZZPrl30QzSNR0zMf11QPfwQ4ZHSAzvCeuX/FSG9HxNAf1B
	 VY9F3499N9W0VcqcpYWP9I1xFZ1aeVpP6nYsw/7tBpN40dSdryFzoqxnQmnFsI382HQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=TmSTcfSd;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cv617jwi;
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 55664606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:53:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 55664606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=TmSTcfSd;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=cv617jwi
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.stl.internal (Postfix) with ESMTP id C398E1D00169
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:53:22 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 16:53:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797976402; x=1798062802; bh=2VncZ8ja1u
	6tuUroXpMEFXghKKJTz2PvM+AED2VixdU=; b=TmSTcfSdcS3ikBW20jU1fxnKOg
	73Dvvnb0mgO1F3RcSYVm76V26j4nV4G/sutQgBKVNRkkhf01nPSRhRzjyGMeSxBV
	jxwRfMNzUpD7Od/cAZIkkGaMTZ35m8L0tnJdw856qCS9GQNZ5CEitOwLbVUgobfL
	ecP1iuXNVFo1LhlC2SKz3PiGx5wS7Fn0/Ez5a6fGhkfr2DFewYxLHXmxbC1+ti40
	sY3Ax5Vi7TAZu6A495Bmg3qdZ9xxMSiwQzkcuzQq/J8JoQTzGIbxrGmTwc12z7xN
	HlRwmmnaw5vRRMkgZC44EMxkZbjyKlKgEmBpWNoR/IbFyOc8NZCtntLObQ7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
	:feedback-id:from:from:in-reply-to:in-reply-to:message-id
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797976402; x=
	1798062802; bh=2VncZ8ja1u6tuUroXpMEFXghKKJTz2PvM+AED2VixdU=; b=c
	v617jwij2jf0fxiUWH2PQas+BIq+3hs46i+Xy6QfBm0XTlAhsolW4znIpdhiqBOl
	V/HD49cWxAc0cf2Ynt27ooxoGh2wRp7RU82y49IGBtpYf24QUiWu+QmB49wKVt3j
	Me2nGTqnbPUKIH4FqwId4v1Fuchz3FcV7IoBrcW3+h5T5p/a2RpuM2BodEuhVfSB
	RjtEx91dG4ulomd/tgAOm2urULaacNlXSQIH9Jw+orGgGprzcFnzmM6299kVmia1
	J3zdURc08iknDKmaQlaGptA4ja3HBDRBuBt3edIFRXCKFJroJQC3C7JnA0RXMTxD
	Qm++m/6X6c3cILEtqP+mQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797976402; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bdnQrw5cBkh9pSbZDA/zJrVhC9njvdgNRG0tb3of2LRPayl
	Jzmb+1WCFneANkdL9JqSC7hFMFl1pAnT3KmvbuP8z3CoC1pndNmeo8aJx8jCO5Mg
	s30MTPF2/zYvmKeSlgsXD/q9YYqX0wNmfnTKQvA1YPHhH/45yO2R6ZtMbivNpqjp
	ueWPdPvAERCR91D3/cLDibml19Up5s8d/mdcucIZmyWOESHma7fTtiqOkCUlDFJe
	AEAH5pxiRyrcwUvaX8Z1OFytieJ5JQbCuzaPacP2wf1+gxxcumlP3FnAPPLUGpUf
	eRdYu/vpSNbmfH2XWE6oKUPOa76k3/yKKLwB7zg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,date,feedback-id,from,in-reply-to,message-id,references,
	subject,to;
Message-Instance: m=1; h=sha256:ufAKG/mjoVeyD3lfkYqiNnY2VQYgCS8C5qf5EPsOLxs=:En0QVWXxSwVM2tNF32hJTv610evQHOk3D+bMIlVAAhE=;
X-ME-Sender: <xms:UvEqa8_PrBbD8ByjVCeT9Xj3JUb530zOJo0k4LXNe2QsQ8S5dOuYhw>
    <xme:UvEqa_hIq9r4iFe4M5b3LiL_dLMJ_s7KirIZTQyxIyDZ0A67OLb3Zw8_93bsGL5w_
    7hkO7HfNFtfQo6c3J6i-t1rr925viMnYzGjtwY65ma9MjTjhduxgnv4>
X-ME-Proxy-Cause: dmFkZTGJPT+6Mt4W/XPxM1ZnNfcJ/3Sa9WyQ/WL5DLka7YXJwdEQ+D7Df3He7QvIy3BSj4
    Dj4dLYa84j7DrvtD39zkA3h5CUbhNuxezebJl0wVI3GqmhBhoMeFrKrS3mwAkvRk49GMrs
    4qrIV3VlFik8mLw0yw+KNB0y+btOzGVo7sP3iqke/vMP6LAQCc4KBaJByX6AcDvzBK5vLK
    vjfWpDVgt051XY4ya5A8XXVyOkTqk7A4Y2ctXoGZIlcGf4GJKjEh8gru6P3trYFBkFNFkU
    zJBxI9iVrs+XmKSrcup6Ta9LqGhBeuIIeYci/rXMYGCXsyuqjwcvhX9sGIoheBhgx/zGqH
    USEzgL+CT0cfNqMz+IzxPwyidPnwi+30deoXfaKSQt0EtHyrZIgqpQZQmuRk8q6/oZXZpI
    XChMJuQ7o5+IEjmuw1DMz3lcYX1gmxlc7cAnSujtQt7WM+JIXKtP7FRd2wWO41rr3GHUGv
    fBz9MnSv6bse86pKnxh1q4Dtjdy6IdjBkJg+qewgxCz5//GlK4DME0DFUvxw8vQT3zHt1n
    afUbXmk4xPq9cI9wNFAaWiyOLBgjn7DeIy4/ybHuThU7wR3ytRA6yXgWdXvU+hNt8wO0Vz
    ajAqMUraQHNSv5ZxxFOiD33CrKCKjdweCtYocLmK3xMHgIARWejqB1ccN78g
X-ME-Proxy: <xmx:UvEqayQpnWXNgLdzkNkOeSUuOZ08v6dbjZUmwRTBwLMCONWdSXW20g>
    <xmx:UvEqaxz6-RBjiREKb-3hVbtThhR_JEZCmr7Uvd-Hl1NEsq9_maEAAg>
    <xmx:UvEqa2c0M9MaHBsDR2hnfkOkKGVxSMPYgTeryI_7cM8HrW0HJ-clKQ>
    <xmx:UvEqa8PXjW-a8zG_08iABlyUJV_oLkypW_CL8ZaA0l1rIqao0ETmEA>
    <xmx:UvEqa2AX4KsT5wk3AhS-48TZUhiKAZ4IAgyMiHAqv-ch6RtletQD70VR>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 5507F1FC0092; Tue, 22 Dec 2026 16:53:22 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
From: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Date: Fri, 11 Dec 2026 01:49:25 -0800
Subject: [PATCH v3 2/3] git-gui: remove hint_gc dialog
To: git@vger.kernel.org
Cc: Johannes Sixt <j6t@kdbg.org>,
    Junio C Hamano <gitster@pobox.com>,
    Birger Skogeng Pedersen <birger.sp@gmail.com>,
    Pratyush Yadav <me@yadavpratyush.com>,
    Marc Branchaud <marcnarc@xiplink.com>,
    Patrick Steinhardt <ps@pks.im>,
    Derrick Stolee <stolee@gmail.com>
Message-Id: <20261222215322.5507F1FC0092@mailuser.stl.internal>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list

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
2.43.0

