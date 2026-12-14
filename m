Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.171
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797288741;
	b=YUF9RwoFA+RSZf9O77sTZ1iJSAMuVtuK0QgEXl5emTJc3hFujrxojUbZASXDMqKFgq/N
	 DxL8lH4zCM0rvtlemGX7/c9rRcpsc+a+9FPjZzZArQnP47BEYULH8k5VPpWx20yGdOM1H
	 4IBSBz1m1WuykCweVhw3iyl2JW4OSCI0GBro+bA5+wjbWoGpvhTBf2ozcM1eNYwwXDmGN
	 BEq9FuQMap/tC0hzMOx3JwH/0Wj/NkvgwXbQheo/p7EqzBH5/0elzy0DSWtw+cWYWl9hh
	 vg0m+tp4cBqxDHEh0MfRD7KB5Dlf6PZbg9XwwTcA2NzNmMU66jeY/T4t9r9vTWl2s/g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797288741;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=RnpUH930QDa4C5wTgE4y83bXMQa8VeMPABK9pEuFrXw=;
	b=iQwsKYv3qoPNxu11IxF5BhAa6mldYm04MldDwaO1rQZ2dLzJUV3G9HpkKVHNS1gepyap
	 SBLiD26WJnnWwt6HDHHLucvAnfSrB5fj9Ke+K4azdv/RpGgT2x+XmB/lSvzFhW8vlB200
	 avf2QlqQ0Ka8ngffk8kvXoUQ6Y0gGdTrjjU4Wrw96WYSLY2/byKltS263uMMVKKontuFn
	 Y5Zb/JYZ1sjobCVrOeeXi8iu14hynguE4KZ0zUTpwrwpAo/l/ZOVmYAePGtQeQclI6qEr
	 I/nsRg3hifZTk6Ll2xkO047S7DE3QgNG5kvFSS+GzFIQqof27r/q1s0/N/+urqHUF2w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDykfQq3;
	arc=none smtp.remote-ip=209.85.214.171
Received: from mail-pl1-f171.google.com (mail-pl1-f171.google.com [209.85.214.171])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59E08606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 22:52:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59E08606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=sDykfQq3
Received: by mail-pl1-f171.google.com with SMTP id d9443c01a7336-2f0634667aaso3170625ad.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:52:21 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797288741; x=1797893541; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=RnpUH930QDa4C5wTgE4y83bXMQa8VeMPABK9pEuFrXw=;
        b=sDykfQq3d/huZdyvPK+SIbAMcsZfZEgHEWxvkMK3EZlXzvfdku4r23sXXJ6DNu9fpt
         zEhP/wKIW6mXjtl6ru50QaDLVxnnh0nc5gYnrb+I8SvkTZgGxrVcYoTL0L5MSJfjOLzl
         O8k2j5pb/ReAHJhnSEVH7+UXKr7r6yoP9XNQLsV6QvqVMrJX7se4YhorQ95m+jAqLU8b
         ZYyMCFWNRmhEVfjc23Ql9JC7L6cQe9a96ICzzfyIklVXRuGSdbK4Ayrax8dGya0RUF91
         8Y4a9cZ9G3hChz54q9o8rxJ/FZA8phJmCO1Xo9KA9bh0YVUaGnr6XLkcJeyDebBF8C3y
         3srw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797288741; x=1797893541;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=RnpUH930QDa4C5wTgE4y83bXMQa8VeMPABK9pEuFrXw=;
        b=om5OiKxmmCg/7qe7DCtl5SPu/xrm033pS3d8DeSgffPlwjeX0g/vmNPiUGRDjs692J
         3jUd9BsYmb6Z1zQJasTTvwicLMQhBIxVypPZotKTRh09P8QI/1VBwDFymm9OApjZDipF
         CAp16ZADvuWD9yYv4Smz5SGm/qLUMtBch/PhstK2nvWKCP5BlAB7qkpNfAWCd5NJlIkN
         IvORI/d+4qVyTAs6SO2pRgUY82CbDD01SDHL3HzQDLeTU0QXnzE3Iwg8UoEwL2vhDU/Y
         DkswZ+xVyHrnx00S1bpi7fLWb9Mid1DsuS9+2L1oM5PGoVaHIXSj/uDrsG5fS9rEojDH
         EGCw==
