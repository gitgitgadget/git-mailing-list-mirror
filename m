Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797497510;
	b=ZTHRhtk9Axm65VPIRic20SZUc6v1d1/cRlISV3qIgxzXKYAsrw9T9nOS6mwxpprazhX0
	 CPXaji4N2Cwvsn4Ol1iKDkBSuJJElnGE56XUoSuFwqKYXi+KAm2/+tzjH5DVyDAilgfaG
	 AzR9NlyZIjb4t29JsSL+9cEadEe5m6QclXaqfUxhXnxBKVfBeJKlhMZbo9rxl6QY4riBv
	 reh99tLnLMf0XKvQK+wEDFvUyD3q9Xf8ZssaeWiRbZtvHzWccMszNdBE1xaZk5Qjkpdlh
	 pvluki7XIb54DyhtGRQw87P3nNZaX2EK90LQsACPPtV+6UHAGk4EXDyazHezDDEQBOA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797497510;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=DDj8CAgVPMuABDB/udpV2jULnpZYGyCPKcKkiSRF9/0=;
	b=jTHB+UJ+F2ObbyqcQCg86oX7UqqBWV9TMIo3Pt2X1iL+na/LttyQ3z4We0BtGPJQCgIR
	 XsoiXPJvseMLmiPgtKPSc8rQpb3AL3T+a0ZofwLRdPeeQx61sKRMtrkbwk9CalbxtBDJr
	 ZesTaZI0v0kTQBWU3lyNUmqCSfrgAh3J5BGFrsrVmWC+CwLAfsA7+YevYlRiN83hLZoAJ
	 eCZIgdabeiEvghpolGgcyEnEOyJvyD9njHId7G2fFRJj6lJo9yFN9XFFbX7LcvJ0P6YXo
	 xLHVM5dteeR7sCyo59yRtS15WGjcOUcze2dld20zMMoYjihn9V+mz3qoRSNnIZbKb+A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlTLyS2k;
	arc=none smtp.remote-ip=209.85.128.52
