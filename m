Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797521674;
	b=p9d4b+G2obnZyoUxAl57G0brjjRRqMW3zHe5Te1AEOJK0VMWxHfnluItPefWmWdrm6Gy
	 aWj4AVR6eY7cLJ3OQCZoAHZKZ7Ni/iaMTgs+lhE+c9UmHr7J2KTvJqowuCi80RsRBPvOs
	 eqtbZuU9n6sWhItgDGjtP2lybUooFD9WgnkRyxmnFWbz40KMHnEPqVvD2h0Ql2rulSRRM
	 Es2kqreaJSyyisrjVw7+sc9dVXnnTly+D6bIgCtOsnRU/H3MT6pXRN1e4xATnNXnKpNBZ
	 +CKlYaLYg1Mg3LX4DuR8QN4NI4muVNEIrCpz86QbdOJYF/ghuLqMC9LthVoeSU5eBrg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797521674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=dcEtbD53fE6aw/sX0nWRbcP1lf/cymsU6jJSxbot0k8=;
	b=LXeTM3BUv4AU2d6EKlAtJBKazy0dWY816p+8jnExQ23Ff4qIzF0MpMNQrdu+2KfEbN2c
	 2VABsIhHo9Mgufmud7BY8upcrHVKcPksQluWs1gV6mg4YxAqp0Hn3/cw+OvhV1ipQs9Bt
	 Byhq0pQMItl1tyYz3PXbrULNR5zRV+5xnRQhX1yJx8Kzu5mS4GdCCsqZwI5cTF2vDkIS8
	 GI4ytn5na/MxkuWiQ+4hKPwdVbr5LEru9D096eIiLR42GW1qrEFg03iF5hD/CBwz10mxT
	 llen/FBumswOye+1THkVzvQUJsNhdJDJffW8h14kloJSmul7Azzw8V4T/AVJjVpWpUw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="SiN/SA3t";
	arc=none smtp.remote-ip=209.85.161.48
