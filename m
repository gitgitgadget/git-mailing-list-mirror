Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.181
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798826886;
	b=QKi5eRi/vaqaB9+abnqgDuQ32uis1t/srQ3eoHnU2abt27+NBjb03aA2QScKpoDrEKSJ
	 Tsdoj90cFiljLM4Jl2fGkRR7CPrQGSOfITRogjRAa7kg/ohC5LNmeZV6ZNbR2QXC0yQBq
	 JsomEhdTOgOsbbOgnNFXca+mRVZLQAmqhW9pWRRBQbZ/nHilXkyLNkcWhYL3/I9GhxhxD
	 yCzzB+MK25YgbedSjSX3SmVe0K/1poiP+5w+2djCLC1hpr+vf5A5wHykDdomKOR72Zz2n
	 QGbmi0qKqK+ztSQnQpIKov4KzrdsD9rDjMBPURrwvYizoKwjL5b1dvUPTX55Rdz6akw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798826886;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=OUat/FneDNAICHgtKFPILWhCS5E7Sf8KHQFAMaTptBg=;
	b=NrbvcX0uZzvgiMgolBEvmsX/Br4yBcIF+E9vz7OoaW9acNNaIinyYKiHq+Gafn/nRP6F
	 4EDpoKqOHFmLkGoeRkTlVC7GyvY0HxV+Sd20BpMkZ9unNEsPkBXyO7I+rEAUyi6+UH0l8
	 hvdbsfEgl9k2WKqsOzPxxJHOWSrPsZxK45SnxvdN3C/TU4mD8ZJ40YyrD7EukAyV3HoJA
	 x1Z7dO5FzQtlHNgGfN9J0IscfHG0kYcdDcEY7vA6bUT02Swrf4nI2P77oG29phTqOPqzm
	 v0+V9lnUUCyxOmXgZ4SOOmHfMzEALQSFS52dgSwfVbFcqqrDJKhSPYjr2hL85QgHwrg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6x8Uri5;
	arc=none smtp.remote-ip=209.85.210.181
Received: from mail-pf1-f181.google.com (mail-pf1-f181.google.com [209.85.210.181])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47F29606A31F
	for <git@vger.kernel.org>; Fri,  1 Jan 2027 18:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47F29606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=P6x8Uri5
Received: by mail-pf1-f181.google.com with SMTP id d2e1a72fcca58-8e32ddf6faaso5442707b3a.1
        for <git@vger.kernel.org>; Fri, 01 Jan 2027 10:08:06 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798826885; x=1799431685; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OUat/FneDNAICHgtKFPILWhCS5E7Sf8KHQFAMaTptBg=;
        b=P6x8Uri5uV9htsKmUR9j5J2T3+s3Nt6+Jpi1raf3W5D9hFwfzNnrJN+LzuxFgyDJrE
         9TpWfi3uVadZuCxlIihBg8oFfah+uam9TxKgCTDkiPkmJP8cKEx7CiYHFhd6NduJiTRP
         QRjpp3ViGsLXQK9o0qvhMpKiGREyb5H0bgkCvwdJ0mwta9r4kJPqKx77mq91lVdPSkir
         os6S2fi62jYewORYVLwsH2qdJylmRBRvp0+5loCY2qf9N9Mh24nzVfQouOoVN798heDk
         p+1BcE12GVYHIVo16S7AEnJx/08s8XqySrKHtnnRuvuJ6aGKQj0qiPJy+DUTT+6hRrTv
         2HIA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798826885; x=1799431685;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=OUat/FneDNAICHgtKFPILWhCS5E7Sf8KHQFAMaTptBg=;
        b=opdCWaAwgexkdPYDnJhy6vRzQm5eJoRNwhl400NerhStbz3N5gjAjO+NJy5YK7MCDE
         ZZIa3TrcvxBR+Jo265xM5FKPzKyShZB9ougDzouORQjXiq9jN3EOiK/dR2gsAWc+QXtY
         BTPVOoXxhmKaNsVc6qNGIs1qg0XsAFt25eXsEIR6bZRLQXifBfdoxldQ5RJ0k//AQhhP
         C9vhse4xy+UInvHJ60dWqAI0nF9fnQEGixIM+ODKyXANrgadKLNQ97DNM/BwbmgWg4KX
         0w53x9e7CLQopilCL2a1YQU1yU2KgMbYEZLodQ76O5q+HfRX1L4q4CsrcO6uhD6M9/8n
         2IIw==
