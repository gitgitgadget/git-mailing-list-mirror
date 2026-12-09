Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.180
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840644;
	b=0BSVmHMUNZHzwG1zIjklDaRev4sEEbhk192CXJmyVWjSCnMT3ovY+fovvA8xbE/Slbot
	 rY0wQV3yqrKceOc/9iqkxo2lCo8y0e6NZY6W+VtWxcFxWeL9kYwJtgy6Cr47TuShJsYWQ
	 eqcqoDXQXwxSOsX+qj8x9YecUbFlxB7WmNoruOtJJCa4bDsSdBGF4IBqS8pKLKm+WNu6e
	 wPrih75FWAfG//wW5I6CNEmz7GSVMknid1Lx+Vn8/t63+hZSQJoLBGcm/JSlMruw0Xzem
	 WVkxSbkZrT/69OJUFZBcIQDAcqDHyeBjs0K7fiNhjFrZOSrQjdJ0/zpHllDaxoAOOHA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840644;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=HyCjxiD2A7zm777/BB+ZuANPXD1zArTHg7EY6J1Y7IM=;
	b=lJNVyiCc3kB5FZvs1DIMNj7OdrJSoUZoXQ62K3wmqJvSpRcDGlnE42QgUPHj5JtyAaRq
	 MC5L9oNYUPPz7IJv3Ve6/YYd72brOpl26JiQNmLKguMbf4DXExe4Wm7XbkLKGcWKUnAzu
	 JcZZ4nh02GOmRvzY65V+VigOljsI2gfUaCyMEwiIiKeLJz6ZKO1DaY8D7YWZgmHqDPJvJ
	 rTRsTVWXndwu2F7AxInzqWsipJ0dK/lQrlRS5RsIKv7KpAfNPRuKm9ID/8BdMGvDA6ZHB
	 iBDXm9+yJVJgox+MhmRYcUOCk2tjKtt93NtlO8x6huLnLkksKsSxKdm6naaTRSgvHBQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia5RKpzs;
	arc=none smtp.remote-ip=74.125.82.180
