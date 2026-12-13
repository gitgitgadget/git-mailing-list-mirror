Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.45
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797198300;
	b=qwlDmsWVnnHfgPOnfxaWVjzEqproIvh17rvUtAqhl+3GfIeFTulYh5CIIEGhmEUH7AJ9
	 WALBnD7rwCoAIKFOQaUjglxjdzOYQBRbUlgxw3bJ2Iaryh9YTH6FmOtuB+uPZzbn7JxqK
	 I3NWXZ1bjU1qvQ16EBWLgzPkke1LXLlWIYUJPh4r0ublTUQgHnOAAVTtMnL8X/fadyooH
	 aaR8TJ8pOxgvkKZOPTATApiVHl7oAgUxRDFYDw8eY0CuKPhBIse2hVHUuyLathQByBn/J
	 19Pk6fm0LfywptaCtC7zaNylKuP4VNJXJtCWsTc0qulVzn8i2de/M7foPRicyvux/0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797198300;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=iVdu6Hug0n8xPTM05A+bT0jWQfjK/SR5vIpQCdJAIhU=;
	b=G9D+1q/F1g2kUFHDnaCHnU3L12PJQ1ysQ7+uey3VBTlCN/zuMWWZSEyS1V5uXjJXlkAP
	 +Ow5ymKlqsi1fmBr1RRKeZM8H0OYlJDpXjnEd7xP8yf32HvzS5WYuVCx2gU5TyW34980c
	 4qbuuF8dJ+SZTXWKRb1ofkN10OuLmcLyt6AFjvSzRlEzNVvEhYrBdWqoxS6mpXpYDrY5g
	 1QwJJVSGncyy8ebfGCktvHRdHXNkWUEta9rrdkMn0jYYwb1o7ZYTt5Qrh1QdU/4Jx/Ybq
	 0huC2tUTtKgkVzpIqAdQgZPtyPrh1R9raJ9b35XvSb/l14l3gWIXLa4Qr1bMUAVRWxQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xHfMG2/X";
	arc=none smtp.remote-ip=209.85.216.45
Received: from mail-pj1-f45.google.com (mail-pj1-f45.google.com [209.85.216.45])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 87D7C606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 21:44:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 87D7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xHfMG2/X
Received: by mail-pj1-f45.google.com with SMTP id 98e67ed59e1d1-3b3fb193c03so1146390a91.2
        for <git@vger.kernel.org>; Sun, 13 Dec 2026 13:44:59 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797198299; x=1797803099; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=iVdu6Hug0n8xPTM05A+bT0jWQfjK/SR5vIpQCdJAIhU=;
        b=xHfMG2/XMH8swBZIDAaoOPIKR6W87lTVTdCXre+Y3DbYL1Iv2tTHLSbfrC3vDI5Zhb
         cPlFyT4wnYzyIRjKmdtOxsz0FQfPIpMD8kHS4qQreaXBWTfZUdkV4WRFEZ63m+a65XYZ
         BDGyaTFpAyRBb+dmnJmDfgquXkmPRFr/KrgkpFapUfTHpo5BksQ00zXeFLnVAgl3pg9S
         Hm7snFZEhU3nVwR8r47VciFywkcWWr+RpBFIPakceWH5WXmM9/b2Xlo1dIJbfhTmxnIU
         zUqZC5gyRJoqUdpk/Ps+BUuO28RhA7MbZJEt3/38pU2ovgJ2bzR2AEQhRyL0d7YARQF6
         sKgA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797198299; x=1797803099;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=iVdu6Hug0n8xPTM05A+bT0jWQfjK/SR5vIpQCdJAIhU=;
        b=Vx/qMW+1r1296h6xmiDZUtHKtoHdvFufOBaP6aX72Au0CyNubkCXjFKhjzq3dTMRXX
         9YH7kVB+sufJj/TNc7K29MmAoi8S0PF4L6F1mlS1wxEpFqVn4ll0I3AaVWc5dLYjcCLF
         /qYilLGF+kiNbKdoKVxri5yORIlMU+ke8EpI0jofEbhklrntYFqi6WOvr7xwjYQg3Vz1
         p3RXB+aB+/j5yvsRdAhpuV6fv1uwBU03NPbMZrF3tde9dU7VyVdu1vmhqU2Nzw3+fszu
         bYv+4HKlwT1XkX2b1bp85IJJoNi8uouUTbexbX/lUn0kWlwWfpKwP8v5lT6LfJv8RNOm
         Glgg==
X-Gm-Message-State: AB4q+uFtxS08uxNPAoF2FkYugeKTvMFZ6wqbpuW5HzNY8xUGkYbqvtSK
	k+jzIgaKB3JeAw9UzzV1bov1M4LElHSgKNeiIIXyX2oFHBOen/NjO2zaZ3L59w==
