Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.69
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797429134;
	b=knDOn2Bk7IQ9JKiuWvkkOR8SefApxsGWPB+juLCoJnpA1YIgLVXE60+MV9KQjo4zmTR8
	 pEkj9peH27PlIDwA3RHCsOJ2QIQECbEi0Y7M9HLf8GZyn2YlrHQlAXVKE7a5xmoiiC8GL
	 SPab+x4mihQIhJKhzwB62Q9JtYJjJH+KaO798F/z4flnsdXU+SSZ145MUSNtmgu07E0yS
	 uSBMBjWulJwOECsMafFT9NFD5MaOYi+12DXTOFPraYicyVF6slyyCZp7q+kYTLxa9Mv7Z
	 u55csWLGlsJCmww8xy+10pgMsTUGmO+i81KkUAP6xPx5bOHZOfOyqgrxzrHuzklNLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797429134;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Received:Date:In-Reply-To:Mime-Version:
	 References:X-Mailer:Message-ID:Subject:From:To:Cc:Content-Type;
	bh=Bt4mBNonV9MACv67W6hii18e/AEzqRBBPl9QtRcXGVU=;
	b=axVWwgtr+WpyzKJFXLZU8qI9DCiM1tvLw67ibo72BMePWS3SSUFX6zK/n64a+gaBkPdC
	 ECUVel0NayIcJSWfIcyMPS7E9oxJLSC9AOiDoy1OH+J0UY9kJLI/Tz/gW3x52XNJEqn+D
	 8ToHCH+Oc6lTJ2oyLWOzsiv1fKBlO3ys87pKXWtkS2HJuqOd+UkMs0bCg3gxnaWrEn5AW
	 qSX3oS9sxSXxrLBrVvEtY7X1xmbdD3yf/bmGZMq7tuInBr/AjWWGXq5SczRAYiv9G99hN
	 krpAwQWlfe7yoYDtCc9DTjthWYaIYMim4OUAQQmtIpO77EkGw6GXKQiw8M42kPcjPyg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=google.com;
	spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com;
	dkim=pass header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TEWKNOY8;
	arc=none smtp.remote-ip=209.85.221.69
Received: from mail-wr1-f69.google.com (mail-wr1-f69.google.com [209.85.221.69])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id DDC48606A32E
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 13:52:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org DDC48606A32E
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=google.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=flex--dmnk.bounces.google.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=google.com header.i=@google.com header.a=rsa-sha256 header.s=20260707 header.b=TEWKNOY8
Received: by mail-wr1-f69.google.com with SMTP id ffacd0b85a97d-4deca7972c7so1645687f8f.1
        for <git@vger.kernel.org>; Wed, 16 Dec 2026 05:52:13 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=google.com; s=20260707; t=1797429132; x=1798033932; darn=vger.kernel.org;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Bt4mBNonV9MACv67W6hii18e/AEzqRBBPl9QtRcXGVU=;
        b=TEWKNOY8vCwcb0CHPiTdyRJ8Hxp7nqzxCtMj8xEBE87lT10W0nkD5oexyqbsf7fZB4
         TitL3ZrT354BhizTEJ7OqWqBAht92A5guV13MmXk3kM8hYPYXeweyYgzD4bWFl/2kAaf
         zz1aUNjYrRNq0tDM9NKYk41klvgmDCXBfEoQ67O9VGbVbgRK4AbCTUbmcnRQIp0FSGqw
         ItlysS4Bq3IsjwKQUtkNr7YB6TVNYBhhJI2I8XGllgQ0k4Mqs/6N3/lB4OAYhI8DEjpC
         Z7JSv0XSdlElrg9xTNIoHpZAHMrUqtz+GyjtpnNEAjXc+59yJV4twgjWs9PCTs4W0Mfg
         R6kA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797429132; x=1798033932;
        h=content-type:cc:to:from:subject:message-id:references:mime-version
         :in-reply-to:date:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=Bt4mBNonV9MACv67W6hii18e/AEzqRBBPl9QtRcXGVU=;
        b=m7E5ofpP90SxbPWEJ7UkBl7oh9aTuYMnnrCo4nt/pguapOxNKtz+/K8+1KQHtdtZ5U
         jWQdAg9ad69XqVoHrxP8MhZ/BrbCZHIsGINwBxM2HmfO3e4sTaBOPgw1t5nvKSgk2D5h
         InbQ6T0SS/xj9Mw4e0///XT5AoJvkFJz+bweMi8GBicq3uRs1IgPksZJxl0mJbBsOxO9
         o8Ua0uQhe9InmI1+dPIPejBzZPKbcNYqTovXNbY9nsDqzJAf/CWHTyQ9q3hWG0nazxvP
         67DfabGE8Dpwfv9kUjbwaoLjnbExp8BySq87QOjgRXxJVmcd49wA92pPRIaREpRU6g5A
         upww==
X-Gm-Message-State: AB4q+uF0i5nMjlrRgP7H70pZKCGV9TBB3TNVwM/2X9OLvO3GOsLoiIDP
	tyOikI2B5Ghqlbwa4BX/CWj6DBekoW6INUoVf31wBMTuEYArBhFah8XedsFKKQIHBP0xCbV+bGq
	Dvss8Sz8lUx9pDE8bFESeKyNjZEMsblKaVctKHxCSyQ1DGYkIkhKbgaKVfOyNGuxpJMvhXcgIyD
	W0WN+XAc/uYgbIs3UkuglZ2Q==
X-Received: from wrib15.prod.google.com ([2002:a05:6000:18af:b0:4a6:aeba:be4a])
 (user=dmnk job=prod-delivery.src-stubby-dispatcher) by 2002:a05:6000:420b:b0:4a7:b8ab:df75
 with SMTP id ffacd0b85a97d-4ea5c8e6c68mr5827096f8f.44.1797429131665; Wed, 16
 Dec 2026 05:52:11 -0800 (PST)
