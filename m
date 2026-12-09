Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.161.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837357;
	b=IrDbv9dbvXeM1tsPXDhQQ7yTscpVSH288E5fKemy50FZs+oKiZ4hWF9K+/0t83Cm8ibR
	 80X5aNfBaPNX0NfvmCTZ8Nh2yYVhZYRL5X1m5s/Qc1H6kaV0N5T8dGM0LIdM847ZcBWef
	 EEEfYJCDkW2d8d0QvgSz2xce54vVvnhQMhrwq9D0nAW27PaxqZ5cah3Y5dWl4psZZQilD
	 GjVPjvbJwJPoCOGYvybGQvLbhmcV949dy22Cr523o4Acx8UyHwGxD9p8ra1mtfeLwklZi
	 C0cDLaMfQVA97eoPIsTuSfcqtTiYERUfnxiIwO5Ga45pmje5QUeXvmawu4DCDlqNa5A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837357;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=pvVnlPxwJUHL0DH2OE3mTIIN97bUi2gBsnXdG3hLJ8o=;
	b=FYPu0RTyBK8EIhXsvu4YwqZTHl4z97CfB8mFv7iLLR1TWGH9+B/PzU4wfqQbfKF5CaO1
	 /ZCKbZsh5YLkkdryi5kHrJ/5QPFSwHIml65X6p9A+QLteZ/Xrwtb65yT7vq0o/65dZwFs
	 NtYe+dG8YqJibuZZk4YBY7RdOtNkof5aKjJsK0gBqptYoDzm3qNFCv8TvrU40GRSIqXct
	 GOs3ZAhWfDaChg5mOCZvTNa8vti8BI54lA5aJAv7JNq7/WMgTNVGL2IbEeSsldVYxh3Nh
	 4gNftIhoS+hlhM9eoQnzZ//hAcMjlhV/N4GhJeJJZMOkKWXQUZQd/5YiR2TftGyWhqg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="z9MB/Jiz";
	arc=none smtp.remote-ip=209.85.161.54
