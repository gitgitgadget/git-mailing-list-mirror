Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.224.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797740142;
	b=dMNtc06R2G9GpcdnBTNLgxjstfLohSnNYBD8bOxeBRjYlseOA1XkaY7cwC4mrH6BJ+Sy
	 fA0TMtoxf520NAGLitBDXpneOLiLJeK8snOfvMw1POdCxRQLCo/GFyVhojxTdy9SQ+PsB
	 F069GDRdryWwCrPkUSjQ3UA1j45fkz9m/RK2PUawTM/fH89VpdGcyBKlL0yUja28wtOcw
	 fTrLwn/QOg7QhIjlCoQhr6OFHpTf+hfS3FqLOwbwuEaV0+08BpkUeF1K4QcTQdB6DGC7T
	 Ga/ShvW5bh6alNr9lrR/rNGyklGciS1pdIsnxkzLt7c9DHhLquy9uAW+BQR3FbQCd5g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797740142;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=WTYNxWfYrYSE1Bomzi5qKtWZB0ejGv9w0kstiN4KAmk=;
	b=KDExF4Bb7/Jq7q3Mf5vdKTW/JxpSxyz2pFa6b2mX1dnoka5EBD85cbQGwru7zvyH8820
	 EAxhIrqI9SSEec0Y+oQYa/2zOxKJxNMnZlTOKus1tjrfIOQ++Owj8dckI2J4mWupVqT/h
	 hIuifyvnpPZk/AZnooxkkQRhMU/vTb3YYTwFstxz7Ue3TPJ2VL3B3eRZ7BLHHW5LfpV5w
	 Y6GrfC4qx5OksWXCABkbVH1DOm95SPR5OKAN2KoVuZhKqDl4Xm9dNWtn6RFqzXh898WGI
	 kJSxclJM78+3lq48gJulCxHPxIyDJl4Q2sR2RPZsf5cAT4JYSIsZ2j9Ew1oxZ1XlwnQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzMpSVq7;
	arc=none smtp.remote-ip=74.125.224.50