X-Gm-Message-State: AB4q+uEI+hW6PpRIK4yh0hhVcyl3fbMLgZA6I5mb061Vm6jKNofPH068
	OEFLRmlv6aTjGfsObPnvPyM4zT2Ha6DU2QIbijg+GbU+V9pXP/GOzpColWXzVg==
X-Gm-Gg: AZFdTZcBn2ljZ1Mbvz2nOGXbbHF1HqkZqnVNesMFi/tQKXgWBliac2rY2C0+eaHLAi5
	09RWkra8K/c2M23LnMD2ZtfzjTWOLWaUUldpYoF6LcyL9EujN2AKxglEuNnyoVg1KrAz2fKv2IR
	Zwc3PKYzRtLchCEKG34OsySzuka1w98X0ppHK70sk7QejVa8I3Vc2Uz5RoklsF+8bXXGxn12wzF
	mQTJl306akIyn2QCU+BMx7689q8+zssFbs3SyNSljZov0pAi/9XJQeyg/v7G1eSATh422Ds1uk1
	vKXAr+tdIMOe6ZoyvIPmi1ErB6tQAMDaa52SY44K747oUgt/HyGxCKKmESZPcB748IWvOJYOqbN
	jSnJjU6TRnpqjEtlsDOcXcYzCicRaLBgQIgQ6NezsZFPP//Gv6X+22QXAR/jd1AHoiTus0nwas9
	2gEnj9psIxzC79TIQ65+n0Pz+f0gWgG+rt+IHo4QEoGj7cc+7D72EcSpCvozBatwS9fal0hBKXV
	YgYo3bZkLrXGQLm8XC5HW2ng/KS2InMdkV33nI649mQwb3212Ov6ChG42BHRJxwkZUna/ZMEcKh
	w4gbP+0kt4BFP8xNNUXyVBjVa92Lo4YhcVCA+3HrIOESgvAYTxMMiNgmcbXCvnQyrc/LckXLk2E
	X5VDfE5UZ
X-Received: by 2002:a17:903:285:b0:2e5:457d:6c20 with SMTP id d9443c01a7336-2f504129e17mr2193855ad.23.1797288740563;
        Mon, 14 Dec 2026 14:52:20 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-42-157-140.us-west-2.compute.amazonaws.com. [3.42.157.140])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f5085759e3sm601165ad.53.2026.12.14.14.52.17
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 14:52:19 -0800 (PST)
Message-Id: <pull.2362.git.1797288737506.gitgitgadget@gmail.com>
From: "Nils Andre via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 22:52:17 +0000
Subject: [PATCH] refspec: index exclusions when filtering a ref map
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
Cc: Nils Andre <nils@nilsand.re>,
    Nils Andre <nils@nilsand.re>

From: Nils Andre <nils@nilsand.re>

A lazy fetch passes one refspec per object to "git fetch --stdin".
For each entry in the ref map, apply_negative_refspecs() scans the
entire list looking for negative refspecs. With N object IDs this tests
the negative bit N squared times even though none of the items can
exclude a ref.

Collect the exclusions once and return the map unchanged if there
are none. An early return alone would leave the quadratic scan in
place as soon as the caller adds a single exclusion. Look up exact
exclusions in a strset that borrows the parsed names, and group
wildcard exclusions by the lengths of their literal prefixes and
suffixes.

Each negative pattern has one '*'. Among patterns with three bytes
before the '*' and two after it, only 'abc*yz' can match 'abcdefxyz'.
Binary search each group using the corresponding slices of the name.
Reject groups whose literals would overlap, but allow '*' to match
an empty string, just as match_refname_with_pattern() does.

This avoids constructing and hashing a temporary string for each pair
of lengths. If every pattern has different lengths we still visit
every group. Only the temporary array is sorted, preserving the order
of the surviving refs in FETCH_HEAD.

Keep the original scan for maps of at most eight refs. Building the
index for one ref and 20000 exact exclusions increased a local fetch
from 5.2 to 7.5 ms. Eight is a compromise: pattern matching starts to
benefit sooner than exact matching. With 20000 exact exclusions and
16 or 32 refs the index can still cost about 1 ms more than a scan.

Elapsed seconds from t/perf/p5553 on Linux (best of three):

  Fetch                                  before   after
  40000 object IDs                         0.66    0.04
  40000 object IDs, one exclusion          0.66    0.04
  20000 refs, two wildcard exclusions      0.05    0.06
  20000 refs, 10000 exact exclusions       0.38    0.05
  20000 refs, 1000 trailing wildcards      0.14    0.04
  20000 refs, 1000 leading wildcards       0.23    0.06
  20000 refs, 400 distinct length pairs    0.10    0.08

