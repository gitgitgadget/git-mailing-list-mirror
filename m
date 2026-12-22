Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797936401;
	b=EF7v0KVWwhAYhUUx9mAYdDndLrgGu8NAvh50VAkxVEirogPIghC8fCOc2Fs0wxu9qIks
	 dbHGZN5jC3WF5vP6ACuk37kr3e9BTMG8CNfVf0trc6FRp2h9Fm+Ndl0/mbzJ7SAaTWz5z
	 6GP7lIuSw0JPIITfReit/KmMOv4bodac5qWTxvZ1kMAzNU7pybhCa1nNGgNXWhNk/tSTk
	 J643zz/PNNxpyPE+FNMHXNqZyh7pGFKR4tDnNNthofpa5rmqo838RqdXKkE+Bt4btURnD
	 oNzrGF/E9jnb84GXwpoQIRrlEUAz4ZmBoMu9IA9Tg60TuEUT94iL2J1MEOWRj6DpBpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797936401;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=qSuJYP3QxuGSrUSWj0UAGifHyRbt/Ui7pC6I06botBc=;
	b=BofY2b5puvJXQPoroyg3BFqpxlKONJXtDYI2wnVtVix8DfbwH1mRjdjnEkp2dDxBZpS8
	 25pMkKkYiYRFVJlaxBGHL6pakQOlUblzJWxadSAtwszAXtAFCWNEe1KWge7Yhe1O/7MYG
	 n11HQwMa3VO8e+WclxPY2hUfVtAuchV8OxweSiN0DQqIKZ8Q+vhja2W2zkQraQNPf4Uj0
	 lbHOH3bkx1o4op8bbLjRJSsWEr1Gc6CeqepNGL7Iu8qOuSCLdQStzsPdlJZXu4o3IyxMw
	 gRNc/OcPVGYmcT9MfKQ9jn8ELKUYfVnH6NDErzpNQNbhkvHHRpft120HW71k1NC+P2A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRV9FLAv;
	arc=none smtp.remote-ip=209.85.128.51
