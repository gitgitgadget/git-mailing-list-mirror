Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796835097;
	b=QrhMXBeTRdAGBzJlPwQNzynKIEi9YDrJmfZYq3moSy+pzNWB/i+NvVL9HvhGFcI1DiVY
	 Z7w+iGkN1D2DCcrvSbF1U5pAO0RvXtLrf6Q5JP4ZTvkC2IvHulZIn/CA5pby0q5gW9pZR
	 CzD2lB645SYtmr2l0zdIvz3zqyGOJ+zAYiGT5cMg1zI+uCvHxFdVlRqEUBoitWfWa+Gre
	 hIYNXw4nQq8Z5V9q8w94sk7ROo8P1H0HOngyiCFaxNmAQrTOiETvfC9bFjOO09I4P+3ps
	 bZfWw2kHtsKlzfRoAg+vTdYuHsKge9eAXdEgfVUpQkTmMzLcPMK4yBWIIAuaFAPrvPQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796835097;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=ubTL17XQ/QqLhBst6JkeoZlK/3D8GgaEPFZBtYQuHGk=;
	b=4z3NRxSG28Zn3VUxokk/Xeurk8c8RiahgcSaDrzlS07w9++9AWocGMTqxD4YQQoncu6c
	 37ovE9mEXvEMrTtCLpovxYPbGzwNDPbkg6V3Ko3vSSQfvvjaD2Lpksga6aPrQqSKPDwHx
	 tMcQFsMsWZzBRKNszC4rtuAmHhwUWTZxgNw+CYkh329gS4NU3Wp4B0J0DtGM59FIXq2As
	 nUCI4HmHGchs0Tn+LiQbintkmlgS21uG66UVVI4CSA384Z0vEt/QgfT4aamlXyFi8ZQkF
	 Z0Ta3Xsn1g3hwBpJkcsrav/oqC1r4olhpoXECek0966dd2a1OBVtolc/rRE/Zg4Q4Qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMO1uvQv;
	arc=none smtp.remote-ip=209.85.167.171