The two-pattern row differs by one timer tick. In 25 alternating runs
of a separate 20000-ref fixture with the same two patterns, the median
was 79.4 ms before and 79.7 ms after this change.

Signed-off-by: Nils Andre <nils@nilsand.re>
---
    refspec: index exclusions when filtering a ref map

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2362%2FNilsIrl%2Frefspec%2Ffilter-negative-batches-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2362/NilsIrl/refspec/filter-negative-batches-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2362

 refspec.c                         | 140 +++++++++++++++++++++++++++++-
 t/perf/p5553-fetch-refspecs.sh    |  81 +++++++++++++++++
 t/t5582-fetch-negative-refspec.sh |  56 ++++++++++++
 3 files changed, 275 insertions(+), 2 deletions(-)
 create mode 100755 t/perf/p5553-fetch-refspecs.sh

diff --git a/refspec.c b/refspec.c
index 7cb479983b..ad8c100525 100644
--- a/refspec.c
+++ b/refspec.c
@@ -5,6 +5,7 @@
 #include "hash.h"
 #include "hex.h"
 #include "string-list.h"
+#include "strmap.h"
 #include "strvec.h"
 #include "refs.h"
 #include "refspec.h"
@@ -468,21 +469,156 @@ int refspec_find_match(struct refspec *rs, struct refspec_item *query)
 	return -1;
 }
 
+struct negative_pattern {
+	const char *prefix, *suffix;
+	size_t prefix_len, suffix_len;
+	/* Only the first pattern in a group needs its size. */
+	size_t group_size;
+};
+
+struct negative_refspecs {
+	struct strset exact;
+	struct negative_pattern *patterns;
+	size_t nr;
+};
+
+static int cmp_negative_pattern(const void *va, const void *vb)
+{
+	const struct negative_pattern *a = va, *b = vb;
+	int cmp;
+
+	if (a->prefix_len != b->prefix_len)
+		return a->prefix_len < b->prefix_len ? -1 : 1;
+	if (a->suffix_len != b->suffix_len)
+		return a->suffix_len < b->suffix_len ? -1 : 1;
+	cmp = memcmp(a->prefix, b->prefix, a->prefix_len);
+	if (cmp)
+		return cmp;
+	return memcmp(a->suffix, b->suffix, a->suffix_len);
+}
+
+/*
+ * A negative pattern has one '*'. Among patterns with the same prefix
+ * and suffix lengths, only one pair of literals can match a given name.
+ * Look up that pair directly, without copying any part of the name.
+ */
+static bool negative_refspecs_match(struct negative_refspecs *neg,
+				    const char *name)
+{
+	const struct negative_pattern *patterns = neg->patterns;
+	size_t len;
+
+	if (!strset_empty(&neg->exact) && strset_contains(&neg->exact, name))
+		return true;
+	if (!neg->nr)
+		return false;
+
+	len = strlen(name);
+	for (size_t i = 0; i < neg->nr; i += patterns[i].group_size) {
+		struct negative_pattern key = patterns[i];
+
+		/* '*' can match nothing, but the literals cannot overlap. */
+		if (key.prefix_len + key.suffix_len > len)
+			continue;
+		key.prefix = name;
+		key.suffix = name + len - key.suffix_len;
+		if (bsearch(&key, &patterns[i], key.group_size,
+			    sizeof(*patterns), cmp_negative_pattern))
+			return true;
+	}
+	return false;
+}
+
+static void negative_refspecs_init(struct negative_refspecs *neg,
+				   const struct refspec *rs)
+{
+	struct negative_pattern *patterns = NULL;
+	size_t nr = 0, alloc = 0;
+
+	/*
+	 * A lazy fetch may have one positive refspec per object. Collect
+	 * exclusions once instead of scanning all refspecs for each ref.
+	 */
+	for (int i = 0; i < rs->nr; i++) {
+		const struct refspec_item *item = &rs->items[i];
+		const char *star;
+
+		if (!item->negative)
+			continue;
+		if (!item->pattern) {
+			/* Borrow the names; the refspec outlives the index. */
+			if (strset_empty(&neg->exact))
+				strset_init_with_options(&neg->exact, NULL, 0);
+			strset_add(&neg->exact, item->src);
+			continue;
+		}
+
+		star = strchr(item->src, '*');
+		if (!star)
+			BUG("negative pattern '%s' has no '*'", item->src);
+		ALLOC_GROW(patterns, nr + 1, alloc);
+		patterns[nr++] = (struct negative_pattern) {
+			.prefix = item->src,
+			.suffix = star + 1,
+			.prefix_len = star - item->src,
+			.suffix_len = strlen(star + 1),
+		};
+	}
+
+	QSORT(patterns, nr, cmp_negative_pattern);
+	for (size_t i = 0, end; i < nr; i = end) {
+		end = i + 1;
+		while (end < nr &&
+		       patterns[end].prefix_len == patterns[i].prefix_len &&
+		       patterns[end].suffix_len == patterns[i].suffix_len)
+			end++;
+		patterns[i].group_size = end - i;
+	}
+	neg->patterns = patterns;
+	neg->nr = nr;
+}
+
+static bool should_index_negative_refspecs(const struct ref *ref)
+{
+	/* For a handful of refs, scanning costs less than building an index. */
+	for (int i = 0; ref && i < 8; i++)
+		ref = ref->next;
+	return !!ref;
+}
+
 struct ref *apply_negative_refspecs(struct ref *ref_map, struct refspec *rs)
 {
+	struct negative_refspecs neg = { .exact = STRSET_INIT };
+	bool indexed = should_index_negative_refspecs(ref_map);
 	struct ref **tail;
 
+	if (indexed) {
+		negative_refspecs_init(&neg, rs);
+		if (!neg.nr && strset_empty(&neg.exact))
+			return ref_map;
+	}
+
 	for (tail = &ref_map; *tail; ) {
 		struct ref *ref = *tail;
+		bool exclude;
 
-		if (refname_matches_negative_refspec_item(ref->name, rs)) {
+		if (indexed)
+			exclude = negative_refspecs_match(&neg, ref->name);
+		else
+			exclude = refname_matches_negative_refspec_item(
+				ref->name, rs);
+
+		if (exclude) {
 			*tail = ref->next;
 			free(ref->peer_ref);
 			free(ref);
-		} else
+		} else {
 			tail = &ref->next;
+		}
 	}
 
+	free(neg.patterns);
+	strset_clear(&neg.exact);
 	return ref_map;
 }
 
