Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.179
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740150;
	b=Tboywte6H1gmsGvKzpRVJwvrU6uR5aBm4jt7vM0qnLf/wWs7g8/I9AsgAXvmQPkkT5Eo
	 56ZVAcnHpIQCc8vL1hgxnsmYUl1ZdVaoegAttjnpEvz2GtTky9ZzOXxrow9GFRMnXq+0W
	 14+cFCop7vVS9M3x7UMsuhlabxeyQGQ1tc+3YtDxn0pwGawbOYt5YrZopUDRBUHedgk7E
	 o19yMny9IOtATHip3wYd73VzDrHtoHNcmqsq+/VK7ZRdHMKTjnkw3MIgpZJ9wiXk95eoW
	 L0Eu7G0504GQANQB7fAcFETRyQRXw+wXUini1knKeRMNQzuBO03Hldl8aWAdyg/EhfA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740150;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=By92iRwq16R4PBsbmivrN0w9LpIGrmjrwN9MdC9QyhU=;
	b=CifU6Z9yXyN2MNQDB7chssAvNzV8TbEnl9UqEFFYCrcIYRM7j0g9I33KaGJqfjJsQdlf
	 2jbk1FAY+Cq6ll0CPgDjaRLM+bGdEMDazdRxyiSVWgT2Cw4cvYIR2ynoJyxR9Vm0o5c1t
	 7juQev6hIPH5e2CZ+x920zgqUzaPQp6Ysqnw+GR4t1BARNRiBwgRHRGADDyRIrO1pfkXt
	 0gVrut0CgGNlzW+PFaP0JDrvqTWSZHM912Zlzd6QSTNzP3+gLFGr98v27Hd0tS1uCuEV7
	 Ai9zD9aoA9z1hhZDe+SU38w2VddWUj0ATjexpTdanhCzJddH+M9eBf5mUsKhdQ1AehQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AjqbUaOa;
	arc=none smtp.remote-ip=209.85.128.179