X-Gm-Message-State: AB4q+uFPPcYexftg2zsYzwKiVvlcjyTgaHOk30xVsiiCMXWvHLGTJyBg
	FWxjqRQ9ywdWmFslfUF25xnfbfQn/vrznroQaLG0xavqE941pu/eE5165ypweOtw
X-Gm-Gg: AZFdTZew/x8sYO0U+NoakZISWFu9CDbN+QI3Jm7JhL5dADurRPtuaOJWMeLcbkUgNRB
	z/VwQc56OMw3zxrqayFdjOy0jaJZdnM8o/o8hCJIngWWLTM4NC001yk5FzvPKStHFUNnB5k9zW9
	HV7wzGPFTsUH4W/1pRqFF4X4rG78ATmKHA1yVzdsJnqts/YfpMOxMUOJvNL0L+fM9EzhGTjR9tQ
	mF8OwM2b4qUfkE4Bhgt5k8xrzg9vZQMRPdkFPHmrCVxIuZlrbSmxUWuTDfFUXqsmCgIzYkXtzss
	8SYzlKXZQ72sFHcReRQ6X+B8QguEu6iq7O4GnVEUstTRU0AlFYPe/BM0j+ttCuNIt4tFYRtHw09
	lasqryhXx/bWcr1fYv93lcGD7BzOPoAtWWlZvN9tP7O50mQIE3sMgwH0uI/VMCbR5gcSJaaO7Ms
	Vfag1BmRWULMcMlliLW/1ag+LTrLFSrtBoJgVTfQtUxXe0pYIIOHCudhQkNrog7LBCALgpX0/Ir
	RqeaZ/eZ9ubOyzyD5z8oDkS31Cpxhd8DMOCRKqmlQTRoEhijMXILJLG0j6Pk7kRDEoAVF/PU7tu
	Btb40RIJhFML9bFOaREiHjYDyGuV3tt0rSlZEkGxVt6OalTuD8K6aR/mGW0H+S4YeAoPtNPI7oL
	8PRULQQ==
X-Received: by 2002:a05:6a00:2291:b0:8e1:8f12:3131 with SMTP id d2e1a72fcca58-8f274d9a4c2mr18477871b3a.9.1798826885368;
        Fri, 01 Jan 2027 10:08:05 -0800 (PST)
Received: from vineet-kernel.. ([27.7.107.200])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8f24628b576sm29350225b3a.44.2027.01.01.10.08.02
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 01 Jan 2027 10:08:05 -0800 (PST)
From: Vineet Thakran <vineet789thakran@gmail.com>
To: git@vger.kernel.org
Cc: Seth Phillips <sethphillips97@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	Elijah Newren <newren@gmail.com>,
	Jiang Xin <worldhello.net@gmail.com>,
	Vineet Thakran <vineet789thakran@gmail.com>
Subject: [PATCH] clone: do not delete files in the work tree that clone did not create
Date: Fri,  1 Jan 2027 18:07:43 +0000
Message-ID: <20270101180743.1824024-1-vineet789thakran@gmail.com>
X-Mailer: git-send-email 2.43.0
In-Reply-To: <CABbF-9Py3QhVqZLZ53V7BKo7pvvFULATNdVLHpd4gRnq115w5Q@mail.gmail.com>
References: <CABbF-9Py3QhVqZLZ53V7BKo7pvvFULATNdVLHpd4gRnq115w5Q@mail.gmail.com>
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

When clone fails before checkout, remove_junk() removes the work tree
recursively. Clone has put nothing there but ".git" at that point, so
anything else in it was written by somebody else while the clone was
running, and it is lost.

Remove only what clone created: the git directory, and the ".git" file
with --separate-git-dir. Then remove the work tree with rmdir() if clone
created it, and warn if that fails. As a pre-existing empty directory no
longer has its contents removed, remove ".git" in it entirely.