Date: Wed, 16 Dec 2026 14:52:11 +0100
In-Reply-To: <20261119192316.2688525-1-dmnk@google.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
References: <20261119192316.2688525-1-dmnk@google.com>
X-Mailer: git-send-email 2.98.0.rc1.278.g4ba0cf19fe-goog
Message-ID: <20261216135211.24676-1-dmnk@google.com>
Subject: [PATCH v3] filter-branch: check hex oids in state-branch map
From: Dominik Maier <dmnk@google.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>, Grant Moyer <dev@grantmoyer.com>, 
	Michele Locati <michele@locati.it>, dmnk+artist@google.com
Content-Type: text/plain; charset="UTF-8"

Loading a state branch in git-filter-branch writes commit-map files
using unvalidated names from filter.map, allowing entries with slashes
or ".." to write outside the temporary map directory.

When --state-branch restores filter.map, each "from:to" line is split
and written directly to "../map/$from_commit" without checking either
side.

Read entries with "IFS= read -r" and require the source ID to be
non-empty lowercase hex. Restrict the target field to lowercase hex
digits and spaces, since it may be empty for pruned commits or list
multiple space-separated commits expected by $(map "$parent").

Signed-off-by: Dominik Maier <dmnk@google.com>
---
Changes in v3:
- Keep echo instead of switching to printf (Patrick Steinhardt).
- Drop spaces around | and add blank lines around case blocks (Patrick
  Steinhardt).
- Rebase onto master (2b8f67cf02) and cover non-hex target entries in
  t7003.
- v2: https://lore.kernel.org/git/20261130162211.3369007-1-dmnk@google.com/
- v1: https://lore.kernel.org/git/20261119192316.2688525-1-dmnk@google.com/

 git-filter-branch.sh     | 15 ++++++++++++++-
 t/t7003-filter-branch.sh | 26 ++++++++++++++++++++++++++
 2 files changed, 40 insertions(+), 1 deletion(-)

diff --git a/git-filter-branch.sh b/git-filter-branch.sh
index 9aa07be..3bcf0e6 100755
--- a/git-filter-branch.sh
+++ b/git-filter-branch.sh
@@ -298,12 +298,25 @@ then
 
 		git show "$state_commit:filter.map" >"$tempdir"/filter-map ||
 			die "Unable to load state from $state_branch:filter.map"
-		while read line
+		while IFS= read -r line
 		do
 			case "$line" in
 			*:*)
 				from_commit=${line%:*}
 				to_commit=${line#*:}
+
+				case "$from_commit" in
+				""|*[!0-9a-f]*)
+					die "Unable to load state from $state_branch:filter.map"
+					;;
+				esac
+
+				case "$to_commit" in
+				*[!0-9a-f\ ]*)
+					die "Unable to load state from $state_branch:filter.map"
+					;;
+				esac
+
 				echo "$to_commit" >../map/"$from_commit";;
 			*)
 				die "Unable to load state from $state_branch:filter.map";;
diff --git a/t/t7003-filter-branch.sh b/t/t7003-filter-branch.sh
index 801cc83..229677f 100755
--- a/t/t7003-filter-branch.sh
+++ b/t/t7003-filter-branch.sh
@@ -560,4 +560,30 @@ test_expect_success 'filter-branch handles ancestor rewrite' '
 	git diff-tree HEAD^ ancestor
 '
 
+test_expect_success 'state-branch rejects non-hex or path-traversing filter.map entries' '
+	test_when_finished "rm -f escaped && git update-ref -d refs/heads/bad-state" &&
+	bad_blob=$(printf "../../escaped:injected\n" | git hash-object -w --stdin) &&
+	bad_tree=$(printf "100644 blob %s\tfilter.map\n" "$bad_blob" | git mktree) &&
+	bad_commit=$(echo "bad state" | git commit-tree "$bad_tree") &&
+	git update-ref refs/heads/bad-state "$bad_commit" &&
+	test_must_fail git filter-branch -f --state-branch refs/heads/bad-state HEAD 2>err &&
+	test_grep "Unable to load state from refs/heads/bad-state:filter.map" err &&
+	test_path_is_missing escaped &&
+
+	head_oid=$(git rev-parse HEAD) &&
+	bs_blob=$(printf "%s\\\\:%s\n" "$head_oid" "$head_oid" | git hash-object -w --stdin) &&
+	bs_tree=$(printf "100644 blob %s\tfilter.map\n" "$bs_blob" | git mktree) &&
+	bs_commit=$(echo "backslash state" | git commit-tree "$bs_tree") &&
+	git update-ref refs/heads/bad-state "$bs_commit" &&
+	test_must_fail git filter-branch -f --state-branch refs/heads/bad-state HEAD 2>err &&
+	test_grep "Unable to load state from refs/heads/bad-state:filter.map" err &&
+
+	to_blob=$(printf "%s:../../injected\n" "$head_oid" | git hash-object -w --stdin) &&
+	to_tree=$(printf "100644 blob %s\tfilter.map\n" "$to_blob" | git mktree) &&
+	to_commit_obj=$(echo "bad target state" | git commit-tree "$to_tree") &&
+	git update-ref refs/heads/bad-state "$to_commit_obj" &&
+	test_must_fail git filter-branch -f --state-branch refs/heads/bad-state HEAD 2>err &&
+	test_grep "Unable to load state from refs/heads/bad-state:filter.map" err
+'
+
 test_done

base-commit: 2b8f67cf026274450a444a363100d33b45040298
-- 
2.98.0.rc1.278.g4ba0cf19fe-goog