X-Gm-Gg: AZFdTZdNMgQh17/Kxc9BfekaC02B/jxiJqt2ZUEO5vT9FvObbEv8UdZh4o+N8d+zvMV
	a8FdS2EQtXg2TeIJFqoDJ5C9rQGsVkKTTM50N9t7W+BT8lSf8tX1UgUUlcQXGbvWPjGyT+z7PCz
	rpS04ZyviUSw26YN01/qjf1KXe4Sdtg36A7Gf//UndxHfQ1PTdPPhbT98afT3tlvgBRVEvl1/vI
	1al07wJ7lmbEQqxPa3WUwPul0Fy+E+1OJdwgCgCBM4IpGNBiURqksdMpjXe6zeDpPKNrzYghdoq
	CSOyRLa5kbiZF++eZ/g3vRTW6NeXfV1zr6Fdne0wChPcBXXo7/ulxiwOain+HpLjxV45fcHn6qp
	y7rK01yZJSO4lyA9UiPnRygFd+esHUCHlwBBhm+Vikvqgo+iUXEXkLw2ELMMomW7cfhZUwpJFBZ
	O8P1LU+3J+lgWMtIGMFGlmVClzA4JyWAhGOHQvooKEvm22Iq6sdLMZvQ6LE3okGQiNQkV/+Zk9t
	FiPJZTrKDBPFQHymsFEh4ZAouxtpOjkLoyHL+J2I+xFSbfRW8XGK9/eIMmkHRH6AdeO7uA3dASE
	u0xGaOmGdGnuk0XJ0bkPwyZuVchJXiBBB6bktn/RHlToslykRIr+qfJi6100L1EJGd9N7Yss9Md
	Hnw==
X-Received: by 2002:a17:90b:3905:b0:3b4:1336:4f53 with SMTP id 98e67ed59e1d1-3b8e0402576mr3303667a91.1.1797198298839;
        Sun, 13 Dec 2026 13:44:58 -0800 (PST)
Received: from Lucifer.localdomain ([49.207.204.23])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf4897a2sm12761797a91.7.2026.12.13.13.44.57
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 13 Dec 2026 13:44:58 -0800 (PST)
From: Vansham Bhatia <vanshambhatia66@gmail.com>
To: git@vger.kernel.org
Cc: Vansham Bhatia <vanshambhatia66@gmail.com>
Subject: [GSoC PATCH] t6407: avoid suppressing git's exit code
Date: Sun, 13 Dec 2026 21:44:08 +0000
Message-ID: <20261213214408.605485-1-vanshambhatia66@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
References: <CAGA+K6OeyCkTpmXgVjZoUq0M0nK79YxL=X7T21z9T11SYmWHsw@mail.gmail.com>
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

The setup test pipes the output of "git ls-files -s" into sed. The
pipe hides the exit code of the git command before it, so a crash in
git would go unnoticed. Write the git output to a file first, so that
a crash in git is no longer hidden.

Signed-off-by: Vansham Bhatia <vanshambhatia66@gmail.com>
---
I checked again on lore, with "git log" on master, next and seen, and
the open GitGitGadget pull requests, and found no other work on the
pipes in t6407, so here is my patch.

I ran the full test suite and CI passes:
https://github.com/vansham22/git/actions/runs/49161262338

 t/t6407-merge-binary.sh | 9 ++++++---
 1 file changed, 6 insertions(+), 3 deletions(-)

diff --git a/t/t6407-merge-binary.sh b/t/t6407-merge-binary.sh
index e8a28717ce..4d8078f3ed 100755
--- a/t/t6407-merge-binary.sh
+++ b/t/t6407-merge-binary.sh
@@ -11,7 +11,8 @@ test_expect_success setup '
 
 	cat "$TEST_DIRECTORY"/test-binary-1.png >m &&
 	git add m &&
-	git ls-files -s | sed -e "s/ 0	/ 1	/" >E1 &&
+	git ls-files -s >out &&
+	sed -e "s/ 0	/ 1	/" out >E1 &&
 	test_tick &&
 	git commit -m "initial" &&
 
@@ -21,14 +22,16 @@ test_expect_success setup '
 	echo nitfol >>m &&
 	git add a m &&
 	git ls-files -s a >E0 &&
-	git ls-files -s m | sed -e "s/ 0	/ 3	/" >E3 &&
+	git ls-files -s m >out &&
+	sed -e "s/ 0	/ 3	/" out >E3 &&
 	test_tick &&
 	git commit -m "main adds some" &&
 
 	git checkout side &&
 	echo rezrov >>m &&
 	git add m &&
-	git ls-files -s m | sed -e "s/ 0	/ 2	/" >E2 &&
+	git ls-files -s m >out &&
+	sed -e "s/ 0	/ 2	/" out >E2 &&
 	test_tick &&
 	git commit -m "side modifies" &&
 
-- 
2.53.0

