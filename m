Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.48
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797430674;
	b=4tdqls8kIkx+hhjGb3yuT7sMboWj8koJfDh2o8l8RQJxapxsfoqSyG661jwFj3IWezUO
	 XmCwXrDbXtpz5LBSMLowqd4+VySuou5CE19G3UV2j5iNufMbW7i2siFQFAkD0EKAt+9cx
	 xb+2CkinV5HLsWlc3OLkaxBDuzWOJyqaIleGHUf5qvcWnZ/dVkp4ZlCzqjhch5PE/PnnG
	 OvwSm8fAvnWoSuo1RsMmTrWXQiy7fWJ5E20JJKCKdJQdkd6WHymH6i92jQ2xmEwlJNA9h
	 zFPuW2lhqxcjC/wbgVQehrZgbqB1o/dfYPBKgOTQ8X0VULfWBjHnKPguLOsAUd7XvLg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797430674;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=i0WrYEGk96gFrHYcqJlIEmBTrInYsOEDhDf8QBdftQY=;
	b=eE47JiganUsaQipSdPaZKXRd9x960DURJ/meVpv+751C1WxjlKjnWLooXZZknAQbWkFa
	 iv4OlfVSvC/j1qlaSl6AyZIqhtg8NrQ5g2MlCZrn9eIYpiFXMcVYjnQJpzvtcBTMuqxM6
	 vyqgKqv4LN4bzCRwsWwYI0ypeMBTKm4jK4uRRPoNMc+cMZJ/v/FJUQuFIoYAPc8BhAxcG
	 N4oZPc7YBr81ZZhGVo9/FemK+oHYUvrvNGbQyhAUndiQr80b0tZs9JqubufVUiKTzRfVf
	 7nSkMY/4yqTdayO0+n7khjF+4ro4JyHnsKgeeHkgaLtZxhWZdSVkhwuIm+Q+mwjCUYg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs5bVaz9;
	arc=none smtp.remote-ip=209.85.221.48
Received: from mail-wr1-f48.google.com (mail-wr1-f48.google.com [209.85.221.48])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id F1717606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 14:17:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org F1717606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bs5bVaz9
Received: by mail-wr1-f48.google.com with SMTP id ffacd0b85a97d-4a357b1c649so1478818f8f.3
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 06:17:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797430672; x=1798035472; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=i0WrYEGk96gFrHYcqJlIEmBTrInYsOEDhDf8QBdftQY=;
        b=bs5bVaz96uiJ9ydfEvyd5qoi+Mm9qi35kfyQBmDHMZ6OMMCRGP4LSnUPgrEIWRVdtQ
         SG8+OmoKyOzXsLvJcN0IwBwpJUByRn7DPXV6uGAbINwp3vUmngDZnK5L8F8JiYTaL10L
         dhX2AUbmYWoMLSQyegSPx/xlfLxxoox6mJulzX8DjU53LsIpkYorwGeXiTQUEFDUqI4m
         193qBril8cUqdMwEdDoUxi0HCkwmB2RBVk5qogeo3xfork8VwzRpH7j9kdAkYl7mETmD
         nepcT0/V86Q0UyaYiqoz1qwhA+J/wUDuf1/zV5fzrtxRihj9SIqJ34DZyfQyiXujUQIr
         Cwew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797430672; x=1798035472;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=i0WrYEGk96gFrHYcqJlIEmBTrInYsOEDhDf8QBdftQY=;
        b=SoDXrDkiC+yq08XUFvgYKOsgs+dZoM+aMR3h40ec3j6wzJ+6mf63Z2/4rxihxRxckc
         Uqqpdf16Mn4GDTJfDexSvxuVeTvrwQGQhHJrZijtJbEoirDiFTe+OejugpwbbcsyCzfl
         Tnc4Q4eLT51Mv9stRmisW0ubSxiRhiaQKKGirIWiAz8yqzf8H7vw3n9O+OiMBur1Iom9
         w9PJ5kTqUGxmt3HIFKUZ4k6RdsnUQKW7bNC+62mYPeCiyqNyxwq27K/gW6paNmi82HWq
         6EWX2nsbOhiWhcw4C63pGyDKCNS7J2NoGkO+sVwQoSlcVntyoSRucB/E1reAsep1/Kao
         5sbg==
X-Gm-Message-State: AB4q+uHExV2kFQgOUk8Qgr/AKGCirBCWACUySW5hl6hDdK/wPb0Q8RuK
	IhevVwcmTjUYOFU8rH3k5KTEG21Xw4pR9jKQXl4IRveaVoQ/k+t4QfQmEsbpmXLZc9U=
X-Gm-Gg: AZFdTZfCBH026Fb1lzFqC/YS+9d8uSeM51DUNHS1pLwtNvaEU9v5V1Pv/F4d5nl2Qp0
	BmkS2qMOE8MYgz3ZVg55acvgO5kUEcQkX2ZS0Bl2DYo2Y4pH4FFVFWtEwOH4MhW+JlPppg74Myk
	AxFcVpWeloEbF3kCV8YhAKGx0sh4w1akursYSSSHCxrsgrxmxDy1VDe+h8Z/j7ICeKMo/oSE5Oj
	v6eS36uZGwg/VKvw1iI4wD3dteeqmVTGb5ENf/xC7JifoJzzyEr5L81cWxgIV9fHXHtyLEooUyJ
	AYd5VIp8Zbn8DEZuvnVrSNsITpC006l1UyY8Zsd/A2/jUUxuhRXk54VV7W7ZD/bm7IIbYjilh3a
	QbBeD8SDTaC2Eklj9rWDtseeE/qhU7K//CuX9i3cSTkXlMiKQSCgEYMg+aDGU0yY4wERNvj0mre
	mNSohBjE/HBgl7WVMQVkUdrqhSLSUnwoiZlXi3j/7QH/khy0vo7NIrI2sX2MwR/gogNYsCSKpQt
	I8pbP7xuNS6+9IX7KxQKMoQ8K8dPvLIgpiJr+BJCMoq/0FlMhSeR7gYa+Cg1T8OjV9t67piKx5V
	LtEHdeYqQ7Zi3jX2R4hVgypHLMCQ3tsQfdMK6Nuo+qSmiO5xbhBytvBoXBsk9kUSUUU0j2P3AHM
	=
