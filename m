Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.174
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582508;
	b=1oMQ7qlCojr7lFY01O5xzaxopOCIRr95GOJnxCBFHAuEqVRavrvd5GEqpMafQoJDYD7m
	 oqG6jLf0fECreW/fMjfQLx/UWiLgtVdfyxTz5YeRwBD9brSXoWzT0CU4YJLkF91PDvMOH
	 W9DYho21JkUSChcMpUfsUxsjjTBU652HGbMSUEee+voW1se95DQgpdGyq790HzBIMghMm
	 Mmwn8ch6VQdm/2RKDlgJn3lqdo4PkRv5aInKtFMx4IvFIaqO6cJmtreB/1/CZvspYaDgD
	 H4nwxl1f1dxE6yknuwrVN2JpcfSuXRzrQzSo6DJx7bbKA0rqhzd9Zvgb9zsgrsmWDlg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582508;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=xc+5HEAhzaRc0nZAjkHCdcMKlv4L2O33jydxqgR9GGE=;
	b=d1qQ2SGUxWGVaGJweN+qf/4KB+Pfxo/YGhGPT71m7r4sCSmigBXMho6nu/7PC5P0Tqfm
	 sugLC3viyrXbHc9K18Gk+4jnKpgMfbB29rXkyYNAtVTEvNE3xyXZ7RozkbThCmqrseng0
	 Y89jSJnzLiuym3UtTs9mo5l7NJkJJpOZ2e/i/pLz8qKD80kiu0VFBkN1JRDB5TxEgoMU5
	 2ecCWNz9uzSU9CPo0+iimV05SivWa07poXLYPqPp4SabqLG0X/dd/oeV8M7dGlOwdHH8j
	 PdcgKkv1A7bG8hQlBc2Smh/HwF+WzVZssFb1bT2zE2AW5iNB5ZncUb94CZ5dpP705UA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvDhQL77;
	arc=none smtp.remote-ip=209.85.210.174
Received: from mail-pf1-f174.google.com (mail-pf1-f174.google.com [209.85.210.174])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 98502606A333
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:28:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 98502606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=EvDhQL77
Received: by mail-pf1-f174.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so757082b3a.2
        for <git@vger.kernel.org>; Fri, 18 Dec 2026 00:28:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797582507; x=1798187307; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=xc+5HEAhzaRc0nZAjkHCdcMKlv4L2O33jydxqgR9GGE=;
        b=EvDhQL77l+/I390px6hqJB4sw0+4EVu6KSYPjN0PV7qFvBdVJ97wQjYJx0P+wqMKu7
         Pn8xWdCFjy1ucS5/qqAX8NaaVjZzwtJu/RjZt87Y14+8tt47KxqH9vTChq6G769Zz8nt
         ciK1/Sxw80o2YesfpsU2w4PSuXbWapHU1M32etnmEYd6ckg0MObeThFg2pHqZxe0flgh
         LE0967Vj4EIOs837UvIMS6T7lMHaAq8m5wDY1k81znxgIMS1DleCqeb3l0odc/wl0Pqs
         bij2Z4XNEtfwZIs33bY1ESVih64mxBgIXvcXb3O+HiFd9NsyAZas3k/6kFZjDYyazGeg
         rMrA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797582507; x=1798187307;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=xc+5HEAhzaRc0nZAjkHCdcMKlv4L2O33jydxqgR9GGE=;
        b=e6PsQU117PgeRk7VSGVFmmA5ybm0EhzMvwXTPQYAN6uZsq4z5TCvG/oFNGAxRrwjTo
         PnQn1RStouqvf1fy6g2OfBbHKOZgEPMUdHBZRYlPl9CmNWulG1Sa4qzokr8ptkWgZLky
         YHHCxBBTqA17v+fXAw5eicTce3OElKINE69+BMWfkWn+/cAljRT7uO4IgEBASKcTNXky
         T6lFLC5I76yAuHfPTTDXUswYlpoW4KFvIWNlt1/4QmOvuRlSyhf91Z7ko8M2NMcTf7Th
         JjVu0kz7GAh5zBw+ZmW+AYkz9S/OM6/KvcFTkaQDDR/94wODfdXkiHeMu1XmtpRjQTp4
         pPFw==
X-Gm-Message-State: AB4q+uGzCLFbtwjBhnH8mYnKwYwd6DDL+Ibx8UJeDwU/aGQgXMNvy/cC
	IVSiB3l8d2vKwK1g4QIZDMr5I48k1wdZ84JVq6Q/GLFZ/g0aJ1MZ0t5ShFyXYQ==
