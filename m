Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521672;
	b=BpMGIXEDqLTCkx6IvNGzsYv0aBu5KlBVuBg2mmSPiRZLN4VcbPIiKO7/JD+Lc6lb7+Y4
	 XhZy9Ul73hdB/fbetpuKMivomiB2+ccdWqIDQfWOWqVPAKPIHS/LHuun8U/2voE9Iifcw
	 /mGkaI6P77nmg+a89gZtII6q1J5Z3zQ6UlNckTYkuUj3NfpWpGBh1eLSM/L3sfoWbXTT3
	 R2qBFNVMeXTLdG8KeRh7817NE4dZek+NtOPvqZ/VyD8CEHog8YwaHTRARl1YP7ONylrWG
	 RZ4J4s+fdcqcqI9h6FYxCTqvzHjts09NR8kOretpjTwaJ9Go6EPg0cg6fwo6NmgJPRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521672;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=Sfjmcg/PLytKUA1Ix/8diG+cOK8VMlFVpZUbxj5eFM4=;
	b=znw8lRTXKO2mxADoSCZ6w+nJfNpDreLusRyJ3heXcc0/frzW4uL5hqPssI0ZokvdR9ON
	 S4sYI2SPDz5nGz7/tXG7ZqlQotqNe2RY2DT/ekZ9xeIY8emr+tcunGTEnAwQyA61B11Up
	 OCpgLujxeeRf81cbgf7+95jPhNKxRoBScA7KhYJBFCPCV8MGl3vAcElIsXbtbnBKfjXER
	 Egy21kzXwZNIb/DfCW39r/g7RqyPlmC9wQDL+yJ4q3zxUSH71l1CDaGTb3BKR/C8xFflM
	 v9atk58Slb2Wsm9WyNpExQevpc9jUWPTIQfe4cTbcsRI32TlnpLM/Pfr0kUVlwGiElw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxizUbc6;
	arc=none smtp.remote-ip=209.85.210.41