X-Received: by 2002:a05:6000:184e:b0:4a4:f208:6a46 with SMTP id ffacd0b85a97d-4ea5ccbf6bamr4988356f8f.13.1797430672156;
        Wed, 16 Dec 2026 06:17:52 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5c3283edsm5578700f8f.42.2026.12.16.06.17.51
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 16 Dec 2026 06:17:51 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v3 2/2] fetch: document that --prune-tags needs --force to update tags
Date: Wed, 16 Dec 2026 14:17:48 +0000
Message-ID: <ddd16353aa3f67674cbe7d3ed14e9a24e9dcdc8b.1797430656.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797430656.git.orgads@gmail.com>
References: <20261121214633.1523706-1-orgads@gmail.com> <cover.1797430656.git.orgads@gmail.com>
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

The PRUNING section says --prune-tags will "force-update those tags
that differ", and the -P option help says "clobber changed tags", but
a changed tag is rejected unless --force is also given:

   ! [rejected]        t1         -> t1  (would clobber existing tag)

This was true when --prune-tags was added in 97716d217c (fetch: add a
--prune-tags option and fetch.pruneTags config, 2018-02-09), when all
fetched tags were clobbered. 0bc8d71b99 (fetch: stop clobbering
existing tags without --force, 2018-08-31), by the same author, then
required "+" or --force for any tag update, and meant it for all
fetches. The docs were not updated.

Fix the docs and the option help to match, and add a test.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
 Documentation/git-fetch.adoc |  8 ++++----
 builtin/fetch.c              |  2 +-
 t/t5516-fetch-push.sh        | 20 ++++++++++++++++++++
 3 files changed, 25 insertions(+), 5 deletions(-)

diff --git a/Documentation/git-fetch.adoc b/Documentation/git-fetch.adoc
index 61fed797af..8dcb814fd4 100644
--- a/Documentation/git-fetch.adoc
+++ b/Documentation/git-fetch.adoc
@@ -155,10 +155,10 @@ references from multiple remotes to the same local namespace.
 
 Since keeping up-to-date with both branches and tags on the remote is
 a common use-case the `--prune-tags` option can be supplied along with
-`--prune` to prune local tags that don't exist on the remote, and
-force-update those tags that differ. Tag pruning can also be enabled
-with `fetch.pruneTags` or `remote.<name>.pruneTags` in the config. See
-linkgit:git-config[1].
+`--prune` to prune local tags that don't exist on the remote. Tags
+that differ on the remote are not updated unless `--force` is also
+given. Tag pruning can also be enabled with `fetch.pruneTags` or
+`remote.<name>.pruneTags` in the config. See linkgit:git-config[1].
 
 The `--prune-tags` option is equivalent to having
 `refs/tags/*:refs/tags/*` declared in the refspecs of the remote. This
diff --git a/builtin/fetch.c b/builtin/fetch.c
index c646bc6698..77ffb1e814 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -2627,7 +2627,7 @@ int cmd_fetch(int argc,
 		OPT_BOOL('p', "prune", &prune,
 			 N_("prune remote-tracking branches no longer on remote")),
 		OPT_BOOL('P', "prune-tags", &prune_tags,
-			 N_("prune local tags no longer on remote and clobber changed tags")),
+			 N_("prune local tags no longer on remote")),
 		OPT_CALLBACK_F(0, "recurse-submodules", &recurse_submodules_cli, N_("on-demand"),
 			    N_("control recursive fetching of submodules"),
 			    PARSE_OPT_OPTARG, option_fetch_parse_recurse_submodules),
diff --git a/t/t5516-fetch-push.sh b/t/t5516-fetch-push.sh
index 68e0e2de27..fd370e413f 100755
--- a/t/t5516-fetch-push.sh
+++ b/t/t5516-fetch-push.sh
@@ -1191,6 +1191,26 @@ test_force_fetch_tag () {
 			check_child1_tag
 		)
 	"
+
+	test_expect_success "fetch --prune-tags needs --force to clobber an existing $tag_type_description" "
+		mk_test testrepo heads/main &&
+		mk_child testrepo child1 &&
+		(
+			cd testrepo &&
+			git tag testTag &&
+			git -C ../child1 fetch origin tag testTag &&
+			>file1 &&
+			git add file1 &&
+			git commit -m 'file1' &&
+			git tag $tag_args testTag &&
+			test_must_fail git -C ../child1 fetch --prune --prune-tags origin &&
+			git rev-parse HEAD^ >expect &&
+			git -C ../child1 rev-parse testTag >actual &&
+			test_cmp expect actual &&
+			git -C ../child1 fetch --force --prune --prune-tags origin &&
+			check_child1_tag
+		)
+	"
 }
 
 test_force_fetch_tag "lightweight tag" "-f"
-- 
2.53.0

