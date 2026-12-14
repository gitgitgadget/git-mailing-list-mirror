Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264874;
	b=HECDa67s1xfEvCDhdEJOaCYvgD1kA4zcY/VPoyzfRS2G/Eqg796Gv4fzC1L23VSseLyr
	 djAq3dK8avQrn85njJDpgOCKEj3HFlCfT8HfhV+1eDAp/FEJouA7CdS3slULE99HrVUKy
	 0IeZvkofQJpK4U6vMDZwb5q29rd90czAtptgMZGbOxRCwd+s8S4b3RsjSqdyZJG/vWhlM
	 Oga8BwSY46G7uTYGVadqba6QuA5be3mYKK15XytKUSqOW3L+D26BRsDaqB/M15RtSaqrF
	 OxZgRoLqvkRPHp3SMsY6xhyilAcF3dBL6LguYzZMrFy6yXrswgIRhasSmI6Y/s4Yu5w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264874;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=13xIctRZeT49dyhzqAf4tq1eh92ZxWgtvBhJ8x/m/2E=;
	b=g1zXg9YIVTaki82pnvWyvpQ71ItYHBVVHWyhwb1MSSbtXZ0Aubzs0p7meUT5/23u3na9
	 fh3MNhe4WGpU/tliLXfSZw2ylRRFZAUfvGvNSQw4HsZPeEUwoaXpUC/fjh3UONdNovEuN
	 h+TwJyCZ2QFVPSLkTB4YnJ/fCHjqi3DTMA6ro2THRgPNPvbCK9SRLuYgvQxW7pPHTAz8o
	 4FG44vqPGbEH9RaaU/btwFXR+1lwxaytQK+E0Q9Jesklp7bR2KXh8dng6eHVc7W5L8oYR
	 uSTtxG+bvD4D9CJsCgXUkIQ1cuMN1eyTTlx8udi9BxqIMFPvGVE75tqpH/PDMozeiDw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwKHQQm8;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A9C42606A33E
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A9C42606A33E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=BwKHQQm8
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b92bf1fcc6so62058a91.2
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:14:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264873; x=1797869673; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=13xIctRZeT49dyhzqAf4tq1eh92ZxWgtvBhJ8x/m/2E=;
        b=BwKHQQm88bfZ1TqvX0i7B0MpoVs1ET5wmeGUe++Bkp/v/wb5gdVZwf92DU8pT06EDz
         Xn8u4NaYCaVcBH+Dx+iQUY55QIANMt5RSCXkaHxYpR1gFVfn9NBAyU0D5Y60HlJMyPgs
         IVsHpm5bSBkvSXVlPxpBXpldCFDndr310xTuVETP9l28LGCeV02p+zdmry+BPdpoQC1d
         HK6Sf9M5XQtev6jHTm8IF/1338sUf4HhQZzyaRBjeyMc9aJXQJl18ou+JNkNo7HWzGm0
         HpMolI1BP2iPl6Ep4CQZDwgJchjKQOq7v+XU/sN1b5YBJ0r+DMXjGKZzyGumBDk/6MB2
         6o3g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264873; x=1797869673;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=13xIctRZeT49dyhzqAf4tq1eh92ZxWgtvBhJ8x/m/2E=;
        b=CDNZ9aUEaGwx/HwP0dzsi/csmbhtOdXECTr0t31qwF8F70e/e0UyGm7Rb1yqWyRdUk
         /iS98TNVFT645JUEyrnGdVvp5zvyCQVdsfmxMSS9lMcRAsUB7+OjnCmT1bV1J14XlLLf
         50tBalLHhkzt7OCENbIEY+gwBx9HKt/Z8Ld06C3Vvp0vgnepN//7jpxfjH52NbMjO3NM
         7szPd+mFJeURqReg3i6dkeZdFi25px9EF4sM0Oev+VOnnj72tElpDbilHixBfPHsNoQ3
         b2ds6qOUmSLssUj6xcVNFsz7X5hbYhU1fLt1HEWX4+ud6Evn2X88WZ0P9YuDAJD4IJ2L
         zvdg==
X-Gm-Message-State: AB4q+uGyxQzHZwf9M5Fl2O1JxR7wtNVpGT4O4h3h+YdU9/pVUXQYVE9s
	6R51h9JMh14dx2IZK3DW9Xk9MchbmwfIk9ib2EOqxLJHsFi7b4N5KyjPDVfY5Q==
X-Gm-Gg: AZFdTZcVk+S3plk89AexG+zCv1wSszqILlX2KYo6tMnHP4DxV4djxxjbSrcdgA/E3ru
	/M6Dd68NFNSubWa52wvghwnv2v3nHgBU13zm7AbkjMQOICqDDdn4VFsk1AZ13ue859WQ99RaO/9
	5a0CI55M5jQjx0GNAVRD06aL4QTciAG9IZR3O2ghonEoeLG65BOhW+kvyulZleL2w0DhJG3/Yhi
	WlZ27cv+nVhdYlTbwnjTKK/emRRn1nV0E9QMuy1yGO8Ki8nEhXfud6fPHGqNwjmZjjHyODxyI1F
	BC9rQlR14sWFJyfq1ennTCqROrAx/+Tg6+Op+8GwzqE55FBinWyq6EhF8jiC+yzdTR2z6BZc6qH
	bgzRof7cxTb0hci1akUMWIHOHkfRHQmMr/ZSRSIur7si/xoiyCf6iZmx3VuQDiC11MsUxk0s4JX
	5I4pYSpsEdMPTaisiKRlLG8Ps03fE1DQ79nWPivVNbCFVlgGbcHU/NK+DPx/KCUV+S4Vh4SZoPq
	HNZ1PkN33a1OfrVFJSDMkgoT0pgHFzgSpvRtziASpd2OilT/dMiO1SM+sxYiual2sPHCXgelW+s
	j+WC7TGq/dD4fS+GTOJdafvXrU7jF2YFz4OQnjBg3AZ0SP6GnRjipWaAFVAZdRDN9TbS2NF2bh2
	MxfjTGw==