Received: from mail-dy1-f180.google.com (mail-dy1-f180.google.com [74.125.82.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 063C0606A325
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:24:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 063C0606A325
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Ia5RKpzs
Received: by mail-dy1-f180.google.com with SMTP id 5a478bee46e88-3869f03af6aso159212eec.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:24:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840643; x=1797445443; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=HyCjxiD2A7zm777/BB+ZuANPXD1zArTHg7EY6J1Y7IM=;
        b=Ia5RKpzsV5vwXjCDBL8X4rPO4uQOVx43UMWKZixcxr8pflFzD3NNVIKVtAThc6H0u6
         1HEVB2Fn/Jesg2Y4y+Ekg3d4oMGDZ82ABd/T31WWLR5AQF+3BIxaTB0fVKL8UMHlPDRm
         O+nEavJmL5q7Kj35kShgpTn5wa9cCSrj11HD2KDYTJiJr2SetIIfp6tjm8TAWZfYkdID
         TzZXlg2EmKNR3hmWx+TuCVrc7yonJ/O7EZZyUghKcwRx7V2p08rQKzNO5Izx+v2RrAcj
         aHrGNoRAQFlIPmsSbVo+2vrKZ+LYzkf0h1t320BBUwvIIycH/T/JOHLWJ+GHpJHa5IAM
         knKQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840643; x=1797445443;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=HyCjxiD2A7zm777/BB+ZuANPXD1zArTHg7EY6J1Y7IM=;
        b=fbT/t43ksDbrKEW/QQQGNh3Gllf4XFYYZk1dyHg3CSt1yiCW8QEUkAXe/PIwaXd87l
         +1yxhVwcDXdqmluDbpT7MAaZPEVjGlaQOLEx3BFK8m/uE+zagEH79s0BQ50xULNIBfhd
         G0vvi5oK1NdIyb+sqCVJQI+NzpMymzxOzcNKPJ4Ao7D3rd8TKClzjdKa4OZEU9akwS6B
         FP6vNYLlI7d1BGJcjaEK0JFIMpT0alGLFoOemGJSHLqULO0HmzbTtL3wP5GWdanVBAPP
         /1b/srvU/HU2vVMN8RTvGvGJfG3GfkBp+f23BXp+IF7vVBDODnBvcURQOqO/a2XWTSgu
         otqQ==
X-Gm-Message-State: AB4q+uFqK5NKiQD4mq8MwthALADAqRT+z3xCFS+fOe6QPkY6yIfPPEAX
	KOo5YbWaNh+b1BeCUNN6/YkUGqjx+5n4IZ6hQr2C8QcELTYDEot0qNEIXaT9yM1SeLI=
X-Gm-Gg: AZFdTZdf0Z2S3ssaDLqELMAPU0OCCDahb+A9s8SAx2yEi0pa7WkHSUqx3Eg+E5P92Uf
	oRPeluEdtwpOkKPgvFgjYkg/OHJrDM58aAZ3IRg88L/cewE9m99Ovg8uxCA8+ANHZ5ag1D3aund
	vxaYpQtKDAXejSWWLEnp/cDFqHcwqJ/pnvaJLVjrmXXz2OWIISRcrDlWaCHiBZUqUJoB4/it0eU
	oVlV/3YSmtKHC9+XyM6qENsznpauVVS/y43D+JCBkvIf3kqKu8uYRbWACL2jUd8r7JCoAcIPPxe
	D7cEIsVawIFZWu4MRY+6L6qzFc5MPG4qH/FSKu6DvZ+EXHjfkHdzffsrue7Vd170qm6AtcPWzqT
	Koymag8Y/kebjZD+oC7LAc5vNB1HrajmPm+cF61TAFP/qFzTmDzriDqV8zW+9/KkeRGWIPIqRZT
	AvFUvg1KZGKuR2e59bMgYvVs4q/PpcprNQ3t04T7xqNSODyCIZsZYGw+R09ga5C0QnBz4Wp29A5
	afpbjO2g4FvwAqdMIzRcGeR3BTvDD68xHfBOOI2iY2sdCZvTwU8t77EK1VzoC/LiS1jBMJmO/mj
	PCmVIruO6f8i5sExMqH6hvn5jdildDoc9vxbJdq187OzfeyC5EyjIfo/ZAoU90YHGVHN62gVicS
	sqcClmARDZo95JdWPELPlNavnxfPaW8ncMyZi
X-Received: by 2002:a05:7300:dc0d:b0:36c:dd3b:a3e4 with SMTP id 5a478bee46e88-389ccaae631mr330110eec.3.1796840643074;
        Wed, 09 Dec 2026 10:24:03 -0800 (PST)
Received: from localhost.localdomain ([73.162.184.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm13074241eec.29.2026.12.09.10.24.02
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 10:24:02 -0800 (PST)
From: nams1570 <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH 5/5] reachable: die when the refs or reflogs can't be read
Date: Wed,  9 Dec 2026 10:23:41 -0800
Message-Id: <20261209182341.50308-6-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <20261209182341.50308-1-amanganapathy@gmail.com>
References: <20261209182341.50308-1-amanganapathy@gmail.com>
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

From: Aman Ganapathy <amanganapathy@gmail.com>

mark_reachable_objects() decides which objects "git prune" keeps. It
adds every ref and, for prune, every reflog entry as a starting point,
but ignores the result of refs_for_each_ref() and
add_reflogs_to_pending(). When the refs can't be read, for example
because a reftable table is corrupt, nothing is reachable except what
the index points at, and prune deletes the rest. "git prune
--expire=now" in such a repository exits 0 after deleting every commit.

Die in that case, like mark_reachable_objects() already does when it
can't set up the revision walk.

Suggested-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 reachable.c                |  9 +++++----
 t/t0610-reftable-basics.sh | 17 +++++++++++++++++
 2 files changed, 22 insertions(+), 4 deletions(-)

diff --git a/reachable.c b/reachable.c
index 3079d2c5f4..d93830edb9 100644
--- a/reachable.c
+++ b/reachable.c
@@ -317,8 +317,9 @@ void mark_reachable_objects(struct rev_info *revs, int mark_reflog,
 	add_index_objects_to_pending(revs, 0);
 
 	/* Add all external refs */
-	refs_for_each_ref(get_main_ref_store(the_repository), add_one_ref,
-			  revs);
+	if (refs_for_each_ref(get_main_ref_store(the_repository), add_one_ref,
+			      revs) < 0)
+		die(_("could not read references"));
 
 	/* detached HEAD is not included in the list above */
 	refs_head_ref(get_main_ref_store(the_repository), add_one_ref, revs);
@@ -328,8 +329,8 @@ void mark_reachable_objects(struct rev_info *revs, int mark_reflog,
 	add_rebase_files(revs);
 
 	/* Add all reflog info */
-	if (mark_reflog)
-		add_reflogs_to_pending(revs, 0);
+	if (mark_reflog && add_reflogs_to_pending(revs, 0) < 0)
+		die(_("could not read reflogs"));
 
 	cp.progress = progress;
 	cp.count = 0;
diff --git a/t/t0610-reftable-basics.sh b/t/t0610-reftable-basics.sh
index 8081b31282..d01745a392 100755
--- a/t/t0610-reftable-basics.sh
+++ b/t/t0610-reftable-basics.sh
@@ -247,6 +247,23 @@ test_expect_success 'rev-list --reflog: corrupted tables cause failure' '
 	)
 '
 
+test_expect_success 'prune: corrupted tables cause failure' '
+	test_when_finished "rm -rf repo" &&
+	git init repo &&
+	(
+		cd repo &&
+		test_commit file1 &&
+		commit=$(git rev-parse HEAD) &&
+		for f in .git/reftable/*.ref
+		do
+			test-tool truncate "$f" 0 || return 1
+		done &&
+		test_must_fail git prune --expire=now 2>err &&
+		test_grep "could not read references" err &&
+		git cat-file -e $commit
+	)
+'
+
 test_expect_success 'ref transaction: corrupted tables.list cause failure' '
 	test_when_finished "rm -rf repo" &&
 	git init repo &&
-- 
2.39.5 (Apple Git-154)

