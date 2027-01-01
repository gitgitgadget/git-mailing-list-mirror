Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.208.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798821094;
	b=knkYriJJKFdf19Nz0BSG4KyaEcM+63eWcgYPDs3RuS3UJd8aTswNhBnu1xoHDjhUE4Hk
	 i1yEyEyFFZS5fcxr18UP039J2aZVIPQoqUUAZx/1GP6kI7r2Zg86zqzQdGhttf6sIOCtk
	 nga7lPmwSLjrDaq+JQY6H6unFXrEPlCOuACslq9h8GTC2N1F2kJvq7EVYaDBFBI9DwWry
	 qDFgHCiEbJQ/2aDxDWBg8lUr6Wh5yvywDbw13kt/zgPftSsHQELh6+RoMeb0q+yG+Iddn
	 n9ZpocPGYCLPaj+iOqFHXpgmWxhpBag7PbHUmr2HiFa0VOfXJw2clh7zR/qcUIJudRQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798821094;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=D2keUzO8/nGZJI3RikdNzQUrWdOrb4XJPcl3I+jgpZk=;
	b=bt5IGgu5MbVBND4FNjnMqLySdN9Srm9K0pAuIowLMYfhQB01O8jbbZ8v1e4FSDEFCRnB
	 XZ2KXOGOIVXLXT4goPgOGWSBWgHebbi3Ori8N8X+6UQxO75i/zMwEhHFsqCDGInP9WmZj
	 Z0v1Yg82U/vgYO/gjxULDQUf10NX14JtxtbZFHwfK7/efPGV/ZZRMlh+haGOKKGyEPHFM
	 rBi1ii37zsml3N8XtqN8UPMEtwQgsX3ekcE4zCwoDWj7r2HRmHCW+Fj/xqoawYh29UUMx
	 gBcDtvHeIza+mr8J+CuFEvT2d3lxPLFJy8XzcO/m/gwIsybJS77zxwXe5s0bWCmaNng==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuAcYuoH;
	arc=none smtp.remote-ip=209.85.208.43