Received: from mail-ot1-f41.google.com (mail-ot1-f41.google.com [209.85.210.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 165E2606A32D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:34:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 165E2606A32D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xxizUbc6
Received: by mail-ot1-f41.google.com with SMTP id 46e09a7af769-864d8135184so471479a34.2
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:34:31 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521671; x=1798126471; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Sfjmcg/PLytKUA1Ix/8diG+cOK8VMlFVpZUbxj5eFM4=;
        b=xxizUbc6Ld8EOlfxQv/Ci6EF9RgCXsp4IXplv9cJwTw8NOVBxk1zRgaiWzDmGebqy8
         MhKp2PQd1+2J87dMXhm2kcrXVvVVx7KOXn9aH3pXfATkW/9Fo6gKJ/wu4tqJgepQJYbv
         qvQzF/A4lBDoMKGZVeAVNRQBZGOIwpFo9uOwVG/0nuRr2PxJMAFQvvHLGCdqmP1CIKbI
         D+B2MBv0lfM4hNUd+kWvPLTJNIzWedu3UqGZwbuxdt7aN6VVGflDbOjvzXcQI7n+hrMU
         h0KcDUH6W22K+aNTddwNidAZEWEoQKh9cwhgXd5A1vIAYzkTj4kaJ1nqBM/hyRkbAHwx
         e4YQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521671; x=1798126471;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Sfjmcg/PLytKUA1Ix/8diG+cOK8VMlFVpZUbxj5eFM4=;
        b=iPFneIF/X8F6SBvJa3lXsYbhiHzkViKejJLGkeKt1UNfQJe65M99+sJixaczX2bOgP
         iPkD3w989NqOJlWOqzrt7J93mwgxw7DvR1XsrTb5TS4pjld5u5yyzy8No+Y3Nk1lx9oC
         AxniGCk0nOUsICSzQ5YLYrjV9bc4mB1md21yjefvKiY49vnjA2r3ZXpDpq9XHlPitxAa
         xUys0J0trkdDjBTY6R0JIxuPV/j6ilJrHEWGA59dXHlp758U+wK+r+3MsBwto2hbuphU
         lSWZDHMUFOglmwYwgG7qcNEdXIFsKBUvJ3pscDVDPzWGlPXGBQ8zAunOG8lwxbKAC/UC
         Kwxw==
X-Gm-Message-State: AB4q+uH54bpcbCJVVEcc6gk12lCNvZ8PEJrG76ttf4IjdWQxt/G+W+gF
	M7aO78axa3oZBQ1/Dp+NjWBfnoVf9D2lY3jtnaqxRjzSO9+xTsqOdUP5
X-Gm-Gg: AZFdTZfcaKQDf+Dm8PR/3ah+n1jv5Yym05kKj1i7aQNrUfTIg1SexNg4JP9bUHJElQK
	IBqwvOVu5UcSqYBgeGhfVwzwxwbmcCmFZNApVksf6Xoy5YoAQrsL+KHGzzkBdVnTxz7hD9EG3X0
	ChnG2Jmphj7mjEKqjoA+Z9sEZBgNLLFc/Ed3/tizvI2QWyuG/h/Z7/OagHQ7Vbi3mtHKJ6g0sBn
	Elhc9HJMiGRPrm79zHi4qjYVF8oTsGDykB1wkzEsdHvm9lIJoeHCA0rfO6ztP58RPhptqnNitya
	oa1ubAIdQsENZ0MeVJQj3XfnGLr5cFeKhlPuwI5ypLcSI37gV063ANv2UPKsZRVTFl3iGlTXRdF
	XmqImKWYBdnRJQdeunoyVSsIMOazDmsDJwmEjCmiUN11n7WevD/YEG4Heqz2UmDw8VUNVpy5orh
	Z843dkNXmIGXSgOKNbyx7I/U2QpKQAHVEzkQlQT9DuTC+PU7g/2yFmSyYx5Q3F8kp8vRy++Xthm
	lv4N0hp+4E9cRDTJIIsUdO81fk+JF/I64Dg58mxKUbr
X-Received: by 2002:a05:6830:2e10:b0:866:13c6:1fb3 with SMTP id 46e09a7af769-8663041e788mr1540294a34.17.1797521670877;
        Thu, 17 Dec 2026 07:34:30 -0800 (PST)
Received: from [127.0.0.1] ([20.84.151.162])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-86618ab6da5sm5972287a34.0.2026.12.17.07.34.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:30 -0800 (PST)
Message-Id: <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 15:34:24 +0000
Subject: [PATCH v4 0/5] worktree repair: avoid breaking unrelated .git file and gitdir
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
Cc: Eric Sunshine <sunshine@sunshineco.com>,
    Caleb White <cdwhite3@pm.me>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

git worktree repair does not sufficiently validate the cross-references
between a linked working tree and its administrative data before repairing
them. This can cause the repair to modify the wrong .git file or gitdir in
certain situations.

This patch series addresses these issues by validating the worktree ID and
the inferred gitdir path before modifying the cross-references.

I have rebased this series onto Git 2.98-rc2 and made a few refinements
after another self-review. Could someone please take another look?


Changes in v4
=============

 * Rebased onto Git 2.98-rc2.
 * Simplified the comment for infer_backlink() to describe what the function
   actually does.
 * Consolidated the error handling when no backlink can be inferred, while
   preserving the existing error conditions and distinct error messages.
 * Simplified the explanation of why the inferred backlink takes precedence
   over the backlink from the .git file.

The first four commits are unchanged.

Yoichi NAKAYAMA (5):
  worktree repair: align .git file handling with repair_gitfile()
  worktree repair: centralize inferred backlink selection
  worktree repair: use read_gitfile_raw() in infer_backlink()
  worktree repair: reduce .git file reads
  worktree repair: avoid breaking unrelated .git file and gitdir

 t/t2406-worktree-repair.sh |  57 +++++++++++--
 worktree.c                 | 160 ++++++++++++++++++++++---------------
 2 files changed, 148 insertions(+), 69 deletions(-)


base-commit: 2b8f67cf026274450a444a363100d33b45040298
Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2225%2Fyoichi%2Fworktree-repair-keep-unrelated-gitfile-v4
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2225/yoichi/worktree-repair-keep-unrelated-gitfile-v4
Pull-Request: https://github.com/gitgitgadget/git/pull/2225

Range-diff vs v3:

 1:  e336afa029 = 1:  c234a53ab0 worktree repair: align .git file handling with repair_gitfile()
 2:  86021f31af = 2:  5c2bcc2cfb worktree repair: centralize inferred backlink selection
 3:  7087e829bb = 3:  273103386c worktree repair: use read_gitfile_raw() in infer_backlink()
 4:  e35285a4ea = 4:  08dd4a70de worktree repair: reduce .git file reads
 5:  f1d5c7b5f7 ! 5:  39b747bd81 worktree repair: avoid breaking unrelated .git file and gitdir
     @@ worktree.c: done:
       }
       
       static void repair_noop(int iserr UNUSED,
     +@@ worktree.c: static int is_main_worktree_path(struct repository *repo, const char *path)
     + }
     + 
     + /*
     +- * If both the main worktree and linked worktree have been moved, then the
     +- * gitfile /path/to/worktree/.git won't point into the repository, thus we
     +- * won't know which <repo>/worktrees/<id>/gitdir to repair. However, we may
     +- * be able to infer the gitdir by manually reading /path/to/worktree/.git,
     +- * extracting the <id>, and checking if <repo>/worktrees/<id> exists.
     ++ * Try to infer the backlink by extracting the worktree ID from
     ++ * the .git file and checking whether the corresponding worktree's
     ++ * Git directory exists in this repository.
     +  *
     +  * Returns -1 on failure and strbuf.len on success.
     +  */
      @@ worktree.c: static ssize_t infer_backlink(struct repository *repo,
       			      const char *dotgit_contents,
       			      struct strbuf *inferred)
     @@ worktree.c: static ssize_t infer_backlink(struct repository *repo,
       }
       
      @@ worktree.c: void repair_worktree_at_path(struct repository *repo,
     + 		strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
     + 	}
     + 
     +-	if (!is_git_directory(backlink.buf) && !inferred_backlink.len) {
     ++	if (!inferred_backlink.len) {
     + 		fn(1, dotgit.buf,
     ++		   is_git_directory(backlink.buf) ?
     ++		   _("unable to locate repository; .git file is not for a linked worktree") :
     + 		   _("unable to locate repository; .git file does not reference a repository"),
       		   cb_data);
       		goto done;
       	}
     -+	if (!inferred_backlink.len) {
     -+		fn(1, dotgit.buf,
     -+		   _("unable to locate repository; .git file is not for a linked worktree"),
     -+		   cb_data);
     -+		goto done;
     -+	}
       
       	/*
     - 	 * If we got this far, either the worktree's .git file pointed at a
     -@@ worktree.c: void repair_worktree_at_path(struct repository *repo,
     - 	 * in the *original* repository, not in the "copy" repository).
     - 	 * Therefore, we prioritize inferred_backlink over backlink.
     +-	 * If we got this far, either the worktree's .git file pointed at a
     +-	 * valid repository (i.e. is_git_directory() returned true) or
     +-	 * the .git file did not point at a repository but we were able to
     +-	 * infer a suitable new value for the .git file by locating a
     +-	 * .git/worktrees/<id> in *this* repository corresponding to the <id>
     +-	 * recorded in the worktree's .git file.
     +-	 *
     +-	 * Even if the worktree's .git file pointed at a valid repository,
     +-	 * it doesn't always mean that the backlink is correct. For example,
     +-	 * the user might have *copied* the main and linked worktrees to a
     +-	 * new location as a unit rather than *moving* them (the copied
     +-	 * worktree's .git file actually points at the .git/worktrees/<id>
     +-	 * in the *original* repository, not in the "copy" repository).
     +-	 * Therefore, we prioritize inferred_backlink over backlink.
     ++	 * Even if the worktree's .git file points to a valid repository,
     ++	 * the backlink may still be wrong. For example, when the main
     ++	 * and linked worktrees are copied together, the copied worktree's
     ++	 * .git file still points to the original repository. Therefore,
     ++	 * prefer inferred_backlink over backlink.
       	 */
      -	if (inferred_backlink.len && fspathcmp(backlink.buf, inferred_backlink.buf))
      +	if (fspathcmp(backlink.buf, inferred_backlink.buf))

-- 
gitgitgadget