Received: from mail-wm1-f52.google.com (mail-wm1-f52.google.com [209.85.128.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2AF8F606A682
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 08:51:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2AF8F606A682
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=TlTLyS2k
Received: by mail-wm1-f52.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so3757935e9.3
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 00:51:50 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797497509; x=1798102309; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=DDj8CAgVPMuABDB/udpV2jULnpZYGyCPKcKkiSRF9/0=;
        b=TlTLyS2k+gN0TpND8u9J/S8O81OVBa73aLivkYgzXKMTOFx705ugPZo73hTvLiWFeA
         xiPiu/nuNhV1XD20hEJtGs3LUecIWaAJcYB17Qdw1+EH+uvCq4vI82LYyi8zlnh/ilcS
         bhKsb2QKcVmWNvpK9v705S0SSKL8JPO5QYeI+Soz3Ew1dR1ynozkwrra1a4mjri4Ddqy
         HFviAJMs7ic22Mxiim+Ha1Kr1avv/DjIazTBicKTB7MpiSjW+ymihFfPicYqoUJpZNcy
         lh861H6ilDOjF2uRoU7XhTpZJpMtlpa1kk3Gy+LttKgGTHtDDL+4eUfV/A01SwBS8MV4
         ReMw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797497509; x=1798102309;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=DDj8CAgVPMuABDB/udpV2jULnpZYGyCPKcKkiSRF9/0=;
        b=VfS07xVFDolgh0MosWK/dYBJm709IuoV8g2wPfhl/KvzoeDcxTCWxS7zSkmpGLaxUC
         SuHng6WbV8CXf02+VhTy3+0zJE4oGxnRxEMF5b7l3lp6+24qcvzyGmk9qzIu209lNqWX
         XaCyNz0mPnRY8VxXCZAISxdKbavXb33J+PsK5oiIIs2SGSlRdokF1Y/F+fEcjNX2PSxl
         QxSwJ6bYyyaRDPvnDZ0Dn1CmI9PoampZ9STHhgm/10LvNULeOH3VCcpmzJY6DKvV3rCa
         QBmqMaR/fqQi8fH8armn6WQs1j0ZlaJ0k7aV76hJu259rXd69g04ohG8lPs931I6oiH1
         Okzg==
X-Gm-Message-State: AB4q+uFBAbPcj6QTnW0DFc0oYFmLlhlsZkQh1fVsVhajhUmfBZ9eTq/B
	tfIJBgsZEE19Yudz2Ns0FANkLJBsxuxAAO2OOiBgd+yICTQ/EpXkpRv4AMMsUkTMDSc=
X-Gm-Gg: AZFdTZfgMvDgJVebBqQz0wyc21r+ZGAWnPpcnmsgGVMQmCvz/Zpj7jBRJJEG497kK2n
	A+hzcwK9sNRy82ht/nFf6LbUwFcwT4OL8BOmaKT3QvUu7xxCKjMSpuDQb55u05EKAott0xdvI62
	QL1N/Rrhrlr8pLNerkeYSGBobd6QirBjRoeGZjv5BGV+Kj+7ypSeacgDthz9LV1R/B4yum5sT83
	YX5WGbQB+aN1kEmcZuRhJ+5JBfWFGPIUfHvEZM6xCnH5GcUguL53w2x5nVJnoEmpSbkdpxFCQH4
	F3wlN6pCI1TvlPWb8vTzkv2b3kaQsXXoBCkXz9NrerWcnwC/63B3Se7XajM+Pv4Lug9D+WOCDeG
	Be8iDJDUJ2fAQu2hg7fiBm5xdcYWuciuSx+UFi65TzKP5hgU/j+rO2S0XF6iLNh0Jr1IA2uB3Ae
	oDXyHP0klIJ7yx1XaWen9rhbqd2lcJjYl9tLR3TBnsZm+ZaP+74T2sKOLM/Ex3ea3u74HhvX0j4
	Z9WcNPk19/fDEsLt7EJY7V4Tv7UQg5Cuec1g3BGKS8BvtC+ogTz3mH2OhMA8P9WchwYpunedx3U
	lzYZgj6EyAsI0Xxs8QBGjszg6UkUgLwZC+ChIqAYJuT/pDZawK+l6Kz5moAvlo3P6opPn5geduI
	=
X-Received: by 2002:a05:600c:198c:b0:4bd:84ee:f6c7 with SMTP id 5b1f17b1804b1-4bd9e0dabdcmr20886615e9.29.1797497508514;
        Thu, 17 Dec 2026 00:51:48 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd8a50d642sm185082035e9.5.2026.12.17.00.51.47
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 00:51:47 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: git@vger.kernel.org
Cc: Patrick Steinhardt <ps@pks.im>,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: [PATCH v4 2/2] fetch: document that --prune-tags needs --force to update tags
Date: Thu, 17 Dec 2026 08:51:45 +0000
Message-ID: <ccb192c0d09cf71b67ad809442dce064ae375fd1.1797497491.git.orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <cover.1797497491.git.orgads@gmail.com>
References: <cover.1797430656.git.orgads@gmail.com> <cover.1797497491.git.orgads@gmail.com>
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
 Documentation/config/fetch.adoc |  5 +++--
 Documentation/git-fetch.adoc    |  8 ++++----
 builtin/fetch.c                 |  2 +-
 t/t5516-fetch-push.sh           | 20 ++++++++++++++++++++
 4 files changed, 28 insertions(+), 7 deletions(-)

diff --git a/Documentation/config/fetch.adoc b/Documentation/config/fetch.adoc
index 00435e9a16..20db14dbfd 100644
--- a/Documentation/config/fetch.adoc
+++ b/Documentation/config/fetch.adoc
@@ -47,8 +47,9 @@
 	`refs/tags/*:refs/tags/*` refspec was provided when pruning,
 	if not set already. This allows for setting both this option
 	and `fetch.prune` to maintain a 1=1 mapping to upstream
-	refs. See also `remote.<name>.pruneTags` and the PRUNING
-	section of linkgit:git-fetch[1].
+	refs. Tags that changed on the remote are not updated unless
+	`--force` is given. See also `remote.<name>.pruneTags` and
+	the PRUNING section of linkgit:git-fetch[1].
 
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
index 0c65d24e4c..21142bc59c 100755
--- a/t/t5516-fetch-push.sh
+++ b/t/t5516-fetch-push.sh
@@ -1191,6 +1191,26 @@ test_force_fetch_tag () {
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
+			child1_tag_matches_testrepo
+		)
+	"
 }
 
 test_force_fetch_tag "lightweight tag" "-f"
-- 
2.53.0