diff --git a/t/perf/p5553-fetch-refspecs.sh b/t/perf/p5553-fetch-refspecs.sh
new file mode 100755
index 0000000000..4884f877f8
--- /dev/null
+++ b/t/perf/p5553-fetch-refspecs.sh
@@ -0,0 +1,81 @@
+#!/bin/sh
+
+test_description='filtering large batches of fetch refspecs'
+. ./perf-lib.sh
+
+test_perf_fresh_repo
+
+# Lazy fetches pass one refspec per object. Repeat a local object ID so
+# the ref map grows without having to create or transfer more objects.
+test_expect_success 'prepare a batch of object IDs' '
+	test_commit base &&
+	oid=$(git rev-parse HEAD) &&
+	test_seq 40000 | sed "s/.*/$oid/" >oids
+'
+
+test_perf 'fetch 40000 object IDs' '
+	git fetch -q --dry-run --no-tags --stdin . <oids
+'
+
+test_perf 'fetch 40000 object IDs with one exclusion' '
+	git fetch -q --dry-run --no-tags --stdin . "^refs/heads/*" <oids
+'
+
+# The exact names and trailing wildcards remove the first half of the
+# topic branches. The leading wildcards instead match by suffix.
+test_expect_success 'prepare a remote with 20000 refs' '
+	branch=refs/heads/team/feature/topic/branch- &&
+	git clone --bare --ref-format=reftable . server &&
+	test_seq -f "create $branch%05d HEAD" 0 19999 |
+	git -C server update-ref --stdin &&
+	test_seq -f "^$branch%05d" 0 9999 >exact &&
+	test_seq -f "^$branch%04d*" 0 999 >patterns &&
+	test_seq -f "^*%04d" 0 999 >suffixes
+'
+
+test_perf 'fetch one ref with 10000 exact exclusions' '
+	git fetch -q --dry-run --no-tags --stdin server HEAD <exact
+'
+
+test_perf 'fetch 20000 refs with two wildcard exclusions' '
+	git fetch -q --dry-run --no-tags server \
+		"refs/heads/team/*:refs/result/*" "^refs/heads/team/*0" \
+		"^refs/heads/other/*"
+'
+
+test_perf 'fetch 20000 refs with 10000 exact exclusions' '
+	git fetch -q --dry-run --no-tags --stdin server \
+		"refs/heads/team/*:refs/result/*" <exact
+'
+
+test_perf 'fetch 20000 refs with 1000 wildcard exclusions' '
+	git fetch -q --dry-run --no-tags --stdin server \
+		"refs/heads/team/*:refs/result/*" <patterns
+'
+
+test_perf 'fetch 20000 refs with 1000 suffix exclusions' '
+	git fetch -q --dry-run --no-tags --stdin server \
+		"refs/heads/team/*:refs/result/*" <suffixes
+'
+
+# No two patterns share both literal lengths, and none match.
+test_expect_success 'vary the lengths on either side of the wildcard' '
+	prefix=x &&
+	for i in $(test_seq 20)
+	do
+		suffix=y &&
+		for j in $(test_seq 20)
+		do
+			echo "^$prefix*$suffix" &&
+			suffix=${suffix}y || return 1
+		done &&
+		prefix=${prefix}x || return 1
+	done >varied
+'
+
+test_perf 'fetch 20000 refs with 400 different wildcard lengths' '
+	git fetch -q --dry-run --no-tags --stdin server \
+		"refs/heads/team/*:refs/result/*" <varied
+'
+
+test_done
diff --git a/t/t5582-fetch-negative-refspec.sh b/t/t5582-fetch-negative-refspec.sh
index ae32f8178a..322b30ab65 100755
--- a/t/t5582-fetch-negative-refspec.sh
+++ b/t/t5582-fetch-negative-refspec.sh
@@ -104,6 +104,53 @@ test_expect_success "fetch with negative pattern refspec does not expand prefix"
 	)
 '
 