Received: from mail-wm1-f51.google.com (mail-wm1-f51.google.com [209.85.128.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00493606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 10:46:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00493606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=GRV9FLAv
Received: by mail-wm1-f51.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a14so5744805e9.1
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 02:46:40 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797936399; x=1798541199; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=qSuJYP3QxuGSrUSWj0UAGifHyRbt/Ui7pC6I06botBc=;
        b=GRV9FLAvhV9eAhMLDXf0xNCdILxDtSktgm+wPACFuBdd35VCoNFULtfZ5JtRbHuCoT
         erwgjM7+RQ1xkwES0X6QR49FubdhPqx0gng8WnEF5Sf90EngYdFJRToRN7ef2Ndj2K4f
         3VMKNz6BqwwPPEB8wbuV5rkDx1G9hUnWu5FqOfMNNS02eKeqBQuQtlWn/13fmBHvsoeO
         eOw3QEYi6qWaXocnc2qYmISyCrLq8NxVklt43C954f2L2xOoNzmlVjHYeLD43bir2Y8f
         JzICO5W5tUEiV1FTngdw6guqjdnjkHM1GjSsNlOwl9lfSp54LCPjsa2n0wcCz02orH2p
         tZ4A==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797936399; x=1798541199;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=qSuJYP3QxuGSrUSWj0UAGifHyRbt/Ui7pC6I06botBc=;
        b=TMUiJDpALS7A2N+ZVNeK7skpTSwyUH64v7ygmd3jC9XMQ5FhQqnDd1J55kpVPpA8FY
         NWgiPyGDGUcTBWcnYDIHSH/jwnIEvFBIxjfvpf0YfXNNeUCrhwSs2Nfz6CYSV2fYMdRz
         LM9ZwDqGHtIUSVRlSBsO7OIjZpeJeN4nWm/Bcz0heIk0Bm2uOS+tJAt/vGANzyKdvXBo
         bQUTkSFv/hjuPV1iiUvAPrbae9zBgaY6O7ZpmoBA668l3CtA8ZtI9jGzsdYaJBbg8Bpk
         8WTBaE9bB9wz1hguvKyR64MmBDUWYmpfU9Logh5Y2QqRJ7K5lSULTfSQBQaKUb+RWwCB
         t2yg==
X-Gm-Message-State: AB4q+uG54iXzuo5FEyOPbfraXN2rQQ/93DyZ4KEgIrOXrLnr6/aQ0x7C
	5cL4kCtijhAIPt5yDIXic+bVQfyisCqVDAu63aUrecVnN9PYkK5LKwy8qIak
X-Gm-Gg: AZFdTZdQKVsvMgGLVFATGnr7r5QEMuSC727rC76WcqpbqCH1kekxDxQf7rn6jWuLrTU
	X/s6wdqnBt9wrv82rFVeA79eanKW4cJzX5AA15ADv6ifma+EZLEkN1dQYlPpwPtZbeoHnMNtHfL
	oNPylwcT0aMc0ZHbm1lVlewzhdlFABs/BmDPrAjhRNXsnpPeAdZoZ7YxxKLcBwjlGcOG/JujItZ
	Yc4q2MwJdDWXuJifblgRq61clc06/zDYO9ckldZQtYZtT6VoxwT4OGaHH6bd2ExD8qFlSzEQ75W
	TYeOr1ZFLN4Qlxyb6Apevyhc5RVs2k0GAc74mNHUqCvmgLUwnleXoGeTyYYkraEAVt1j+mEFMv/
	VkrArN5MQsP3oqd1Ikpqob/lxa0jrA2SwdrN13F6iZl3IeSqP3D43UIy05jNHIrOu9S6tKG5e3b
	VxyLGKrwOaqVvUoaZZvNwcBpqODIfFkef7sIN7cVfVPCnAhfZlkSvZnTXklaSQRuC0G/YW7RWyj
	6mo0VO/ysOjCNPsvjd1EQNZ8gwGjeykOM0ApJai0IFoH+edC3k6yFVIZU8wsPKv2yAIg/S0bATA
	OCD32yOjzKLzn55mMzKMC69M2a+3cWegnbkhKCZ/tiXL2mCfEYz/VukmPM6dfxtjLM552zRVm7w
	au0M4fC16vT01PNhLmtm8VctYtutsOqWLgFnGM3r6j7MJI7NajZePK6ovS8qHb2nU1+guZRh8XZ
	eoAGLzVU2E03RzFz6pixJKtCMT2XAzpqNu4Ls=
X-Received: by 2002:a05:600c:310f:b0:4bb:81b2:c801 with SMTP id 5b1f17b1804b1-4bdcf8b07cemr31286595e9.20.1797936399341;
        Tue, 22 Dec 2026 02:46:39 -0800 (PST)
Received: from opera-users-macbook-pro-9.home (83.4.183.4.ipv4.supernova.orange.pl. [83.4.183.4])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb734a072sm208883985e9.8.2026.12.22.02.46.38
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Tue, 22 Dec 2026 02:46:39 -0800 (PST)
From: Tomasz Jamroszczak <star.scattered@gmail.com>
To: git@vger.kernel.org
Cc: j6t@kdbg.org,
	Tomasz Jamroszczak <star.scattered@gmail.com>
Subject: [PATCH] gitk: Accept pixel font sizes in config
Date: Tue, 22 Dec 2026 11:46:36 +0100
Message-ID: <20261222104636.21199-1-star.scattered@gmail.com>
X-Mailer: git-send-email 2.54.0
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

0ed1dd3 converted negative sizes (which mean pixels, see
https://www.tcl-lang.org/man/tcl9.0/TkCmd/font.html#M26) to points in
order to keep incrfont using positive sizes. The integer rounding breaks
bitmap fonts when [tk scaling] is not a round number (e.g. 1.3339 on
macOS: -14 px became 10 pt, rendered at 13.34 px).

Thus:

- parsefont: accept negative size,
- incrfont: step negative size away from zero, clamp at -1.

[tk fontchooser] returns only point sizes, so pixel sizes (needed for
bitmap fonts with non-integer [tk scaling]) can be set up in the
~/.config/git/gitk config file with [set mainfont {Terminus -14}].

Signed-off-by: Tomasz Jamroszczak <star.scattered@gmail.com>
---
 gitk | 22 ++++++++++------------
 1 file changed, 10 insertions(+), 12 deletions(-)

diff --git a/gitk b/gitk
index 9506739..86ad221 100755
--- a/gitk
+++ b/gitk
@@ -8833,8 +8833,6 @@ proc parsefont {f n} {
     set s [lindex $n 1]
     if {$s eq {} || $s == 0} {
         set s 10
-    } elseif {$s < 0} {
-        set s [expr {int(-$s / [winfo fpixels . 1p] + 0.5)}]
     }
     set fontattr($f,size) $s
     set fontattr($f,weight) normal
@@ -8870,25 +8868,25 @@ proc fontname {f} {
     return $n
 }
 
+proc stepfontsize {size step} {
+    if {$size > 0} {
+        return [expr {max(1, $size + $step)}]
+    } else {
+        return [expr {min(-1, $size - $step)}]
+    }
+}
+
 proc incrfont {inc} {
     global mainfont textfont ctext canv cflist showrefstop
     global stopped entries fontattr
 
     unmarkmatches
-    set s $fontattr(mainfont,size)
-    incr s $inc
-    if {$s < 1} {
-        set s 1
-    }
+    set s [stepfontsize $fontattr(mainfont,size) $inc]
     set fontattr(mainfont,size) $s
     font config mainfont -size $s
     font config mainfontbold -size $s
     set mainfont [fontname mainfont]
-    set s $fontattr(textfont,size)
-    incr s $inc
-    if {$s < 1} {
-        set s 1
-    }
+    set s [stepfontsize $fontattr(textfont,size) $inc]
     set fontattr(textfont,size) $s
     font config textfont -size $s
     font config textfontbold -size $s
-- 
2.54.0 (Apple Git-157)