Files that are added inside the new git directory are still removed.

Reported-by: Seth Phillips <sethphillips97@gmail.com>
Signed-off-by: Vineet Thakran <vineet789thakran@gmail.com>
---
 builtin/clone.c               | 16 +++++++++++-----
 t/t5600-clone-fail-cleanup.sh | 32 ++++++++++++++++++++++++++++++++
 2 files changed, 43 insertions(+), 5 deletions(-)

diff --git a/builtin/clone.c b/builtin/clone.c
index 3df93a3f2a..e3d4b3d366 100644
--- a/builtin/clone.c
+++ b/builtin/clone.c
@@ -418,6 +418,7 @@ static const char *junk_work_tree;
 static int junk_work_tree_flags;
 static const char *junk_git_dir;
 static int junk_git_dir_flags;
+static char *junk_gitlink;
 static enum {
 	JUNK_LEAVE_NONE,
 	JUNK_LEAVE_REPO,
@@ -449,10 +450,13 @@ static void remove_junk(void)
 		remove_dir_recursively(&sb, junk_git_dir_flags);
 		strbuf_reset(&sb);
 	}
-	if (junk_work_tree) {
-		strbuf_addstr(&sb, junk_work_tree);
-		remove_dir_recursively(&sb, junk_work_tree_flags);
-	}
+	if (junk_gitlink)
+		unlink(junk_gitlink);
+	if (junk_work_tree &&
+	    !(junk_work_tree_flags & REMOVE_DIR_KEEP_TOPLEVEL) &&
+	    rmdir(junk_work_tree) && errno != ENOENT)
+		warning_errno(_("could not remove work tree dir '%s'"),
+			      junk_work_tree);
 	strbuf_release(&sb);
 }
 
@@ -1193,8 +1197,10 @@ int cmd_clone(int argc,
 		if (real_dest_exists)
 			junk_git_dir_flags |= REMOVE_DIR_KEEP_TOPLEVEL;
 		junk_git_dir = real_git_dir;
+		if (work_tree)
+			junk_gitlink = mkpathdup("%s/.git", work_tree);
 	} else {
-		if (dest_exists)
+		if (dest_exists && !strcmp(git_dir, dir))
 			junk_git_dir_flags |= REMOVE_DIR_KEEP_TOPLEVEL;
 		junk_git_dir = git_dir;
 	}
diff --git a/t/t5600-clone-fail-cleanup.sh b/t/t5600-clone-fail-cleanup.sh
index 34b3df4027..0f7944480d 100755
--- a/t/t5600-clone-fail-cleanup.sh
+++ b/t/t5600-clone-fail-cleanup.sh
@@ -106,4 +106,36 @@ test_expect_success 'transport failure cleans up directory' '
 	test_path_is_missing broken-clone
 '
 
+test_expect_success 'failed clone keeps files it did not create' '
+	test_when_finished "rm -rf src.git dst dst-git" &&
+	git init --bare src.git &&
+	test_must_fail git clone --no-local \
+		-u "f() { >dst/notes; return 1; }; f" \
+		src.git dst &&
+	test_path_is_file dst/notes &&
+	test_path_is_missing dst/.git
+'
+
+test_expect_success 'failed clone into empty directory keeps files it did not create' '
+	test_when_finished "rm -rf src.git dst dst-git" &&
+	git init --bare src.git &&
+	mkdir dst &&
+	test_must_fail git clone --no-local \
+		-u "f() { >dst/notes; return 1; }; f" \
+		src.git dst &&
+	test_path_is_file dst/notes &&
+	test_path_is_missing dst/.git
+'
+
+test_expect_success 'failed clone --separate-git-dir keeps files it did not create' '
+	test_when_finished "rm -rf src.git dst dst-git" &&
+	git init --bare src.git &&
+	test_must_fail git clone --no-local --separate-git-dir dst-git \
+		-u "f() { >dst/notes; return 1; }; f" \
+		src.git dst &&
+	test_path_is_file dst/notes &&
+	test_path_is_missing dst/.git &&
+	test_path_is_missing dst-git
+'
+
 test_done
-- 
2.43.0

