Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.215.169
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939515;
	b=Wn/AUFe2u0bPqO6fxkHdIjVMsHZvvOkfVy+m8bQahjXlyHo2EvoWinSjseQgDNQPUP+J
	 OLqhAH4xuNKT9oUcsJjq56v52TCIepR2OGz14HGcBTo6i1tTnDZoQ5VbPsE0kFAFRX0Cw
	 wFJR+2LeEDjiqoj508GBV0LFgo0zY7pOxi99GxQp2f/PMx+Cz4mmLiIyzHtc9bNFtd3BN
	 gorbIf83P95E1DcTxvJHz3NRWnEimCooWihQzr8xroUAWvk7liDl+16ESxGatZz1TQG+G
	 RREDZX2mFzNmEVrk6+P+6iwh+kdqiU7JXaT99tJR97nAuA8vD36x7+4rq5W7PtQtEnA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=vbSNXkHbb0nDJTnW0bZ3ssYbB9+hhUEMqKqYBi8zt9Y=;
	b=IW45XVOlcMqOHkzAvRf4O/rw0o++nYjzaZIlbSzleWifo6zsNcb6yNKXffoZTu0qY429
	 61Rk4XDzNQ6eM54r4DpsAcRrqleeah5xYouTp5mrTMnV4PSHtbSAnJnnaJrP30LfYWy+9
	 XMXnWa3ii7f5N0IWmVB5C9tP3A2HLag/6R/nz/mcPmZAxSFAP/CICzKKA09ODRUaTWmqy
	 PPXWik4j5yCwcvpIOpRUe/1HGY9+pcdsmvnwmE9jFF58t0/41T6hk5LZIzVN0brds5iYk
	 +nwFYFQP8//xJWhZN/JpQACFdkV28al4FlbXCGshSvJJdA97q88dgI5RfGExUy0viAA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLVOnMHo;
	arc=none smtp.remote-ip=209.85.215.169
Received: from mail-pg1-f169.google.com (mail-pg1-f169.google.com [209.85.215.169])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 89329606A334
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 21:51:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 89329606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=wLVOnMHo
Received: by mail-pg1-f169.google.com with SMTP id 41be03b00d2f7-ce1897021easo305885a12.1
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:51:54 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939514; x=1797544314; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vbSNXkHbb0nDJTnW0bZ3ssYbB9+hhUEMqKqYBi8zt9Y=;
        b=wLVOnMHoLreCot7pQiFx0dxCGXNY17za/Eg3MvikCPLp6vcJWC4pHJkUxv92fcrIdG
         1nGPpzxdpbr65Sl4ta7C6gmb3IgXlr2fodT9Lz+JuNhtftC8CXAD2KremfO9WWJGd4X7
         WqYESOelPyApaf8TT6J2vIgSD+9OeOxRKkzNRZ4YlwctojXeebTvFGMh5+kNTg13Q9iT
         ETpkYHdic9Sc4rXFXxRIImMkNx4clRnyyRb1EW4pNXvWBSKAQVtkLj2k1B0PkTxfyZyU
         igfZPv1FukmYnHV9x+npD1kPh9B+H8S7xsEeagWSYVwxvoEj1ROf3vB70KiNK9hti0GM
         WW8g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939514; x=1797544314;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vbSNXkHbb0nDJTnW0bZ3ssYbB9+hhUEMqKqYBi8zt9Y=;
        b=XOiRs7YtjTR33/xyf3tzVDTUG50yC5D1y3gvj2IDlGCMZXVIVcrNyf8e98FJw8UAL5
         sJvh8AKlcEeod7e4UbycCi8oy/5PAyAJLqQUz1hhHiy9X2ZpMru9itKQH9e6/R/oaV30
         8nfrgACHSIdf3aLNy+Z4L71yYHioqdWCq1/brR531Q5in0mDAWBXDOETQ/TAkdTyXE7k
         ysUKrF39ymYj9Ct1HU+zWeQROpXNIYmNDEBuQhwoAT4qYFJZiv1dIlHJeGAjvtdc30s0
         l5I0JTkEji3G/OrEv+F9opSCE/ahVlipbe1+1vePDwRglk1d/8a7ZKs59G41Y6I0voZy
         uiZg==
X-Gm-Message-State: APuU4Z9cxxE3nXXQfUXobct4IjCZkq45QdiGv/qPuv+TcxBlkxCYqhj8
	tMQDkYKL7ArzV5ZzB5RjpAWvYnT9yvALSI7kZnF5SsDyltJ5m1amRBpHNQIDtw==
X-Gm-Gg: AZFdTZdFEOi4/rFQtNx3Tp35xAmfGKGXRnl4ksYwstkst9cq/F/c8Rp9qLClARgs5JE
	i/SvTp55vKCY1yNfIlbV5bxud1GG25HDKhOCr7FNdLqDvx8OXDcnz+GGxfr1jEy2SI9EzGPb4/8
	Ht+zfBkuGav5jZvYexoM3cMsHnjhQW921Z/kLpypK85LlWEGVbBjKAdjEL2xyYVspmVreKyPzKU
	uGSWY7PypQBLuvitNxoURWXj4LLH+/L187bB16nbQHqU5/1+5wxNMp/VfMc0zzUdqiOjYZc0MN4
	muR+Lviu+6uXxCE8hPShYavw3wULqSouX29Y1E9VqrVs5HYtRWT7reRoY00gHWGP4r2lh8p6T2V
	lxl2iTmcOdbWZgVokDCMaPON6xrJ/0zrmmTq82hznpAd7yRd4Wc1hnuOYU4YagWXVd0MaK6Cmgx
	2mYYaphjvqHdY3ayN49NXqrIVaUDKYtlwoTyrYb7LhcPO3oTQXmxABEpo26+AT2ATwlNYo6688Y
	YpsYJLlZFzcxqolaQgAULPOqQZigQSon5a+bywApJeHGlx8DO12qfZrTYT2g9+iHzOqSOR1HkGS
	v0aMu4d+vvGQfRkqFN4kzJTcGxTWlSdVOw==