Received: from mail-yx1-f50.google.com (mail-yx1-f50.google.com [74.125.224.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 78195606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 04:15:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 78195606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YzMpSVq7
Received: by mail-yx1-f50.google.com with SMTP id 956f58d0204a3-67db8985419so2969968d50.1
        for <git@vger.kernel.org>; Sat, 19 Dec 2026 20:15:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797740141; x=1798344941; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=WTYNxWfYrYSE1Bomzi5qKtWZB0ejGv9w0kstiN4KAmk=;
        b=YzMpSVq7d930t3Vv4KhJVBGJsdkB8UKFiBvU2TrZpHa4qO9W/ZpyaEklUtPX/t/FIX
         Qk1oIWBrzyOWq57lW1dH/3QnAgtM2txruIyJAE31bZqvpwBwtU7wJEiLBhTd6Rovd30D
         I5VHaxm6Xz44xuQfnpQ3aKy3/TgLSLEIIqsCaYyWeXwMK5xx0axRgWm1/xR79JJCH51H
         1KIAw02/vMQdbiiYmPQXMSr5FRl796SYXHq/ARjNed084FYqqNvIEKh97ut9e/Df2I2S
         c7PpyFRmfu76RKcffqDqEkZkkpxlg+UtsuGrkFHCfysI4JE8b7sefaBRkDMXFVq0QCIQ
         SMug==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797740141; x=1798344941;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=WTYNxWfYrYSE1Bomzi5qKtWZB0ejGv9w0kstiN4KAmk=;
        b=yQsXBdBbj6AMcII1gkjeslwxGtL9rR8jTancRqTxC5+vafbcT7Z2RBtzZVl+Wr6aHL
         yseB5C18WoSm+dH0vmjm/F/qZa9qZQw8WME6ADbqVuf8UrJjPVyahzDSHQX03lxJTQFr
         ocKmM8ljFXvh05ZPPyfRfbC0BqbD/2B2jHiMrLWz0KPUP4FUgDVhEu1hjnaPhi8A0LZj
         VLR82ZwTHjCMLg3Hg2Ism66ycSG93fLsn+eqtpWckKqghDQ8QaeLxejoWcANSBJgx9c1
         /G72DGItByaf3CKqQcWNm2P0f//hapbA3PuPMyOGCSyU1RgzlX62Xq0W1TXLuUWEtVr5
         /lWw==
X-Gm-Message-State: AB4q+uEBnOFBMTKGLqpcw2ILuOsNlyNcisHWkgFPtx+80CbGC5IQLqAq
	X6MxBwG8I5Bd0M671rtrHs1NDjMPUgUG2wj3OJQ0lMyKXB8WufSSHf6Jbc8fRlyT
X-Gm-Gg: AZFdTZep/+vEkX/qvZk7McgMfxsVQ9Wyvp8QX+lhvQcKq1F+LFyDjQerdc+46Zrx/jm
	7QDWNR3AVZxkyK9qB8+C5LHPxWL3xT2Ev8FZBgzheCV43xqH5lFyOzBzCsyy4ja9Dj+V0Lv7F0T
	2W8/uRq3I7jfHRo1s2PJaaHthO2316uoADiShzZuS4ysWFlpSxfH0aay4/wK6DSM+nUOT8Pe0j7
	EaJzhKPSHBP/tPSUcMncnbJrD0SlIelm1zfs1yTRc0xo2Qabbg8lO7LZmg3nBCAOYm+Anzl/hKu
	+CB/fGhxQUgk3WTJ+4iWbmfPCvR1t4lnOf7TKn/CIY4SjGI7lQ7p+h5Hq/pcokopoGyT+qKmSyu
	Dj87LEkEq1qEthpP1p9NbDOamCqJdJI8UXAdkfglHYUZVsz9HyllfTlzKOUfBnTO6XGUpsh0JN8
	EGT/nIbNpuLf5AO2nkU9IFT6CBWv16nbaMESGl8UGD48XCkpvlC5KieBjvZ3xByllkHwDzpnibd
	gwLviXcRFwEv1sJKXsDKQhNMEHpLIwr4tI5XOOdFgU5vib3p+uwfdldejHYMg3dmKRVDS/RKjoQ
	lCOY6Dj58Ikio3QO21DPsIGvijn+fcKGmk/QUsIKI5+I+N01LgmDjotNifoawGjgpkGIe3mmV/8
	=
X-Received: by 2002:a05:690e:130e:b0:681:ef9a:3734 with SMTP id 956f58d0204a3-681ef9a3d0dmr74474d50.89.1797740141579;
        Sat, 19 Dec 2026 20:15:41 -0800 (PST)
Received: from [127.0.0.1] ([51.57.145.194])
        by smtp.gmail.com with ESMTPSA id 956f58d0204a3-681d94a6004sm1292772d50.5.2026.12.19.20.15.39
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sat, 19 Dec 2026 20:15:40 -0800 (PST)
Message-Id: <d318a1e1d13e619d7783adb7c707a2e0dafddf9b.1797740129.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
References: <pull.2380.git.1797740129.gitgitgadget@gmail.com>
From: "Elijah Newren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Sun, 20 Dec 2026 04:15:26 +0000
Subject: [PATCH 4/7] RelNotes: fix a test helper name in the 2.98 release
 notes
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

The t5402 entry refers to test_path_missing, but the helper is named
test_path_is_missing. Correct the name.

Signed-off-by: Elijah Newren <newren@gmail.com>
---
 Documentation/RelNotes/2.98.0.adoc | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/Documentation/RelNotes/2.98.0.adoc b/Documentation/RelNotes/2.98.0.adoc
index 8d5b6e9b98..ea83daffc4 100644
--- a/Documentation/RelNotes/2.98.0.adoc
+++ b/Documentation/RelNotes/2.98.0.adoc
@@ -541,7 +541,7 @@ Performance, Internal Implementation, Development Support etc.
    when attempting to load the missing reverse index.
 
  * Use of "test -e" and "! test -e" in t5402 have been updated
-   to use test_path_exists and test_path_missing.
+   to use test_path_exists and test_path_is_missing.
 
  * The prune_packed_objects() API and its callbacks have been updated to
    take a 'struct repository' pointer instead of relying on the global
-- 
gitgitgadget