Received: from mail-yw1-f179.google.com (mail-yw1-f179.google.com [209.85.128.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9936C606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9936C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=AjqbUaOa
Received: by mail-yw1-f179.google.com with SMTP id 00721157ae682-8b8dd5bc35aso10833417b3.0
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740149; x=1798344949; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=By92iRwq16R4PBsbmivrN0w9LpIGrmjrwN9MdC9QyhU=;
        b=AjqbUaOaIsv5P4ghUG3hKuEr0Kpxbguj6AGQFyLJ6jHGZqVBuj0gd7bxfl9pPl7FZ3
         vBaXpzdUqJJBjFEB0ev42Xp5gWQqYUTbYT2QOlyeIpVMt5SkSz3jjhVuK55J5NxLFGlM
         He6U+k8wLh1tOBhrGROmylkkog8Ctc4dkAF+YITGUKzYbvTDh2f4xrWmI9cHrunj4h05
         ZO+dFZtxbziC1k85R30lAQkg5zet9nQWC3Wq/6f2tOamGm7YVmzgv/jCDgHb7rWEPKEa
         MBv0W1husAIpTmRHAgtMYqREACI62WWXDjHM7+pJ9a9UxdMG3JnUr5ry77y9pd7gkefi
         6GtA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740149; x=1798344949;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=By92iRwq16R4PBsbmivrN0w9LpIGrmjrwN9MdC9QyhU=;
        b=Vdezfw+AeR5VWKmWSsbBWw5KRcOd37MM45A5vBM3iDZkarMEpVTjiK5Lt+i+XzQLSB
         0klu1yakJyRsQPBItJm3Kb/VfuLDLlsHGF2YCCAzheEjSxoLrM0xA7IPyOZnNmqC4ZBc
         +YMCCYOBvqIublaZx67M7h/7M6IJD15FLiWohMyBT3nVvVm9U+tmjDYEw76FIDke9MwW
         /uovshHW3i5i9PVdFsyyF6jlgb22tYVoBC7ITnQPMO3/8TgTqzy3ECXK98QFSEVpcjOZ
         pCJzocdg22SSGxdM7zIWF695ecX4BpEc0opT3IZzTQTXAL7A5zthbTfDG245sxiqe8wL
         J1sg==
X-Gm-Message-State: AB4q+uHfQZ1vG0XalJToJTp56mJGEUh2zcKvjpxDbfBIct9N1d7sBEZO
	b5r0zhjCw0vdQVW5pY4R7RUkDEUUuXvcFADHH3EgUloeSc5ukBC91NqtpFwbVHK3
X-Gm-Gg: AZFdTZf1vIpAb4uibfpQTkqT7FPpzWo4MXaP+ggc0TnGDel8LvfKtqqQh3vhwMPcSfZ
	Wle0S/No8+18K3uLPvhIzmrSOoBfAVcBohg8XK7213ePJfj6h5If7KzzIdgI8d8DrKgYUqYv37K
	XumMEH6mrIZoS+4LyGJcHiph0qY4ZeAcj4oOGUufgotNvQGkD8pY7mRV8PDcAYK6uZLpv7j113I
	ALTxQK55us64PCThlvYVaJ7cRT2XVbgo30qhjMia82ZTCcMAhHQf7DJMhmIzIg1wYkwjfxoPaE/
	nRZZH/+L/cvDX/FIQyOeAy+ouIistoJWq1YOzeeqAWOrHXXwmBYqS7YBpIhAWhL2QvNjjscWY/R
	nCrnVcujtku8662cNzDYRUOJMfT73xMkXEcBsqx7kEewdL0agE4+SwMqiNRr1y7muLMcowT7MUO
	AngYS4CZpfjEaluBh+hxy9g6GPfpD8mOVA1rGHKG2t8Q0s66uB4pZghWjcbNaaHB9VkKI08s2vB
	bwyiT7aoOVoV4hILnpLsJKqKdwnqaWmqsnCqOa8W1pSfc6bGTu4OHHqSyQqzPvCA1s4R/W3JKnS
	u+IC2tel2CrLG0ZUsz6d8heowE4ehUfF1jWEl0qekdWvYWROgIZklSj3BhOXGiR0r3gfEcm8jZ0
	=
X-Received: by 2002:a05:690c:6604:b0:8b4:fd7b:be17 with SMTP id 00721157ae682-8b8e4dca753mr10292007b3.27.1797740148663;
        Sat, 19 Dec 2026 20:15:48 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 00721157ae682-8b8e31fc2bdsm16498957b3.44.2026.12.19.20.15.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:47 -0800 (PST)
Message-Id: <0b244f547a5f622f52605c2ccb3c9a414e386bde.1797740129.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:29 +0000
Subject: [PATCH 7/7] RelNotes: miscellaneous wording improvements in the 2.98
 release notes
Fcc: Sent
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
To: git@vger.kernel.org
Cc: Elijah Newren <newren@gmail.com>,
    Elijah Newren <newren@gmail.com>

From: Elijah Newren <newren@gmail.com>

Signed-off-by: Elijah Newren <newren@gmail.com>
---
 Documentation/RelNotes/2.98.0.adoc | 14 +++++++-------
 1 file changed, 7 insertions(+), 7 deletions(-)

diff --git a/Documentation/RelNotes/2.98.0.adoc b/Documentation/RelNotes/2.98.0.adoc
index accc3617a0..41ab0187ab 100644
--- a/Documentation/RelNotes/2.98.0.adoc
+++ b/Documentation/RelNotes/2.98.0.adoc
@@ -55,7 +55,7 @@ UI, Workflows & Features
    has been deferred to when it is actually used, preventing irrelevant
    warnings during 'git fetch' invocations that do not consult it.
 
- * "git status" now suggests to use 'git merge --continue', not 'git commit',
+ * "git status" now suggests using 'git merge --continue', not 'git commit',
    when done with conflicts during a 'git merge'.
 
  * A new 'uploadpack.lazyFetchTrusted' configuration variable has been
@@ -383,12 +383,12 @@ Performance, Internal Implementation, Development Support etc.
    subcommands, and the 'git refs' command has been updated to use this
    new feature to categorize its subcommands in its help output.
 
- * Fix the definition for the "--all" option to use a symbolic constant
+ * Fix the definition of the "--all" option to use a symbolic constant
    in the options[] array passed to the parse_options API.
 
- * The shell quoting of a lazy prereq script was quoted incorrectly and
-   allowed variables dereferenced at the wrong moment, breaking the
-   curl version detection.
+ * A lazy prereq script was quoted incorrectly, allowing variables to
+   be dereferenced at the wrong moment and breaking curl version
+   detection.
 
  * The requirement for a 'SYNOPSIS' section in section 7 manual pages
    has been relaxed by updating the linter script, and dummy
@@ -396,7 +396,7 @@ Performance, Internal Implementation, Development Support etc.
    removed to improve the rendered output.
 
  * A test script (t0450) has been updated to use the test_path_is_file
-   and test_path_is_missing helper functions, which provides better
+   and test_path_is_missing helper functions, providing better
    diagnostic output on failure.
 
  * The routine that rewrites the packed-refs file has been optimized to
@@ -1003,7 +1003,7 @@ Fixes since v2.56
  * Various corner cases in the cruft-less MIDX feature have been fixed
    to ensure reachability closure when writing reachability bitmaps,
    such as properly retaining cruft packs after incremental repacks or
-   when containing kept packs.
+   when kept packs are present.
    (merge 407e999528 tb/repack-cruft-less-midx-corner-cases later to maint).
 
  * Error handling in the object file writing paths has been polished to
-- 
gitgitgadget
