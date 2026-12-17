Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522551;
	b=r1vXteum51QAK6vZFAAskNATofFuDwlLBsGBohF6TCY3WddSh/byj+7e8H8zgSiNKbit
	 a5GVoDP+KKZ0JWY8nLHuYiQ5ShKRNkKsD5X6EPu94+nwccbYUYE0+MFvEtbzz8oyK41o6
	 kf3l2EFyfiRHxfxlMF5FrlIux4c+877C+PGRYDg70wtpkemTs6+WUp9DTHmy651mglu6w
	 rvvT4NsE5Ft1xWxEXAb62NhRI0LmIz4u/DcVIL8bdYGXYjHqNQjKGiWHJQZYXo+p3eJj+
	 +SuPpIlEi+N1zaBTEsxv+twPGBF3qu1g1ulGwETPTdo0vuV5yMZ/lAD/IgGhPgu63ig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522551;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=E5CdaB/9Hf/N6nZOFyCnWLuNbPgq7lcpMAwt1gaAp+w=;
	b=SE7lxmtOKVVrVL0tKQUqoRyXiPRMKTO4lCDuQyAAy5ULcZr6VHhaN4HoftZqy31da1fp
	 u60VpgxE00O/lxcXenqddzyyjyXotmJqcL+YBLuWU+aQIZvGbPqPmjFn/yqFFxg335pfs
	 aufroEeTEGNHC009xQc1dCSbKsxOQ1HaiJLBq86QEQcf9Al6mFr4RYi4smDG6e+cLFNXG
	 M/pfcWTFV/3DI7eYc8fLr1pFiTIm3qxb3KZLtBq6+vgOgjMGKLrQ5n1dsTgrq1dJBKbhD
	 EfGj8PGoybKDvLAOL0BkEgESr0ov6PNRtX6rR3Q0KrxlNKdpzpDjzPjMCG32HT7DDYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COlmBbDy;
	arc=none smtp.remote-ip=209.85.221.50