X-Gm-Gg: AZFdTZfu2dKjM2dSTPolJNmeWZg1bV6FvP1wTH1YScHNGMTjMXr6dM6bMEUjEgZaAUs
	zUoxSqFyY/WyMxxgLPf7njk1Ko9tbyptP/SEGVN9TA9jwsT1CaqIkHXkru5RPYX5aFsuaY5s1sr
	pM+M01fLXu9/9NV48jk7tqpnzc5Bqw7Ys54/BNTfCMHSD7ywwKj/YP5rm1dJpO4r8pVVBUEkUZk
	gj3J6LPAPFXu1VK6dkGPJJgruQ4bZ2MYRBkCFFhM3uhAdEiF47vMFRrgQB60uJP5nnMB6QCSqDJ
	o3fS9YlTgrFOY5lwJBHoDnzDWBdmHU/A/wCexgkw0Wl/a6YRShfGpIZ2xF4BOXbOeEXlBGOk+Pl
	HVaENY3dG+GNxj8uFAMOW+QfFmO3WjD9cjIe5FNuJ7MvYBp2Uefwsv/28k4227/sFSAzssHh7yH
	tBRwGzUZ6jBoyRWLC0im+b5t4u8rOf/KpLB4X0wSw3zj3+2f/yEuxvNubfK8aZTxldQm6y/loF2
	hlPFChAmkLnD7xG+G4xdchYmzYt3H/WOhlevxqU1vvdrwbwb9Ed1C3hBMJNrnJvUAusKx8hfRbs
	ZiselXMau7oJ2tbZIi6Z1vvr2K2Xicjjnl0nSU71Bw0kH4EJZueYWfcUPvCM+qQ/S7yoW7t2PS2
	7Amk5pmqk621JDp1eN8cHNDcTwtUpd6AxuflMko2loz8PO9njcFI=
X-Received: by 2002:a05:6a00:4c15:b0:8e0:8606:43cf with SMTP id d2e1a72fcca58-8f20e2cfaeamr2970473b3a.5.1797582506870;
        Fri, 18 Dec 2026 00:28:26 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-139.us-west-2.compute.amazonaws.com. [3.42.157.139])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ef7a1af6bbsm10431737b3a.38.2026.12.18.00.28.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 18 Dec 2026 00:28:26 -0800 (PST)
Message-Id: <116af30178f33abf3efcb3b23b3b48149259f650.1797582504.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2429.v2.git.git.1797582504.gitgitgadget@gmail.com>
References: <pull.2429.git.git.1795632934.gitgitgadget@gmail.com>
	<pull.2429.v2.git.git.1797582504.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Fri, 18 Dec 2026 08:28:22 +0000
Subject: [PATCH v2 1/3] remote: reject invalid branch names in add -t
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
Cc: Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

After "git remote add -t @{u} <name> <url>", commands such as
"git fetch", "git remote" and even "git status" die with "invalid
refspec", also when they are about another remote. The name is not a
valid ref, but "git remote add" writes it into remote.<name>.fetch
anyway and reports success, so nothing points back at the command
that caused the problem.

Check each branch name given to -t before anything is written, so
that the command fails without creating the remote.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/remote.c  | 15 +++++++++++++++
 t/t5505-remote.sh |  7 +++++++
 2 files changed, 22 insertions(+)

diff --git a/builtin/remote.c b/builtin/remote.c
index fb7e5b114f..2296ec7178 100644
--- a/builtin/remote.c
+++ b/builtin/remote.c
@@ -123,6 +123,19 @@ enum {
 #define MIRROR_PUSH 2
 #define MIRROR_BOTH (MIRROR_FETCH|MIRROR_PUSH)
 
+static void validate_tracked_branchname(const char *branchname, int mirror)
+{
+	struct strbuf ref = STRBUF_INIT;
+
+	if (mirror)
+		strbuf_addf(&ref, "refs/%s", branchname);
+	else
+		strbuf_addf(&ref, "refs/heads/%s", branchname);
+	if (check_refname_format(ref.buf, REFNAME_REFSPEC_PATTERN))
+		die(_("'%s' is not a valid branch name"), branchname);
+	strbuf_release(&ref);
+}
+
 static void add_branch(const char *key, const char *branchname,
 		       const char *remotename, int mirror, struct strbuf *tmp)
 {
@@ -211,6 +224,8 @@ static int add(int argc, const char **argv, const char *prefix,
 		die(_("specifying a master branch makes no sense with --mirror"));
 	if (mirror && !(mirror & MIRROR_FETCH) && track.nr)
 		die(_("specifying branches to track makes sense only with fetch mirrors"));
+	for (size_t i = 0; i < track.nr; i++)
+		validate_tracked_branchname(track.items[i].string, mirror);
 
 	name = argv[0];
 	url = argv[1];
diff --git a/t/t5505-remote.sh b/t/t5505-remote.sh
index 8b4c7006ec..d38ebadefa 100755
--- a/t/t5505-remote.sh
+++ b/t/t5505-remote.sh
@@ -273,6 +273,13 @@ test_expect_success 'add invalid foreign_vcs remote' '
 	test_cmp expect actual
 '
 
+test_expect_success 'add -t with an invalid branch name' '
+	echo "fatal: '\''@{u}'\'' is not a valid branch name" >expect &&
+	test_must_fail git remote add -t "@{u}" badtrack bar 2>actual &&
+	test_cmp expect actual &&
+	test_must_fail git config get remote.badtrack.url
+'
+
 test_expect_success 'without subcommand' '
 	echo origin >expect &&
 	git -C test remote >actual &&
-- 
gitgitgadget