Received: from mail-ed1-f43.google.com (mail-ed1-f43.google.com [209.85.208.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 026CD606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 16:31:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 026CD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UuAcYuoH
Received: by mail-ed1-f43.google.com with SMTP id 4fb4d7f45d1cf-6b86bbce3d1so9495931a12.0
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 08:31:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798821092; x=1799425892; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=D2keUzO8/nGZJI3RikdNzQUrWdOrb4XJPcl3I+jgpZk=;
        b=UuAcYuoH0rwyq6DkAk9ONtyPV0OD0JYUbx766sNIn0GuS9zVN9Fcira9u/48IdJidW
         zVTGSy5g+5y/1pVAcr7eoTZl95zLY7M3ht0Gbb49AQmF8AGFzDnpcQbEeOlaImibnxUK
         Bl2ZEIerwFDz5UMjUxykgwIsorQ/aAe8ZPYFZ673PHw7WxhsTVxd2R0IzBJF5mpZV3vg
         iRZHoHtRN0wgN+M+okhe3UP7ZwvBdHD4csc0jrOD+mWVrD3begk7kBNK5ZFQ8btcqbD+
         XZmKaVnVAsim1a0300RM8qrsDuzaurel2yU5W2IQRjILeUppSx1C8L/Z9xenyBdsyvqO
         hsWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798821092; x=1799425892;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=D2keUzO8/nGZJI3RikdNzQUrWdOrb4XJPcl3I+jgpZk=;
        b=i6ZHc5hR3fdfyy1BE6JkWV5cZRBZ5G3llHABodJVvLb8q1MhlMzquODX5Win+crEjk
         8kDk4sDQGx2YDq7A3T0XgCpoLK438lNDFPeceDmOtWSH8ZeMWstX6pqQXr0bemq2FPWc
         YTR4p4Slok6a5Xr2OqeeDH2FtWo1QsPBEwwcirBuL5l0C9AhiohSE+pENmEKnlKJ9uUU
         UWk6Y7MJitvFWZqAotuvXZfOIVCN4JqdU8sIvYMebYdb+liP96qkjxWMm1jBrAti5DUE
         jg2cqYTYBgEq/2J8NlFJ7VkLmViDsR61Arg343vGhh5/E9vUQQ/r97URSYxyUGWvFJpn
         9jOw==
X-Gm-Message-State: AB4q+uESI4zQOrTrsLtAKJRFxFiMk5sUUtorlH0N9/ptQcXLSYocQC/5
	4pez9P4TdBchuX1tOh+Rc1QoPLzU1O43dwEIkNqKqET9XmpFj7/WaOGYBE0/fXtV
X-Gm-Gg: AZFdTZfC5QtnGBLRQ1lQvbW685w+FygiSqIJvbXPOLOfsdUH4jCAjq4LC28eNgHq7YE
	iEZciyBDGemKN7845lcknuVgfdA2AcmjdmwPeapi9nNcK6m1NCQJYIJKJry/Wi+6lfulY7lQOeg
	frWpYUYuiHctZwF3USM7ybWgMEYPbg2kcJcNRhdcoXXfUH2XQRrcgrVsoeJUHTHTofZ4pwOzC2P
	LGm7HYAGfoYOfAiMAMpdI/GIAFbBLYzSfSWuUC0BlC3NH+X7QHlbPsS7wuykphn5WrQFH7abOxM
	wOYvITPv05MQtmr6Xibk3rbhYRPqUA+2PHZqZAMGP8sT2KwEy6E79oqHAjlxA8yfelnKMBwKhmy
	8SAdgBY0IBFmx9bKRGaEVEzIyeI3qRC4AB1GwWWf2FdTgF0ZpvUcyxn3K8vXvdYQ/313IABA4UP
	YQaaOCQ4RMg9zuRQkON3yJ+hrB6SX8PhPkUuKJYTJcEtu0uqfuTxrOpEQjeicTXkN2II8zhgrI6
	jcS9DN3XO7o7+Udi5dKF/iD/NNr4/GUvL+elSnbBt49zleTU+oGLEw+b2o9Zjeh8xtz0yE8Id9i
	c7b35kmYGgdKYWE9e2fNVA24ZOMRUMXqBfJ/6C3BZVKpAmUw6yM=
X-Received: by 2002:a05:6402:50cf:b0:6df:8e31:80ac with SMTP id 4fb4d7f45d1cf-6df8e318208mr4914366a12.29.1798821091919;
        Fri, 01 Jan 2027 08:31:31 -0800 (PST)
Received: from omris-tuxedo ([217.71.1.73])
        by smtp.gmail.com with ESMTPSA id 4fb4d7f45d1cf-6d5edbbe824sm7566891a12.23.2027.01.01.08.31.29
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 08:31:30 -0800 (PST)
From: Omri Sarig <omri.sarig13@gmail.com>
To: git@vger.kernel.org
Cc: Omri Sarig <omri.sarig13@gmail.com>,
	Junio C Hamano <gitster@pobox.com>
Subject: [PATCH] doc: gitdiffcore: update stale information
Date: Fri,  1 Jan 2027 17:31:05 +0100
Message-ID: <20270101163105.307578-1-omri.sarig13@gmail.com>
X-Mailer: git-send-email 2.98.0.68.g06e50ab877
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

Some information in the gitdiffcore manual page is stale, as updates
were made to the document/code without updating this page.

- 1eb4136ac2 (diff: --{rotate,skip}-to=<path>, 2021-02-11) added a sixth
  transformation function.

- 264e0b9a3c (Bust the ghost of long-defunct diffcore-pathspec.,
  2008-09-19) removed diffcore-pathspec, but kept diffcore-break as "the
  second transformation".

- 6dd4b66fde (Fix diffcore-break total breakage, 2007-10-20) updated the
  implementation to use the bigger file, instead of the smaller file,
  for break percentage calculation.

- 4d0f39cecf (diffcore-break: similarity estimator fix., 2006-03-04)
  updated the default extent of changes to merge back files to 60%.

  - Update a stale code-comment referencing the old 80% as well as the
    doc page.

Signed-off-by: Omri Sarig <omri.sarig13@gmail.com>
---

For the number of transformation, it's possible to make a slightly bigger
change, so that this document won't become stale again as easily. Instead of
updating the number of transformations in the list, we can change the wording
to something like "The currently available transformations are:", so
additions/deletions from this list won't require this to change.

I wasn't sure if that's a better change, so for now, I went with the smaller
change. Let me know what you think, and I'll update the code patch.

 Documentation/gitdiffcore.adoc | 17 ++++++++---------
 diffcore-break.c               |  2 +-
 2 files changed, 9 insertions(+), 10 deletions(-)

diff --git a/Documentation/gitdiffcore.adoc b/Documentation/gitdiffcore.adoc
index 642c51227b..7b5f75d0f9 100644
--- a/Documentation/gitdiffcore.adoc
+++ b/Documentation/gitdiffcore.adoc
@@ -67,7 +67,7 @@ unmerged       :000000 000000 0000000... 0000000... U file6
 The diffcore mechanism is fed a list of such comparison results
 (each of which is called "filepair", although at this point each
 of them talks about a single file), and transforms such a list
-into another list.  There are currently 5 such transformations:
+into another list.  There are currently 6 such transformations:
 
 - diffcore-break
 - diffcore-rename
@@ -88,11 +88,10 @@ diff-patch format.
 diffcore-break: For Splitting Up Complete Rewrites
 --------------------------------------------------
 
-The second transformation in the chain is diffcore-break, and is
-controlled by the -B option to the 'git diff-{asterisk}' commands.  This is
-used to detect a filepair that represents "complete rewrite" and
+This is used to detect a filepair that represents "complete rewrite" and
 break such filepair into two filepairs that represent delete and
-create.  E.g.  If the input contained this filepair:
+create, and is controlled by the -B option to the 'git diff-{asterisk}'
+commands.  E.g.  If the input contained this filepair:
 
 ------------------------------------------------
 :100644 100644 bcd1234... 0123456... M file0
@@ -113,10 +112,10 @@ and "0123456..." as their SHA-1 content ID, in the above
 example).  The amount of deletion of original contents and
 insertion of new material are added together, and if it exceeds
 the "break score", the filepair is broken into two.  The break
-score defaults to 50% of the size of the smaller of the original
+score defaults to 50% of the size of the bigger of the original
 and the result (i.e. if the edit shrinks the file, the size of
-the result is used; if the edit lengthens the file, the size of
-the original is used), and can be customized by giving a number
+the original is used; if the edit lengthens the file, the size of
+the result is used), and can be customized by giving a number
 after "-B" option (e.g. "-B75" to tell it to use 75%).
 
 
@@ -220,7 +219,7 @@ transformation merges them back into the original
 "modification".
 
 The "extent of changes" parameter can be tweaked from the
-default 80% (that is, unless more than 80% of the original
+default 60% (that is, unless more than 60% of the original
 material is deleted, the broken pairs are merged back into a
 single modification) by giving a second number to -B option,
 like these:
diff --git a/diffcore-break.c b/diffcore-break.c
index 71d0e48beb..2d158ec539 100644
--- a/diffcore-break.c
+++ b/diffcore-break.c
@@ -158,7 +158,7 @@ void diffcore_break(struct repository *r, int break_score)
 	 * you add 903 lines to it to make a new 1000-line file.
 	 * Either way you did a lot of additions and not a rewrite.
 	 * This merge happens to catch the latter case.  A merge_score
-	 * of 80% would be a good default value (a broken pair that
+	 * of 60% would be a good default value (a broken pair that
 	 * has score lower than merge_score will be merged back
 	 * together).
 	 */