Received: from mail-wr1-f50.google.com (mail-wr1-f50.google.com [209.85.221.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D0A3A606A33A
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:49:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D0A3A606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=COlmBbDy
Received: by mail-wr1-f50.google.com with SMTP id ffacd0b85a97d-4eb2bb4c578so708201f8f.0
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:49:10 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522549; x=1798127349; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=E5CdaB/9Hf/N6nZOFyCnWLuNbPgq7lcpMAwt1gaAp+w=;
        b=COlmBbDyP0KlTRdfFTIGemdx4Kfrg4Q7ChMs+Gjnb4PLiO1fRKS2nuv7jvEESs82r9
         b2LjCmOopNjihjjmu6w0COw6azIBYLzwGQROkvL5CvM1Ujg8Ezfdo6jgbhRZCIwrekCp
         /6Uc6bIAw5Uz7BPzMaAw6aQP6NzE50nPOLV9/4N9vDnzH6VL2tjYZ5BlPNhI1kZh9TpJ
         gCoqioCUBa3r1qME+5g0fxk7liUaJW9tmTDlHg6tC+6NhCdpbuMgKb5qZRy6Rpux3HkT
         9xg1x7hvc5/mvOBZbF25Yr5IPgmIxhxPxaJIGFotJR3W//fGRi38g1gQPwXYejnxhBu1
         u/Cg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522549; x=1798127349;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=E5CdaB/9Hf/N6nZOFyCnWLuNbPgq7lcpMAwt1gaAp+w=;
        b=Al5MJ8sWF3HeOXnqvEUzxqow8snijsLQQ+iNEHMrWsOm7ZTjWBQaYmrfEl335O5LaQ
         sMk4VU7pa0gl/xRTHVsHsN0arTkZapRVRjUa0PAZ6cb26lQwslqM5yYkkwqUX3EsAaEE
         oXUWv8KUzPi79JYfeMnjhTEGgsoU1DeZ8AJHxM290t4yhlYLk4Nz42tI/smT1uzdxFHi
         JwQD9ckQtkb6lXLkr6L7TbmNOKogrJG1PL+V/hCVnZ60GXNvfiXXCKcobZEp9Dj4i8rJ
         GL2ti0Mgt9y/W+rIAnKm7ZLvEOewie8ms7W2UrRqxXBHQpmZBNevmbNLPsmzCwhHZu0t
         KVQg==
X-Gm-Message-State: AB4q+uFKEorhS5Xi85LxKtU8w47fbqc3XUBf3+4Vb6AtIk0a+j8CIKbV
	hvOSKbgdq4gnIJ3MeEN3yHACAFdxDHUwd0cD/tRKKTmgUe61LP68aqZcIesL0qM3
X-Gm-Gg: AZFdTZeUJmN2RMumL7O8OtEh306TPz58g/V+bBxDIEetuJJUqj/WdYOmXg84YRUx1MG
	Ml9rYyrtcKm6W7KRb2YcVKTjLiQGL+nnEztt5PsNGGn596R7bGpc9XWTgvtdhyXmz6X/DnDSM9v
	nPIJnf8Vz9WADLoiQIjtgluePiya1oT+ZRS7XG+rzbxJCrQOTU3xPTbqrKL1yXZHBf5ef8jCE+L
	rMsj05FcCW5tLBZtn05WtY1TqmB9dWIHmA48f6HJPC9EHxqd9UmsDmoL7zQgNzxMH0U4ufVBRQl
	75TS1fNQxngZyTo9653VVVFySSXdxWxVpBVKiadmthRXYCh2v65YrhdtRAc2R3vD2tMcwz96mHP
	Qif3GtDAx4CJyKI/0swOkbxKs708YaOLvLqrwJxTKWH6XtHN/veMiUkydyGE8ySLvQ3xjFBZHRY
	7JNnpOwVSjNa8m3kH83mJcYNdDrGshdKOIEeb2CYFb+Esnvud5bCBRzf8S0+OhwJM7k+kSrho34
	EzYk3aPnK84/1TGwppLZ722mtnx29aTv2G39z4k7Lu4bi61rQRL5o4sAMS8zfwOP5Nmo1qG++0l
	B08id4r1YU3tgtkHGOhHheB0fXQsRF11qnqU105hckSSW1o1HH4ucexYjw0UBEGAAbNl8VSGnZc
	=
X-Received: by 2002:a05:6000:29d8:b0:4ed:33b:fc4a with SMTP id ffacd0b85a97d-4ed033c0108mr247407f8f.1.1797522549057;
        Thu, 17 Dec 2026 07:49:09 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ea5be5c819sm16436780f8f.29.2026.12.17.07.49.08
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:49:08 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v5 2/2] fetch: document that --prune-tags needs --force to update tags
Date: Thu, 17 Dec 2026 15:49:05 +0000
Message-ID: <fe82cf84af6cb9e162b578ce30730d86a190faf7.1797522525.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797522525.git.orgads@gmail.com>
References: <cover.1797497491.git.orgads@gmail.com> <cover.1797522525.git.orgads@gmail.com>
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
a changed tag is rejected unless --force is given:

   ! [rejected]        t1         -> t1  (would clobber existing tag)

This was true when --prune-tags was added in 97716d217c (fetch: add a
--prune-tags option and fetch.pruneTags config, 2018-02-09), because
fetch always clobbered changed tags back then. 0bc8d71b99 (fetch: stop
clobbering existing tags without --force, 2018-08-31) made every tag
update require "+" or --force, including with --prune-tags, but the
docs were not updated.

Fix the docs and the option help to match, and add a test.

Signed-off-by: Orgad Shaneh <orgads@gmail.com>
---
 Documentation/config/fetch.adoc |  3 ++-
 Documentation/git-fetch.adoc    |  8 ++++----
 builtin/fetch.c                 |  2 +-
 t/t5516-fetch-push.sh           | 23 +++++++++++++++++++++++
 4 files changed, 30 insertions(+), 6 deletions(-)

diff --git a/Documentation/config/fetch.adoc b/Documentation/config/fetch.adoc
index 00435e9a16..c939e08251 100644
--- a/Documentation/config/fetch.adoc
+++ b/Documentation/config/fetch.adoc
@@ -48,7 +48,8 @@
 	if not set already. This allows for setting both this option
 	and `fetch.prune` to maintain a 1=1 mapping to upstream
 	refs. See also `remote.<name>.pruneTags` and the PRUNING
-	section of linkgit:git-fetch[1].
+	section of linkgit:git-fetch[1]. Tags that changed on the
+	remote are not updated unless `--force` is given.
 
 `fetch.all`::
 	If true, fetch will attempt to update all available remotes.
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
index 0c65d24e4c..26fba72a7c 100755
--- a/t/t5516-fetch-push.sh
+++ b/t/t5516-fetch-push.sh
@@ -1191,6 +1191,29 @@ test_force_fetch_tag () {
 			child1_tag_matches_testrepo
 		)
 	"
+
+	test_expect_success "fetch --prune-tags needs --force to clobber an existing $tag_type_description" "
+		mk_test testrepo heads/main &&
+		mk_child testrepo child1 &&
+		(
+			cd testrepo &&
+			git tag testTag &&
+			git tag oldTag &&
+			git -C ../child1 fetch origin tag testTag tag oldTag &&
+			>file1 &&
+			git add file1 &&
+			git commit -m 'file1' &&
+			git tag $tag_args testTag &&
+			git tag -d oldTag &&
+			test_must_fail git -C ../child1 fetch --prune --prune-tags origin &&
+			git rev-parse HEAD^ >expect &&
+			git -C ../child1 rev-parse testTag >actual &&
+			test_cmp expect actual &&
+			git -C ../child1 fetch --force --prune --prune-tags origin &&
+			child1_tag_matches_testrepo &&
+			test_must_fail git -C ../child1 rev-parse --verify refs/tags/oldTag
+		)
+	"
 }
 
 test_force_fetch_tag "lightweight tag" "-f"
-- 
2.53.0