X-Received: by 2002:a17:90a:dfce:b0:3b5:4162:368e with SMTP id 98e67ed59e1d1-3b8e9fd4728mr4638308a91.25.1797264872973;
        Mon, 14 Dec 2026 08:14:32 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-91.us-west-2.compute.amazonaws.com. [3.42.157.91])
        by smtp.gmail.com with ESMTPSA id d2e1a72fcca58-8ea422ff814sm4010607b3a.8.2026.12.14.08.14.32
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:32 -0800 (PST)
Message-Id: <e835db8482c7dd9527274a1fa9978ce3e98ae3e3.1797264867.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Patrick=20L=C3=BChne?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 16:14:27 +0000
Subject: [PATCH 3/3] =?UTF-8?q?commit-graph:=20don=E2=80=99t=20write=20sta?=
 =?UTF-8?q?le=20parent=20positions=20when=20merging=20layers?=
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit
Fcc: Sent
To: git@vger.kernel.org
Cc: Derrick Stolee <stolee@gmail.com>,
    Elijah Newren <newren@gmail.com>,
    Patrick Steinhardt <ps@pks.im>,
    Taylor Blau <me@ttaylorr.com>,
    Patrick =?UTF-8?Q?L=C3=BChne?= <patrick@luehne.de>,
    =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>

From: =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>

When git commit-graph write --split merges layers, merge_commit_graph()
only keeps the commits it can look up. If a parent commit temporarily
cannot be looked up, this can cause it to be dropped while its children
are kept. If this happens, the dropped parent’s position is cached by
insert_parent_or_die() when handling the children, but this position is
relative to the existing chain.

Later on, write_graph_chunk_data() and write_graph_chunk_extra_edges()
write the children but fail to find their parent among the commits being
written. They then read the parent’s cached position using
find_commit_pos_in_graph(). However, this relative position only still
refers to the intended commit if the layers of the existing chain up to
the parent are not being rewritten. Otherwise, this position now belongs
to the new layer, pointing at a completely different commit than
intended, and the children are written with that wrong parent.

Reject cached positions if they fall outside the layers being retained.
If this happens, fail with an error without touching the existing chain.
This makes all three variants of the test added in the previous commit
succeed.

With bb5da75d61 (commit: use commit graph in
`lookup_commit_reference_gently()`, 2026-02-16), merge_commit_graph()
may keep such a commit in some cases, but the write would later fail
with a different error (“unable to parse commit”). Even then, this
doesn’t solve the issue because the commit can still be dropped, causing
its children to be written with a wrong parent. Specifically, this
happens if none of the commit’s children has been read from the commit
graph when merge_commit_graph() reaches it, for example because the
children are neither ref tips nor parents of new commits.

Signed-off-by: Patrick Lühne <patrick@luehne.de>
---
 commit-graph.c                | 9 ++++++---
 t/t5324-split-commit-graph.sh | 2 +-
 2 files changed, 7 insertions(+), 4 deletions(-)

diff --git a/commit-graph.c b/commit-graph.c
index 8089229ac0..b924b80b60 100644
--- a/commit-graph.c
+++ b/commit-graph.c
@@ -1250,7 +1250,8 @@ static int write_graph_chunk_data(struct hashfile *f,
 				uint32_t pos;
 				if (find_commit_pos_in_graph(parent->item,
 							     ctx->new_base_graph,
-							     &pos))
+							     &pos) &&
+				    pos < ctx->new_num_commits_in_base)
 					edge_value = pos;
 			}
 
@@ -1281,7 +1282,8 @@ static int write_graph_chunk_data(struct hashfile *f,
 				uint32_t pos;
 				if (find_commit_pos_in_graph(parent->item,
 							     ctx->new_base_graph,
-							     &pos))
+							     &pos) &&
+				    pos < ctx->new_num_commits_in_base)
 					edge_value = pos;
 			}
 
@@ -1425,7 +1427,8 @@ static int write_graph_chunk_extra_edges(struct hashfile *f,
 				uint32_t pos;
 				if (find_commit_pos_in_graph(parent->item,
 							     ctx->new_base_graph,
-							     &pos))
+							     &pos) &&
+				    pos < ctx->new_num_commits_in_base)
 					edge_value = pos;
 			}
 
diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index dc0e8f6945..4ae45e380d 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -815,7 +815,7 @@ test_expect_success 'merging all layers fails gracefully if a commit is missing'
 
 test_merge_with_missing_parent () {
 	local which_parent="$1" other_parents="$2" &&
-	test_expect_failure "merging a layer does not write a wrong $which_parent if a commit is missing" '
+	test_expect_success "merging a layer does not write a wrong $which_parent if a commit is missing" '
 		test_when_finished rm -rf merge-missing-parent &&
 		git init merge-missing-parent &&
 		(
-- 
gitgitgadget
