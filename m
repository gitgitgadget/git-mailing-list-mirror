Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.49
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797264873;
	b=u0C66/NeidnVpprUULpZyydyuZ/GGvJU9To9uDjTjeSEIk1o/qqQbNnDDAE+NS98chBc
	 YkeJApReOw8g7ca+q3JDAc+K2i+2VHAQb0ldmWDKbpIisfQ9Gcf6n0D5mN3ojl5PeTTXJ
	 9luCeFkJp9wkRHy/XUcTBWscf6tqiaDoQj+QCGlBeDrlt8AJNSipw8g3dJcH7S5PAnUjl
	 NkZDAIcJfW7ziEGMPLjuel7aID/5OAflun6ZbB2yXhxyLhnIQiSiSqGZdmOS8S0C0uJiZ
	 cvomGeRU1Ny5cTEkXYVrQsaYeCS419h+XY75Fk/raODhnBY/UgVOL32sMjNryVSMhVw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797264873;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=LvwJ1JlZnPVz0HOiIuM1V9sdnu0OY/kPPBzyliVNb8c=;
	b=ppFYE6sUXs5SSKCgR+V2WEUSG9IC+3CLEBogSK0NEG5iZB5nRXl3e0wB+HkUbVewkM9m
	 LLsBx4fAdo7jY4INnlZLGMfMK2WS3+C13mW8h+UexMYwz60XeAsboDep/GuDxWTq37hpj
	 UUNPRzjjxulyebM+ZvKtw/Oon2py5NOyUqKBkfDmjliZgb9O0Wq1uX1PWxSZmGOE1cpzG
	 9YP2hrOms6uaHO/P7tBg6zq5DssoqYjnyE0laP0ztAkjt8HA/ypBdYnElEZBQ1A3Cw09D
	 5t/ttibnQzb5OpgnMkt6X3dBwuFD/suBy6No2RmNv+/OEBakE5gfE1F/pfZtGDWJ6cA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xGoqH2K;
	arc=none smtp.remote-ip=209.85.216.49
