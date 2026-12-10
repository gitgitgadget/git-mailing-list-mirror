Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796939516;
	b=PrJz0xIQ42xdcosVlHOsWS2e/F1Js1gut7lBTgPqJ6ClN+WLt1RczZaqAkxAPsqatzG3
	 LMLbrZevDXGBf4LUwdQjABrFdSCO793Ju+rCVduZikZNvN4vmrirPxEDu006acsIy47b1
	 Ai4C9hyMkDSpQaIA7HQ3mwmcx6lhLXtkLv4eDIVLKsa7jXYT3DbMtH9sY5dsgfPZ4pFy8
	 j4CX/9zcHa/LuNja45xLgojgviL6w8p9KfLTioImQ0SLqvoVzvb7HIKnkgb49FEbh10Fg
	 5sMl7jUhnRJ8I36xmJul/Yt+1R+kCvdiuMjALGym+SH9P1g8m2u79zxpO9j4ENKYGkA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796939516;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=aIP4FY2iEyXc/U/c3fFlqo45gmPzmhXEs8RENtk4X00=;
	b=weggQrngHeb2OzOAZVkPEJdBY7YXSgkXbIrC+8I1LOymlAb5wx7jTVKM1XQZUradHaA/
	 eUXaKMh/5Yg8WyYb/QeEkSQ8MEh0moT/YmHOiwqGhFa2y/u1pR9cHVPFuDFFw3o8YlOAx
	 SiqHARA2QuMASLGDoNpHXlV+x/hY+SHayxKqmtJZwQDuhLXwmM+RLloQhD8gKNnVS1/Hc
	 gY0DkWG0i+xwFRJYUEyM8c4qNoS30qM3P+4HhGMJl0wz429vuvR1MJoO/bVO8gnMhMei3
	 AmMDOmeN9lT6edzOr3N+272VFuoTouycoGWS2o6AoJYtwWYFXkI2Eml0Hf6TuPv0+0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucWZen9c;
	arc=none smtp.remote-ip=209.85.214.178