+test_expect_success 'fetch --stdin mixes exact and wildcard exclusions' '
+	for name in exact exact-more a/one a/keep a/two b/one b/two \
+		prefix pre/sub/fix xy other-end
+	do
+		git -C one update-ref "refs/source/$name" HEAD || return 1
+	done &&
+	git -C three fetch --stdin ../one <<-\EOF &&
+	^refs/source/exact
+	refs/source/*:refs/result/*
+	^refs/source/b/*one
+	^refs/source/a/*two
+	^refs/source/a/*one
+	^refs/source/a/*two
+	^refs/source/pre*fix
+	^refs/source/xy*y
+	^*-end
+	^refs/source/exact
+	EOF
+	test_write_lines a/keep b/two exact-more xy >expect &&
+	git -C three for-each-ref --format="%(refname:strip=2)" \
+		refs/result/ >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'filtering preserves the order of FETCH_HEAD' '
+	git -C one rev-parse main alternate >expect &&
+	git -C three fetch --no-tags ../one refs/heads/main HEAD \
+		refs/heads/alternate ^@ &&
+	cut -f1 three/.git/FETCH_HEAD >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'a negative pattern can exclude a raw object ID' '
+	oid=$(git -C one rev-parse main^) &&
+	git -C one rev-parse main alternate >expect &&
+	test_seq 10 | sed "s/.*/$oid/" >oids &&
+	git -C three fetch --no-tags --stdin ../one refs/heads/main \
+		refs/heads/alternate "^$oid*" <oids &&
+	cut -f1 three/.git/FETCH_HEAD >actual &&
+	test_cmp expect actual
+'
+
+test_expect_success 'a bare wildcard can exclude all refs' '
+	git -C three fetch --no-tags ../one "refs/source/*:refs/none/*" "^*" &&
+	test_must_be_empty three/.git/FETCH_HEAD
+'
+
 test_expect_success "fetch with negative refspec avoids duplicate conflict" '
 	(
 		cd one &&
@@ -125,6 +172,15 @@ test_expect_success "fetch with negative refspec avoids duplicate conflict" '
 	test_cmp expect actual
 '
 
+test_expect_success 'push matches negative patterns against destination names' '
+	git -C one push ../three "refs/heads/dups/*:refs/result-push/*" \
+		"^refs/result-push/b*" "^refs/heads/dups/a*" &&
+	test_write_lines a c >expect &&
+	git -C three for-each-ref --format="%(refname:strip=2)" \
+		refs/result-push/ >actual &&
+	test_cmp expect actual
+'
+
 test_expect_success "push --prune with negative refspec" '
 	(
 		cd two &&

base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
gitgitgadget