Received: from mail-pj1-f49.google.com (mail-pj1-f49.google.com [209.85.216.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D8AFF606A32C
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 16:14:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D8AFF606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=0xGoqH2K
Received: by mail-pj1-f49.google.com with SMTP id 98e67ed59e1d1-3b44bdcea8aso149474a91.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 08:14:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797264872; x=1797869672; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=LvwJ1JlZnPVz0HOiIuM1V9sdnu0OY/kPPBzyliVNb8c=;
        b=0xGoqH2KDMHLDu2o2IH4oNS02nPSxs+sdzhuWZfFyumL5FtCaGv0DOK3vsb1R/H1JE
         uAzt76B+ADZjbBVEyKaiIeFwg1qhYV7ilSWQ2+fhQGSLkAX8qqi60YFYcP+5qy2hoFqn
         MhPZs7dWwh5oyIvKuvuhg06ujZg6c06QlEiRx4mwB8VIYbetS59u/RkzA3U1/PgXQhPt
         Ab0sg8xmH3tOfHEQAmlYJ26K8jpvAyYPqvHFNYoofRNMtoVePO3OYAVHx3lSOlMLhl0W
         MzRuW2DmvYoj/OMZYz4Nv9R3IT9mabchqGehVGTDeFn3v6/3h98tbwgi2BIW9r0oMJwh
         dIzw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797264872; x=1797869672;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LvwJ1JlZnPVz0HOiIuM1V9sdnu0OY/kPPBzyliVNb8c=;
        b=OwHvhPFWGQyjjmaqIBlYyBu96NfdEQ4J8l2dLxWnZv1jaGLVgFvlgmOZ2O2ol9Ae7m
         yghVXfgKs35I/dR4gKT3eUEl354gZ75op4aSW3ZuNCpsoHjmkyP4htY4NiT2EwhAjply
         mCyZcG++DXeFgZfEX/1JX0bC+5xGwaiTBlABjrKmSB7eN+r07kJ9nDM8W2MEIc9qvSqQ
         UnH0Lu8uvVObhLiaWxs3pKQU0TkSFdiU2lMPIkkVacnIkbhK7GmI2lnFl2WlQI6Cs8ki
         jmPUbZpTFzvKDG14/lx+FxH3t/HGulZX+BFmntHBla4QQJH3P4wNwQBm6MKdIHUfqddM
         nREQ==
X-Gm-Message-State: AB4q+uFWqKZz6/o0sEK7fZRvx2TyHs+RVaWe5bhoJMwW0/+sctuaFqW7
	3yIz6NdJKqZ6CTLDn4TbHoKygHlMPAfrm+uKu7sRytz1Px84E1i2asg+DiA89A==
X-Gm-Gg: AZFdTZfqqGPkntTytgAWnT3KQOop8Wk32nONoSjtz7ex2BXmBaxf6s/NIqTS54FzvPw
	l5J8fdpI2KOexAn/5Yihi/O3KoZE/5TNaFOKvPLRcJQmzagiREQ8zdnFURCqvYaUK74k9k6ex1s
	kw27vEOzxgGy0Kkgyfa54eB7nZyjR5puDINeJA1DUtE8+NS3JlULF8nItZg/HAyFS3wo6lXgufW
	aO5tm0MGzKCZKyzNyzKl7wljAkduoJC0N/Ob1fZ9fASRp/CwTAcX6aMWvnL6x/8BrTNdv+qWqqz
	XGeeAHN3XvUqIOkdKO1YK6jhzRlAuDW7y5z2jKkmUqku5qyt2Ro/ZV2/eUadilBoT6M7zjqzSva
	7Ie47kFQvDIhg0xIy30GG/s11KhclqrwpARcAAdxSV9rLgx45OzoDZoNdFDjybFEF8PXPlN1f9R
	O6LC/5qr3cGHATZvoY+zrFK6ahAYfghaM9pLE/zUE7t/yVPcZWklQGvyidRSnrvLyIaLRZdmNDH
	XTEx6O9tDjAvaaClAiEYX/jpADZyj1vKPT335ReqH9Bw6SZe+7Wv9YYWDSWS2rt/66swe9rMyHb
	qjEIqSx4ZAn15QV+X3M4b8vSYG6ycgMGjsE3mOgIiBp3exlpjdAn2AW8fZL0xot+zwmZ7nAs+ML
	xTvGoZds=
X-Received: by 2002:a17:90b:3fc7:b0:3a0:e568:ed63 with SMTP id 98e67ed59e1d1-3b92b2d338bmr375998a91.8.1797264871932;
        Mon, 14 Dec 2026 08:14:31 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-91.us-west-2.compute.amazonaws.com. [3.42.157.91])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b30b2e6fsm48160915ad.33.2026.12.14.08.14.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 08:14:31 -0800 (PST)
Message-Id: <7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
From: "=?UTF-8?q?Patrick=20L=C3=BChne?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 16:14:26 +0000
Subject: [PATCH 2/3] t5324: demonstrate wrong parent edges after merging
 layers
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

When git commit-graph write --split merges a layer that lists a commit
whose object cannot be found and retains the base layers below it, the
write might succeed but silently record a child with an incorrect parent
in the new layer. git commit-graph verify would then report

  commit-graph parent for <child> is <other commit> != <parent>

Later writes reuse the incorrect parent edge, meaning that the mistake
is carried forward and the new commit graph is broken as well.

Such a situation was discussed on the mailing list in 2020 [1], but the
assumption was that the write would fail either way. However, if the
merge keeps existing base layers, Git resolves the cached commit graph
position of a commit in the existing chain against the new chain, where
it generally points to a completely different commit. In this case, the
merge does not fail but silently continues and writes a wrong parent
edge.

We observed this issue at GitHub several times, presumably triggered by
the race condition described in the previous commit. The wrong parent
edges sometimes formed cycles, which later crashed the multi-pack-index
bitmap writer. Wrong parent edges that don’t form a cycle can silently
give wrong answers to queries such as git branch --contains.

Add three variants of a test that demonstrates the issue and mark them
as known breakages, which the next commit fixes. The test creates a
commit graph layer with commits meeting the necessary preconditions (see
prepare_layer_with_missing_parent()) on top of a base layer, removes the
object of one of the commits in that layer, and then merges the layer,
keeping the base layer. It then checks that the write fails, that the
existing chain is left untouched, and that the child still has its
correct parents. The three variants of the test cover the removed commit
being the child’s first, second, or third parent, as the parent edge is
written by a different code path in each case.

[1] https://lore.kernel.org/git/20200327084248.GA607390@coredump.intra.peff.net/

Signed-off-by: Patrick Lühne <patrick@luehne.de>
---
 t/t5324-split-commit-graph.sh | 68 +++++++++++++++++++++++++++++++----
 1 file changed, 62 insertions(+), 6 deletions(-)

diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
index ac0b0de667..dc0e8f6945 100755
--- a/t/t5324-split-commit-graph.sh
+++ b/t/t5324-split-commit-graph.sh
@@ -766,17 +766,23 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
 '
 
 # Create commit X and its child Y and write them as a new commit-graph
-# layer to trigger the problematic layer merges below. The merge must
-# reach X before Y because reading Y first would cause X to be loaded as
-# well and not dropped. To ensure that, separate Y from the new commits
-# by a child Z, avoid tags, and generate X and Y until the object ID of
-# X sorts before that of Y.
+# layer to trigger the problematic layer merges below. Any commits passed
+# as arguments are added as parents of Y before X, making Y a merge
+# commit. The layer merge must reach X before Y because reading Y first
+# would cause X to be loaded as well and not dropped. To ensure that,
+# separate Y from the new commits by a child Z, avoid tags, and generate
+# X and Y until the object ID of X sorts before that of Y.
 prepare_layer_with_missing_parent () {
+	local other_parents= &&
+	for parent in "$@"
+	do
+		other_parents="$other_parents -p $parent"
+	done &&
 	i=0 &&
 	while true
 	do
 		X=$(git commit-tree -p HEAD -m X$i HEAD^{tree}) &&
-		Y=$(git commit-tree -p $X -m Y$i HEAD^{tree}) || return 1
+		Y=$(git commit-tree $other_parents -p $X -m Y$i HEAD^{tree}) || return 1
 		printf "%s\n" $X $Y | sort -c 2>/dev/null && break
 		i=$((i + 1))
 	done &&
@@ -807,4 +813,54 @@ test_expect_success 'merging all layers fails gracefully if a commit is missing'
 	)
 '
 
+test_merge_with_missing_parent () {
+	local which_parent="$1" other_parents="$2" &&
+	test_expect_failure "merging a layer does not write a wrong $which_parent if a commit is missing" '
+		test_when_finished rm -rf merge-missing-parent &&
+		git init merge-missing-parent &&
+		(
+			cd merge-missing-parent &&
+
+			# Create a base layer too large to be merged below.
+			test_commit_bulk 20 &&
+			git commit-graph write --reachable --split &&
+
+			# Write the second layer and keep a copy of the original
+			# chain and the parents of commit Y to check that the
+			# failing write leaves them untouched.
+			git rev-parse $other_parents >expect &&
+			prepare_layer_with_missing_parent $other_parents &&
+			echo $X >>expect &&
+			test_line_count = 2 $graphdir/commit-graph-chain &&
+			cp $graphdir/commit-graph-chain chain.before &&
+
+			# Delete the object of commit X, even though the commit
+			# graph still points to it.
+			rm $objdir/$(test_oid_to_path $X) &&
+
+			# Add two commits, just enough for the second layer to
+			# be merged into a new one, not touching the base layer.
+			test_commit_bulk 2 &&
+
+			# Commit X cannot be written as its object is missing,
+			# so the write must fail instead of silently recording a
+			# wrong parent for commit Y.
+			test_must_fail git commit-graph write --reachable --split 2>err &&
+			test_grep "missing parent $X for commit $Y" err &&
+			test_path_is_missing $graphdir/commit-graph-chain.lock &&
+			test_cmp chain.before $graphdir/commit-graph-chain &&
+
+			# The commit graph must still declare the original
+			# parents of commit Y, including commit X.
+			git log -1 --format=%P $Y >parents &&
+			tr " " "\\n" <parents >actual &&
+			test_cmp expect actual
+		)
+	'
+}
+
+test_merge_with_missing_parent "first parent" ""
+test_merge_with_missing_parent "second parent" "HEAD~1"
+test_merge_with_missing_parent "third parent" "HEAD~1 HEAD~2"
+
 test_done
-- 
gitgitgadget