Received: from mail-oo1-f48.google.com (mail-oo1-f48.google.com [209.85.161.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DF4E3606A682
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:34:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DF4E3606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=SiN/SA3t
Received: by mail-oo1-f48.google.com with SMTP id 006d021491bc7-717080a2d50so974049eaf.0
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:34:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797521673; x=1798126473; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=dcEtbD53fE6aw/sX0nWRbcP1lf/cymsU6jJSxbot0k8=;
        b=SiN/SA3tWvtCxwlD+6f+4c0cYmihhO/N0evXLFlPIgEA6kt7lOj0WKkgMZLun+COJQ
         QsEcmXz7UdMSvAq02ZeMcMfplefmyy5AVcZSm5bkQvwYi5MCVb9ZNRLV6sOY7uKrox/D
         uRYnfsejS66q/SepPX/knOTe0O0Q48pjhDB2368GhXZDXr6jIcE43yNKhbv/wG6G6Bjc
         jyS+0++eyxtQU1GBT5Cz0L2kFKnXRjlzYowQBw6INPUPhE1AwagdYaYiO+SCgq/5miK+
         r1QRwq+DfnuLNGm06I7FQbrgABdjbeD+kSTA/CEkpV7FyjCvqpbqTjOg2sxtAlIJhohL
         Wt5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797521673; x=1798126473;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=dcEtbD53fE6aw/sX0nWRbcP1lf/cymsU6jJSxbot0k8=;
        b=wSfLAdQZuxXb2W3xfKBoiqVVKWomZQtvUMILopBAes1tXmCd5aNxEq49OjSaqPETTm
         ThDy7dlCqJ8XY/uYKWLk72V4K5+6rhDVAvwLcrvuFEDtd7glAlens2JfCLZsnRfvbxyT
         CHpDX0xHQYrLbdKDDn83fEvZSFCBvZgxwe/k9iV3b6X9aLZC5eDlo5Y6VhVt21eNLxuh
         dWz8ve4/sXzeOtpy3Mjm0CW0la4+sGlJMeuxooDzKQWhCNiF9lmtQgnjl9GyKIHAW/KG
         fLGgj2RDBlvWWVEVZVMu6jWPdVtqg1+PgQagZrWa1vzitSZyWqGxOYKMKT9Ch658YEbk
         6JoA==
X-Gm-Message-State: AB4q+uEX+owOfewC+Iqs0CyIPxGB9SBobS/A0sTxxoKG6t02BSPtgTuj
	uiYI8O8r7D+H41Yfb9sBpR05aVOCm1A1YmHPeNH8sOmbXym8dnqIfufz
X-Gm-Gg: AZFdTZcAV74EtpgUl/2wGClE31ReClcbLOLaFWVP6HKN76JMuc4Qlgeo/iJ8e/bdq+T
	Lb7RaUhQZu5i8lMWSc94dqTWliJyVhAOZYrScYJ5x1RUSIJWEUWqPOIw8wTZgh4mra+Hx6R1j8l
	Xz1/F7YmQQcqB9Maqo3U7eofN5TUlOp/qwRHa6X54wvqBk2CAPuJAWalU812g2Z9xW1AoBIHsRp
	QLgoEhB1+9FO7UhNNFMqwa63vmaA8ywG4uzaYZzbjfyWmbFd7i+XZsNnY3hpbc/L+heXrEpqpeo
	tXsvt/Dn0xoHxElizNlMtlS3wUFXTwRy3++4LPRFC45mjCFlQ9hKwGVQNd4kuQJo2nMalZCm9HE
	iNBNpgKROXckmySew+f8dBC4Z6bunNBXK0IScHugxI4PfBL5NSPWYUtMe59cspTXx7GZBY4H9wa
	TtvyIIczG/kkjsOde5s25JmelG+tGUUbx04vfJ79qRNw2xhTa87ywrBh+To7cqFObsIghEa0Efq
	UwVGg1i4sG2Mis3kGdGOKzEHnP6/2HZbE4UjayIofN5
X-Received: by 2002:a05:6820:1f04:b0:728:8d4d:45a1 with SMTP id 006d021491bc7-7288d4d495emr471289eaf.78.1797521672842;
        Thu, 17 Dec 2026 07:34:32 -0800 (PST)
Received: from [127.0.0.1] ([20.84.151.162])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-50dbecbdbd7sm648683fac.7.2026.12.17.07.34.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:34:32 -0800 (PST)
Message-Id: <c234a53ab0f2cf6bc6738f36b1f96a219cb0e74c.1797521669.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
References: <pull.2225.git.1789269613.gitgitgadget@gmail.com>
	<pull.2225.v4.git.1797521669.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 17 Dec 2026 15:34:25 +0000
Subject: [PATCH v4 1/5] worktree repair: align .git file handling with
 repair_gitfile()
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
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

Use read_gitfile_raw() instead of read_gitfile_gently() in
repair_worktree_at_path(), moving path resolution and repository
validation to the caller. This makes .git file handling consistent
with repair_gitfile() and avoids using the non-reentrant
read_gitfile_gently().

A subsequent commit will update infer_backlink() to use
read_gitfile_raw() as well.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 worktree.c | 40 ++++++++++++++++++++++++++++------------
 1 file changed, 28 insertions(+), 12 deletions(-)

diff --git a/worktree.c b/worktree.c
index 62b866c1a1..939e623625 100644
--- a/worktree.c
+++ b/worktree.c
@@ -840,7 +840,7 @@ void repair_worktree_at_path(struct repository *repo,
 	struct strbuf inferred_backlink = STRBUF_INIT;
 	struct strbuf gitdir = STRBUF_INIT;
 	struct strbuf olddotgit = STRBUF_INIT;
-	char *dotgit_contents = NULL;
+	struct strbuf contents = STRBUF_INIT;
 	const char *repair = NULL;
 	int err;
 
@@ -858,14 +858,26 @@ void repair_worktree_at_path(struct repository *repo,
 
 	infer_backlink(repo, dotgit.buf, &inferred_backlink);
 	strbuf_realpath_forgiving(&inferred_backlink, inferred_backlink.buf, 0);
-	dotgit_contents = xstrdup_or_null(read_gitfile_gently(dotgit.buf, &err));
-	if (dotgit_contents) {
-		strbuf_addstr(&backlink, dotgit_contents);
-	} else if (err == READ_GITFILE_ERR_NOT_A_FILE ||
-			err == READ_GITFILE_ERR_IS_A_DIR) {
-		fn(1, dotgit.buf, _("unable to locate repository; .git is not a file"), cb_data);
+	err = read_gitfile_raw(&contents, dotgit.buf);
+	if (!err) {
+		const char *dotgit_contents = contents.buf;
+		if (is_absolute_path(dotgit_contents)) {
+			strbuf_addstr(&backlink, dotgit_contents);
+		} else {
+			strbuf_addbuf(&backlink, &dotgit);
+			strbuf_strip_suffix(&backlink, ".git");
+			strbuf_addstr(&backlink, dotgit_contents);
+			strbuf_realpath_forgiving(&backlink, backlink.buf, 0);
+		}
+	}
+	if (err == READ_GITFILE_ERR_NOT_A_FILE ||
+	    err == READ_GITFILE_ERR_IS_A_DIR) {
+		fn(1, dotgit.buf,
+		   _("unable to locate repository; .git is not a file"),
+		   cb_data);
 		goto done;
-	} else if (err == READ_GITFILE_ERR_NOT_A_REPO) {
+	} else if (!err && !is_git_directory(backlink.buf)) {
+		strbuf_release(&backlink);
 		if (inferred_backlink.len) {
 			/*
 			 * Worktree's .git file does not point at a repository
@@ -876,11 +888,15 @@ void repair_worktree_at_path(struct repository *repo,
 			 */
 			strbuf_swap(&backlink, &inferred_backlink);
 		} else {
-			fn(1, dotgit.buf, _("unable to locate repository; .git file does not reference a repository"), cb_data);
+			fn(1, dotgit.buf,
+			   _("unable to locate repository; .git file does not reference a repository"),
+			   cb_data);
 			goto done;
 		}
-	} else {
-		fn(1, dotgit.buf, _("unable to locate repository; .git file broken"), cb_data);
+	} else if (err) {
+		fn(1, dotgit.buf,
+		   _("unable to locate repository; .git file broken"),
+		   cb_data);
 		goto done;
 	}
 
@@ -926,12 +942,12 @@ void repair_worktree_at_path(struct repository *repo,
 					     gitdir.buf, use_relative_paths);
 	}
 done:
-	free(dotgit_contents);
 	strbuf_release(&olddotgit);
 	strbuf_release(&backlink);
 	strbuf_release(&inferred_backlink);
 	strbuf_release(&gitdir);
 	strbuf_release(&dotgit);
+	strbuf_release(&contents);
 }
 
 int should_prune_worktree(struct repository *repo,
-- 
gitgitgadget