Received: from mail-pl1-f178.google.com (mail-pl1-f178.google.com [209.85.214.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A37FD606A685
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 21:51:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A37FD606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ucWZen9c
Received: by mail-pl1-f178.google.com with SMTP id d9443c01a7336-2f11330e550so1209245ad.0
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 13:51:55 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796939515; x=1797544315; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=aIP4FY2iEyXc/U/c3fFlqo45gmPzmhXEs8RENtk4X00=;
        b=ucWZen9cFuarqpx5WfiP4eZ+UxLi6zESaUAD0t++O6mdXe8Rkzc4tCPNwYOFy5sSAP
         fKFLAwJ/PN1XTrTjoLq9pnn9FAoPRVgtWRdjmxP4Ra8DxG+RWcKnKzZECmyUvb95fJDZ
         FhrgCDol30rmiF9AS392aV2FMY4Qw5PaTfmkfuUFS9P//rpYq7uQpkStr8DCOn3OcY8d
         KegD1ZMWrESqhKhXJOgR4y22rh3Tt9yKOt9mTpTqykA0v0wLud7A4K8MTER8N9KLw+z8
         yzPNe09bG4zQli93asxGY2ELSut5ckHKbewaGgB/xr/KfiHyMCLr7dHFydtmWYmbi0yM
         Mhmg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796939515; x=1797544315;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=aIP4FY2iEyXc/U/c3fFlqo45gmPzmhXEs8RENtk4X00=;
        b=eEPljzUPz7lALzbBX5/qS8btwb2P9fCS8XGCQx4kT6dXsomVdRbVsM86MdRxWNwOfI
         xeDQ6TNv/0sbsaeNQ60xyLjAt1oeYPZ3pc07Za9DYNAbSKR4iM7kZlwtFU4M0VHJM6JK
         Tl/OWPkECyDjqoSo6QM4qe3zdK5W1u+oG0JYIbJ57JmYKHmsdrbokU6oQcFGKImcmqwI
         eOZw9BskQJrPRcit85yRczJkO9bcyAu9SOBbkW0G6EixjGv4BM4z87asEG6voTv0EXDt
         U3g5wBk9Z2mAwx3MH3YIYa+YUOS+Tki1SWAJI1w8dSvxocS+ojYiJm7FGSCpYcKciTwn
         8zWQ==
X-Gm-Message-State: AB4q+uHYJie3WgG2wtMAQNFdu3lGGtbfjCm0+URP8I1RJcYNW2ax2K6Y
	alxAlOrufNnXsWelHm+w8A/+/fxv3fdWndj0UvfWMaFeTiqm2VEKjuH2jStcgA==
X-Gm-Gg: AZFdTZczJnzYps/0SYNp0KhAsmeteIU+N1J37amX2ETpOkdhBFn+e022XpYjGqvQGW8
	gScfNUfTKnovm3SbICuqIWJlwuvX9uDRLylkzIfQ3rTeoCzQvHtCZpnoqktCQgo6YrowURLb3oL
	+4AWQRfChITtitJSME9Dx0Z4tzM+bxtzE0eJvK5kP7stl3jAH5emq59Ai7OX2A/CITc++Agze1D
	ti3TDKI9GpkKOajtZLvCpDjqmN3zkgMqHmu01yZ19ACsfkBz7iPYtLQCWbPG0CwHYZyrg7chTsj
	rWLuIyFYmN/7QXoYTk1pMhYGZQE/k9FIXR+UFaRo/yuten4kDcrFeG059o3ez10eDITa6tBQNkv
	uzoH+8qsLe+XrNxi1bg5d/aWJcvxggTQPJnZRBNmGtnQDRdPDnmkkLYEVjWotI/dnZOVkSsywX/
	jKlYYp9cCUewKZSZqtHtwFKF6cHYZyPVDhvlYujj4N0q2o8iZeVIKQ5u9LQAgtCqPt6iMuNSG14
	gDn1Wr9b8UrZeRANjB0ax/KzYLMuBkCZ4IaLDq97paPOhb773cLnlkFm4S0oVNuc0ACwg+AbiBj
	PkICUKQrxD5wWqciuIrQiq4d8ISj1glj4/SS6uGUXlovvKZNXZaIDQ==
X-Received: by 2002:a17:903:3803:b0:2f0:3c38:9133 with SMTP id d9443c01a7336-2f47bc64dc2mr6269035ad.43.1796939515050;
        Thu, 10 Dec 2026 13:51:55 -0800 (PST)
Received: from [127.0.0.1] ([68.220.58.224])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f47d9763c5sm1806925ad.22.2026.12.10.13.51.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 13:51:54 -0800 (PST)
Message-Id: <57be79b11349aab385eac8e6d8762d017cffe763.1796939511.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<pull.2340.v2.git.1796939511.gitgitgadget@gmail.com>
From: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 10 Dec 2026 21:51:51 +0000
Subject: [PATCH v2 2/2] submodule add: reject "." as submodule name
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

Specifying "." as the submodule name for 'git submodule add' causes
the command to fail with a confusing error:
    fatal: not a git repository: '.git/modules/.'

Additionally, when `extensions.submodulePathConfig` is set to true,
a `submodule...gitdir` entry is written to the configuration.

Reject "." as a submodule name early in 'git submodule add' to avoid
these problems.

Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
---
 submodule-config.c         |  4 ++--
 t/t7400-submodule-basic.sh | 12 ++++++++++++
 2 files changed, 14 insertions(+), 2 deletions(-)

diff --git a/submodule-config.c b/submodule-config.c
index 37c3be377b..2f4cff0a78 100644
--- a/submodule-config.c
+++ b/submodule-config.c
@@ -214,8 +214,8 @@ static struct submodule *cache_lookup_name(struct submodule_cache *cache,
 
 int check_submodule_name(const char *name)
 {
-	/* Disallow empty names */
-	if (!*name)
+	/* Disallow empty names and "." */
+	if (!*name || !strcmp(name, "."))
 		return -1;
 
 	/*
diff --git a/t/t7400-submodule-basic.sh b/t/t7400-submodule-basic.sh
index f73ef63514..feae6a7f67 100755
--- a/t/t7400-submodule-basic.sh
+++ b/t/t7400-submodule-basic.sh
@@ -1122,6 +1122,18 @@ test_expect_success 'submodule add with an existing name fails unless forced' '
 	)
 '
 
+test_expect_success 'submodule add with invalid name fails' '
+	test_when_finished "rm -rf invalid-submodule-name" &&
+	git init invalid-submodule-name &&
+	(
+		cd invalid-submodule-name &&
+		test_must_fail git submodule add --name "." "$submodurl" dot 2>err &&
+		test_grep "not a valid submodule name" err &&
+		test_expect_code 1 git config --get-regexp "^submodule\." >config &&
+		test_must_be_empty config
+	)
+'
+
 test_expect_success 'set up a second submodule' '
 	git submodule add ./init2 example2 &&
 	git commit -m "submodule example2 added"
-- 
gitgitgadget