Received: from mail-oo1-f54.google.com (mail-oo1-f54.google.com [209.85.161.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5A77A606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:29:17 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5A77A606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=z9MB/Jiz
Received: by mail-oo1-f54.google.com with SMTP id 006d021491bc7-716d052dc23so555960eaf.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:29:17 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837356; x=1797442156; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=pvVnlPxwJUHL0DH2OE3mTIIN97bUi2gBsnXdG3hLJ8o=;
        b=z9MB/JizqreovP7ZD3rvB4wsc0z3Pp9QS417JdsXEdTSC10qS1ijw7RmRldBQj5c7w
         L0W4Sp0skmWgfuWSzT5vazXLpHCwUMFoOJTJf4y53oQUcw0vLiKYhE3+kCUmIFG1yb4k
         Y74kl4iF4afxxKmNcMBWvbtO8yVKh2Q71USlHKq1HKH/5M4u8bsNKPbvqMYy3+lw9Sgw
         KhBKIe6OY8K6D6b6rwhUHeEgv9Izu3lV8a/ybIcBa7pTIGzyV1H6CQNpBOtBzCrviEMU
         cZVpCS4BeC7akOOOy0XnpxDj0FT0uffQuYP7leVaT9FKsSfAskGQ6xa5l3KQYVYONda7
         yybQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837356; x=1797442156;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=pvVnlPxwJUHL0DH2OE3mTIIN97bUi2gBsnXdG3hLJ8o=;
        b=EqbKqro1SClwKI8PPKyI3uaCxKw10gCbGP7CMYurpOBgDk7dqYnGRt69a/2byypF1d
         T9fK1bkUz6HjxChV0biSceCnNSy6RQ/TH88091OfV9tdyK2EZwuOIVApjSTdUP94PKJo
         udpOocklquh/NBGTdpTtqFCDAf/vc/my5B36Vxzx3jLvirL/5BHHdviRoazAnj6btcIG
         d593wBxPKXQqryA32xhdr/l6GU8yNxarTagoHf3D8b9FEEDc0OU2oAi8tltN84hDlVA5
         GY7KqSUaXOmWlzNvK32ATKRgPcZMAEVJlrs+5QoadsgcPr3W2/2gxDIJebt0cEGxL03b
         87ig==
X-Gm-Message-State: APuU4Z+Yr/n5nwjYX9MwuPpGb/2YUtMvt9s0/o8DidlD2SsZTDgD0Diw
	jAt9zld45asVlN5uuYFYOCLti4OgsoeMoFZ8lp1r/3AzsTtvJqMSbSG+vgolDQ==
X-Gm-Gg: AZFdTZeXNdeBVp4rSBZoPruoK88xgWPyBXwMehC9HWKio/8TE1Q1n0//zXQjp6DXc9f
	gDFRGgBO4HcUvh68PG+olnsLvJp3hekVk7X8a0F6BDLQr9/dsOTHMOP7ixdb05f1W1dKbxIgScn
	cUwnv5fVd/nP/dIIdmKdLT23SjldY65rrRFB+jjJnmkmuUye0zyTZ7ovXQtX0R6xHmDk/U8wbTs
	QrvMZKRDcFfBVbzlZFCUiiBA0tqadQ5u41OhZbBQtJk91XcT3QCVnaHrvh/KU0AwavSeqLuUlTN
	tuvH73yDM1IJqBEEn+NWO1bw28bal41zqpHnu0pDAkyEGo3UwwLFt1/ZTG+B7bFFpn2pmTIDo2P
	MwxFgV4hHOhA8Kkza0EB9K0GMLuNnys/sq38Zeeo3k7dYw0f5+fqtcEi1kVUqxOi6t7iHXHBdbv
	euARRCgCusTJFaE7Bo2kDExfK6/Dy/EjRGcQNsIZHCsb1z3G2RGlBa0+pGPwJo52ukBBReME9cW
	pS/J6tYAoy2ot/JZCmR/+J3X5US9h4TxfJ7VUydnsSCh5bU9/133ViFzNxhj5wn0AGTB8SqAYAe
	1iPAPvZ181LCjRX24OQSYoSuKUdUTZcD
X-Received: by 2002:a05:6820:188d:b0:71b:cfa4:c1c4 with SMTP id 006d021491bc7-71c29c0a138mr2507139eaf.48.1796837356185;
        Wed, 09 Dec 2026 09:29:16 -0800 (PST)
Received: from [127.0.0.1] ([20.186.238.36])
        by smtp.gmail.com with ESMTPSA id 46e09a7af769-8643d9838d2sm2807250a34.22.2026.12.09.09.29.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:29:15 -0800 (PST)
Message-Id: <09e1a177e3a7062c0c8967750f92e3db5a465146.1796837344.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v12.git.git.1796837344.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Wed, 09 Dec 2026 17:29:01 +0000
Subject: [PATCH v12 6/8] branch: list the branches --delete-merged deletes in
 name order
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
Cc: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Jasper Mayone <me@jaspermayone.com>,
    Tuomas Ahola <taahol@utu.fi>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

"git branch --delete-merged" reports the branches it deletes in no
particular order, and the order shifts whenever the set of branches
changes. Two runs that skip different branches are hard to compare
line by line, and the list does not follow the order "git branch"
shows them in.

Report them sorted by name, the way "git branch" lists them.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/branch.c  | 12 ++++++++----
 t/t3200-branch.sh | 29 +++++++++++++++++++++++++++++
 2 files changed, 37 insertions(+), 4 deletions(-)

diff --git a/builtin/branch.c b/builtin/branch.c
index d608132e57..350cb50b28 100644
--- a/builtin/branch.c
+++ b/builtin/branch.c
@@ -1123,8 +1123,6 @@ static int delete_merged_branches(const struct strvec *upstreams,
 	size_t searches_nr = 0, searches_alloc = 0;
 	struct strvec branches_to_delete = STRVEC_INIT;
 	struct strbuf key = STRBUF_INIT;
-	struct hashmap_iter iter;
-	struct strmap_entry *entry;
 	int ret = 0;
 
 	for (size_t i = 0; i < upstreams->nr; i++)
@@ -1191,8 +1189,14 @@ static int delete_merged_branches(const struct strvec *upstreams,
 	protect_stacked_branch_bases(refs, &deletable_branch_names,
 				     &protected_branch_names);
 
-	strset_for_each_entry(&deletable_branch_names, &iter, entry)
-		strvec_push(&branches_to_delete, entry->key);
+	for (int i = 0; i < candidates.nr; i++) {
+		const char *branch_name;
+
+		if (skip_prefix(candidates.items[i]->refname, "refs/heads/",
+				&branch_name) &&
+		    strset_contains(&deletable_branch_names, branch_name))
+			strvec_push(&branches_to_delete, branch_name);
+	}
 
 	if (branches_to_delete.nr)
 		ret = delete_branches(branches_to_delete.nr, branches_to_delete.v,
diff --git a/t/t3200-branch.sh b/t/t3200-branch.sh
index b47d52878e..fc1048dc5e 100755
--- a/t/t3200-branch.sh
+++ b/t/t3200-branch.sh
@@ -2050,6 +2050,35 @@ test_expect_success '--delete-merged deletes only selected merged branches' '
 	)
 '
 
+test_expect_success '--delete-merged lists branches in name order' '
+	setup_repo_for_delete_merged &&
+	create_merged_branch alpha &&
+	create_merged_branch bravo &&
+	create_merged_branch charlie &&
+	create_merged_branch delta &&
+	create_merged_branch echo &&
+	(
+		cd repo &&
+		git checkout --detach &&
+		alpha=$(git rev-parse --short alpha) &&
+		bravo=$(git rev-parse --short bravo) &&
+		charlie=$(git rev-parse --short charlie) &&
+		delta=$(git rev-parse --short delta) &&
+		echo=$(git rev-parse --short echo) &&
+
+		git branch --dry-run --delete-merged origin/next >actual 2>&1 &&
+
+		cat >expect <<-EOF &&
+		Would delete branch alpha (was $alpha).
+		Would delete branch bravo (was $bravo).
+		Would delete branch charlie (was $charlie).
+		Would delete branch delta (was $delta).
+		Would delete branch echo (was $echo).
+		EOF
+		test_cmp expect actual
+	)
+'
+
 push_topic () {
 	branch=$1 &&
 	shift &&
-- 
gitgitgadget