Received: from mail-oi1-f171.google.com (mail-oi1-f171.google.com [209.85.167.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1E024606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 16:51:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1E024606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=LMO1uvQv
Received: by mail-oi1-f171.google.com with SMTP id 5614622812f47-51f2e9e6987so17285b6e.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 08:51:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796835096; x=1797439896; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=ubTL17XQ/QqLhBst6JkeoZlK/3D8GgaEPFZBtYQuHGk=;
        b=LMO1uvQvQeyv4r4oWM/Jr2mHDEx98ef8EbRDh1+FGdSKSW8BV1v0nHHz/TMbD/r6lY
         CJAz0YCQd6ScO+qxyT47Ez8not82mXOvhz4u52TuL1WHI78AjZSO1QfrwCBIiIYn27aH
         GVRra8W4dBmRLFt2joyGPY9cR81h06lWSAZD/foLVnC/ttorxxT/em8GknLhb3pvYIVy
         0lI+zUsAGJhatKPYOYsUpnuMALyjTqPa86DZ5Vg5j+iCovwcsNezsFr74a4aeTsAifyM
         nFkdo72xk1Z4Hm93x0D3UGKBXp0VtSdZXqHRktangiuBHkyofUvEZJfQeyZoCGGuoKA8
         cPZw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796835096; x=1797439896;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=ubTL17XQ/QqLhBst6JkeoZlK/3D8GgaEPFZBtYQuHGk=;
        b=ksfWxIWJc8ChFIa5kMCXl3V9dvNfphfFcR254o7g6ypKhY7nhHznB/j5xQCHu98+6v
         uW6YGrlZsdLxxv+OJqPhriZvA/ITj3ZRVHKe88GEP3Hi+sJ5GEjvnROO3gFb6xDKg8MF
         0+7VCquPpv4ahKpK1sJw9HK65W7k/jj3Fnxfu7NSDrzi/Tw6I4TNsh8ipRXVRGAHEK8e
         n8FoVD1QRovDxv22/Hn5N25qwNEzHaTaWquRztlE1VvU2AWZzlzINfzLS4+kyXsBph6L
         T8D7Vrvma5Ejo3CshGhMfhWerNUfYinPfuH5u6DwYs9eY2VPsUMRaUcS9JhXBplUp2m8
         0vXg==
X-Gm-Message-State: AB4q+uHQlHg3+T6ZU3N7ret1hFPLjpzIqPHrIIuczAnwcp+TbE7530ga
	72GBBuHX5B7/+IeRYvNaEkhEMZ2uJ15qbley8uUqcVR/AfCdZLBpJRRuK9tOJA==
X-Gm-Gg: AZFdTZeT5coUAwg/Qxkr8h6fMjREYtux2RegsRWk6CZqzaRi7GOt0nQhIVc3hpykQ7i
	9OkGnDAlR4GqOIoMqEew2QRzYRVilav4KfnUnFxDhi0X+ncWD8VlQj9pwhXFtrEHKauO41DvTMe
	dEAUTvn6caPfq4RoZ/nE31YdU5/pQXMN7IYFNAT472S2ObO4Ux9BCZDFNX45QhnzI9qB6kCrJaA
	0bQ2opkKIb6mkQp+hEVjpgONgo/AD5m68peiITlvzKGGa+vt2rP7zYWyRXU9fo1x4uTi95QPn5h
	o62ZXaTOXXmhxk5CaFLlMPj1us/wUsyYv+nv1QQkV6ioexe16EwSsantCroBC+fr9tAx3ChtFL0
	z3SGY9oDwScR+ZPzYYa4PFJjs6xNRSOx4cdVNBfay5ptMd7DAw5bXFar0odHL5Me+SoNMLSOchi
	Xy4eaXO0trXjNn/5EgBx/3f/caXFvEiDb2wS70cLfWydv06x4JwJ7GSKrLf3JFcFScZ/o7C63HD
	A0upTn1X0/4D2ZTdFrjzS39jmrdj1WqugTh1PH4vTpd8TocDFkzznbWvo1/gUBSCnrQI0V+M5/w
	4aJeXCUauBZzwG8Woo5iwAcf80HiiUFjWg==
X-Received: by 2002:a05:6808:11cb:b0:544:9281:a3a9 with SMTP id 5614622812f47-57faacc8dadmr33197b6e.19.1796835095572;
        Wed, 09 Dec 2026 08:51:35 -0800 (PST)
Received: from [127.0.0.1] ([74.249.181.204])
        by smtp.gmail.com with ESMTPSA id 5614622812f47-57f960d276csm1935414b6e.17.2026.12.09.08.51.33
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 08:51:34 -0800 (PST)
Message-Id: <pull.2346.v2.git.1796835092723.gitgitgadget@gmail.com>
In-Reply-To: <pull.2346.git.1796244340074.gitgitgadget@gmail.com>
References: <pull.2346.git.1796244340074.gitgitgadget@gmail.com>
From: "Daniel Fox via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 16:51:32 +0000
Subject: [PATCH v2] clone: pass work tree to repack child of --dissociate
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
Cc: Daniel Fox <danudey@me.com>,
    Daniel Fox <danudey@me.com>

From: Daniel Fox <danudey@me.com>

After "git clone --dissociate" copies the borrowed objects,
dissociate_from_references() runs "git repack -a -d" in a child
process. init_db() exports GIT_DIR, so the child inherits it.
GIT_WORK_TREE is not exported. With GIT_DIR set and no
GIT_WORK_TREE, the child treats its current directory as the top of
the work tree. That directory is the one clone was run from, which
is usually the parent of the new work tree.

Repack itself does not care about the work tree, but it reads the
index. When core.fsmonitor is enabled, reading the index can start
the fsmonitor daemon implicitly. That daemon then watches the wrong
directory and never sees the cookie files that clients create in
the real work tree. As a result, every fsmonitor query in the new
clone waits for the cookie timeout.

When we have a work tree, export it to the child as GIT_WORK_TREE.

Signed-off-by: Daniel Fox <danudey@me.com>
---
    clone: pass work tree to repack child of --dissociate
    
    Changes since v1:
    
     * Split the overly long test_when_finished line in the new t7527 test
       into two calls, as Junio pointed out. No code changes.

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2346%2Fdanudey%2Ffsmonitor-clone-dissociate-worktree-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2346/danudey/fsmonitor-clone-dissociate-worktree-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2346

Range-diff vs v1:

 1:  f4519e364a ! 1:  ddc4b99cdb clone: pass work tree to repack child of --dissociate
     @@ t/t7527-builtin-fsmonitor.sh: test_expect_success MINGW,SHORTNAMES 'implicit dae
       '
       
      +test_expect_success 'clone --dissociate starts daemon on the new work tree' '
     -+	test_when_finished "stop_daemon_delete_repo dissociate/clone; rm -rf dissociate dissociate.trace" &&
     ++	test_when_finished "rm -rf dissociate dissociate.trace" &&
     ++	test_when_finished "stop_daemon_delete_repo dissociate/clone" &&
      +
      +	git init dissociate/src &&
      +	test_commit -C dissociate/src file &&


 builtin/clone.c              | 11 +++++++++++
 t/t7527-builtin-fsmonitor.sh | 25 +++++++++++++++++++++++++
 2 files changed, 36 insertions(+)

diff --git a/builtin/clone.c b/builtin/clone.c
index ac40250d25..f10f95e017 100644
--- a/builtin/clone.c
+++ b/builtin/clone.c
@@ -851,6 +851,17 @@ static void dissociate_from_references(void)
 
 		cmd.git_cmd = 1;
 		cmd.no_stdin = 1;
+		/*
+		 * We export GIT_DIR but not GIT_WORK_TREE, so without this
+		 * the child would treat our cwd (the parent of the new
+		 * work tree) as its work tree.  That matters because
+		 * "repack" reads the index, which can auto-start the
+		 * fsmonitor daemon, and it would then watch the wrong
+		 * directory.
+		 */
+		if (the_repository->worktree)
+			strvec_pushf(&cmd.env, "%s=%s", GIT_WORK_TREE_ENVIRONMENT,
+				     the_repository->worktree);
 		strvec_pushl(&cmd.args, "repack", "-a", "-d", NULL);
 		if (run_command(&cmd))
 			die(_("cannot repack to clean up"));
diff --git a/t/t7527-builtin-fsmonitor.sh b/t/t7527-builtin-fsmonitor.sh
index 86195770e9..93bd58c874 100755
--- a/t/t7527-builtin-fsmonitor.sh
+++ b/t/t7527-builtin-fsmonitor.sh
@@ -304,6 +304,31 @@ test_expect_success MINGW,SHORTNAMES 'implicit daemon stop (rename GIT~2)' '
 	verify_implicit_shutdown test_implicit_1s2
 '
 
+test_expect_success 'clone --dissociate starts daemon on the new work tree' '
+	test_when_finished "rm -rf dissociate dissociate.trace" &&
+	test_when_finished "stop_daemon_delete_repo dissociate/clone" &&
+
+	git init dissociate/src &&
+	test_commit -C dissociate/src file &&
+	git clone dissociate/src dissociate/ref &&
+
+	# "--dissociate" runs "git repack" in a child process, which
+	# reads the index and so implicitly starts the daemon.  That
+	# daemon must watch the new work tree, not the directory clone
+	# was run from; otherwise it never sees its own cookie files
+	# and every query waits for the cookie timeout.
+	(
+		cd dissociate &&
+		GIT_TRACE_FSMONITOR="$TRASH_DIRECTORY/dissociate.trace" &&
+		export GIT_TRACE_FSMONITOR &&
+		git -c core.fsmonitor=true clone --reference ref --dissociate \
+			"file://$TRASH_DIRECTORY/dissociate/src" clone &&
+		git -C clone fsmonitor--daemon status &&
+		test-tool -C clone fsmonitor-client query --token 0 >/dev/null
+	) &&
+	test_grep ! "cookie_wait timed out" dissociate.trace
+'
+
 test_expect_success 'cannot start multiple daemons' '
 	test_when_finished "stop_daemon_delete_repo test_multiple" &&
 

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