X-Received: by 2002:a05:6a21:328b:b0:40d:7d3f:dc3 with SMTP id adf61e73a8af0-41f31c9cd4emr628314637.21.1796939513859;
        Thu, 10 Dec 2026 13:51:53 -0800 (PST)
Received: from [127.0.0.1] ([68.220.58.224])
        by smtp.gmail.com with ESMTPSA id 41be03b00d2f7-ce195ca9578sm153721a12.23.2026.12.10.13.51.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:51:53 -0800 (PST)
Message-Id: <b684bb3518a0fa771e671c051ffcb8cf86c2e1f1.1796939511.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 21:51:50 +0000
Subject: [PATCH v2 1/2] submodule deinit: handle regexp metacharacters in
 names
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
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>,
    Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>

'git submodule deinit' internally calls 'git config --get-regexp' to
determine whether the configuration section for the submodule should
be removed. Since the submodule name is included directly in the
regular expression, names containing regexp metacharacters may cause
the `submodule.<name>` section to remain in the configuration after
'git submodule deinit'.

Change the arguments passed to the internal 'git config' call to
retrieve matching configuration keys without including the submodule
name in the regular expression.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 builtin/submodule--helper.c | 27 ++++++++++++++++++++++++---
 t/t7400-submodule-basic.sh  | 16 ++++++++++++++++
 2 files changed, 40 insertions(+), 3 deletions(-)

diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
index e06a724ad9..7fd3bc94a8 100644
--- a/builtin/submodule--helper.c
+++ b/builtin/submodule--helper.c
@@ -1590,6 +1590,8 @@ static void deinit_submodule(const char *path, const char *prefix,
 	struct child_process cp_config = CHILD_PROCESS_INIT;
 	struct strbuf sb_config = STRBUF_INIT;
 	char *sub_git_dir = xstrfmt("%s/.git", path);
+	struct strbuf **names, **ptr;
+	bool found = false;
 
 	if (validate_submodule_path(path) < 0)
 		die(NULL);
@@ -1650,11 +1652,30 @@ static void deinit_submodule(const char *path, const char *prefix,
 		      displaypath);
 
 	cp_config.git_cmd = 1;
-	strvec_pushl(&cp_config.args, "config", "--get-regexp", NULL);
-	strvec_pushf(&cp_config.args, "submodule.%s\\.", sub->name);
+	strvec_pushl(&cp_config.args, "config", "get", "--all", "--show-names",
+		     "--name-only", "-z", "--regexp", "^submodule\\.", NULL);
 
 	/* remove the .git/config entries (unless the user already did it) */
-	if (!capture_command(&cp_config, &sb_config, 0) && sb_config.len) {
+	if (capture_command(&cp_config, &sb_config, 0) || !sb_config.len)
+		goto cleanup;
+
+	names = strbuf_split_buf(sb_config.buf, sb_config.len - 1, '\0', 0);
+	for (ptr = names; *ptr; ptr++) {
+		const char *subsection, *key;
+		size_t subsection_len;
+
+		if (!parse_config_key((*ptr)->buf, "submodule",
+				      &subsection, &subsection_len, &key) &&
+		    subsection &&
+		    subsection_len == strlen(sub->name) &&
+		    !strncmp(subsection, sub->name, subsection_len)) {
+			found = true;
+			break;
+		}
+	}
+	strbuf_list_free(names);
+
+	if (found) {
 		char *sub_key = xstrfmt("submodule.%s", sub->name);
 
 		/*
diff --git a/t/t7400-submodule-basic.sh b/t/t7400-submodule-basic.sh
index 345c257829..f73ef63514 100755
--- a/t/t7400-submodule-basic.sh
+++ b/t/t7400-submodule-basic.sh
@@ -1283,6 +1283,22 @@ test_expect_success 'submodule deinit absorbs .git directory if .git is a direct
 	test -z "$(git config --get-regexp "submodule\.example\.")"
 '
 
+test_expect_success 'deinit with regexp metacharacters in submodule name' '
+	test_when_finished "rm -rf submodule-name-with-metachar" &&
+	git init submodule-name-with-metachar &&
+	(
+		cd submodule-name-with-metachar &&
+		git submodule add --name "(" "$submodurl" paren &&
+		git submodule add --name "[" "$submodurl" bra &&
+		git submodule add --name "^" "$submodurl" hat &&
+		git submodule add --name "$" "$submodurl" dollar &&
+		git commit -m "add submodules" &&
+		git submodule deinit --all &&
+		test_expect_code 1 git config --get-regexp "^submodule\." >config &&
+		test_must_be_empty config
+	)
+'
+
 test_expect_success 'submodule with UTF-8 name' '
 	svname=$(printf "\303\245 \303\244\303\266") &&
 	mkdir "$svname" &&
-- 
gitgitgadget

