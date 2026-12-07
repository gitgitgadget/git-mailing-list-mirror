Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.210.178
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796639648;
	b=jq8WQttKDmwGC/lsU+mglxDpqs2ZAWUCRgpcqhm2jhedVbQlf1vGYCnbHBwVh+CyT2Da
	 aouHy6QmUZsDHUVcVh84sLPuZemI5kZ7NRxs3fDDQ0MUhRLUiTcwHV8r0fOq1cEUtSCXb
	 UB8SLvS77se9psPB23Dgy8f9yAdwPALw7dhx9FHHlVO9rEJwyOLoGZ5VdrX+3YDFTcj37
	 u7XmofNkVEJpDR+0OR4d8qZpnoHBV9Sawc+XvWZKjYv5kTH7AkHXEJB0ylSbHDyw5/pES
	 7+mxStxOmCMiEYDpIKBE8pbw0A7L/CJAV8KGa6TrjPIPW8F95R+CwFM+Rq22+9A9f7Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796639648;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=hCI9dGgFWbVULKvF+C4cqkXv+geD5mxpL08feWWWbkA=;
	b=40DlMphVb0/oeZ0oPMUUDUJHlFsSXQOylMvIUSc/3WD9+F0NdjoJy2BCFTxR1nUuLDTZ
	 mFPaJDxilkwE/mbXNOtZWFukUQ45+PghR2q5iTrSSoOrmNypdCGScbb2HBnow4MtTrKCP
	 s0b0jdLaOYR44GHk9mlA8ORcJzwlSAxtpxBrnzbIeoIcKmF9EjZHLfQHbJTp3Mc7aF/8o
	 w7TxNJDU2KlPtOxscQcyDI7u0LRZJavcechBUJ3JwhpxKvIMYbU40QIWsIZJPimpKwBZP
	 2KneiJatPAImP4N5mjHDYp9FT83C5D5REcy3BH7m6Vj7q8USwGJ/+1OQsQR8vpWS/ZQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyunJ1HK;
	arc=none smtp.remote-ip=209.85.210.178
Received: from mail-pf1-f178.google.com (mail-pf1-f178.google.com [209.85.210.178])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 494F5606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 10:34:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 494F5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ZyunJ1HK
Received: by mail-pf1-f178.google.com with SMTP id d2e1a72fcca58-8d9a1df134eso1219768b3a.2
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 02:34:08 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796639648; x=1797244448; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=hCI9dGgFWbVULKvF+C4cqkXv+geD5mxpL08feWWWbkA=;
        b=ZyunJ1HKKfOI3TRQSKyeNJl8MKktsQ1kMsq5lgLOvIelz6GtsTb56Kcsn5Qv1BTCpz
         fyX05Th38eJoF3Weay4tdZIxDJFuZn7UDCLYkj4FbFY6b1v79bmBmS9eabN8QS6z7kc8
         mwC5Xx1H4PXwIwvs7Zp64BWOopoJiYEew6vEeNjpWyLXPTfp/bLQQbsOYVqK5S0IpKx8
         1nPO646TWip/kuYE9Gtd7E//umdk7tYWzncj5Y1ENUPBFdjEd3q7vGXeNU3wOfWKQdkB
         5kUDVwa/OAjgaXrGbl9SJepFN0RZtY64TE3miwcM/EQmwcEZYu8Mr+p8oOPMVjLbg2jI
         HjGw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796639648; x=1797244448;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=hCI9dGgFWbVULKvF+C4cqkXv+geD5mxpL08feWWWbkA=;
        b=rKF+D6jz9wMGXDDSN7ytQaiWNLHwrbRWVOyMlnhrrhhFwbR7PR0SAVLgacJrAh50to
         BvntF3QjOOj0r0gnuTnhZ/PjrtSlRO9SGzA4gkuoXMUyr2kOmbQbSxNy40+Un8yBDBiN
         t5jlmidqmnRsXdW+lBBhpYuUp6Ffao6/m3dCYtjWBereGSYIlqHbzbNCVXd+INyZExc9
         stJ/9/HP+C3TPYfDmqGEsGR6WllfWD0K/VY2QKm9vsb4c21eaZ32xhuEIP37m5vZl+mC
         JPKQBR6Yq1AJHY9swSQt9mW09V+ehJrM6f530+rV1UGy5BQ1Svj8oEej7CQda/u6SoKd
         h54Q==
X-Gm-Message-State: AB4q+uG6wXIheZZPjfHERSRC1RijZlevfmPVe//WichQdfPnBm2uRCbr
	yJuF7QnkmQvrZDP98fnzdI5p3Dk1sndJvJC3l5jSuS4AoH6I3JoJYHNIvVqK0A==
X-Gm-Gg: AZFdTZc+LVwcFKiH8cyeFoSRo8ZayslA+bMzgymiPBuLUvzpg3nS2etlbV3lYFlIR5A
	ymrm8VKgfHPGTWksWFuHqCtp3bvT9C1kuC3TUwurkTj69oMg8bkSXBhqPXTs+wN5tKr3cGv7bNz
	t6M+DDw6YuMIamwDNqPO5WqqHJUhcTBDz3hrv5FqWaMboEWJ0rmpyHajQBmc+FCs37PxlPdra7D
	E3UorIcR9MzclGyOUkg3i5JvZQi/wmJWAPqVlnqfe/aJe7HckIzgVbUwj959icdRQbrvp/V4u8K
	ZTcOOnZk1U5UF13F1lEUlol5xF5kmJGjrUBkKKIyUTSBsMaoCGhyOLHc4RByzBaDs4knL9lcqXO
	6IhPlSKcIGjAN2ppZ5g4N+7YBYBTvcBc0zr408/EVl+h4w0o8/ZBGVaRWvF0oo3yIBIcF8hWc45
	83eeDbpb/WW3+F2ONFSNGG1oGn5LNNl7vZf8BT1VBRMj9aKZ3uADIatH/2L2BL0WzIf4lLucWG/
	YP+uUrF67SELipxnPVfYSm7JKeEeAe3WlyC8ipmNJEMaDdYjgksy/ZLcJtmXYCas4om/JUKx21/
	6RP863TDcSJjWJ0OmtsQ2DRBEYLRS3Li
X-Received: by 2002:a17:90b:4987:b0:3b5:cf2c:be2 with SMTP id 98e67ed59e1d1-3b5e0622dc2mr8386043a91.28.1796639647461;
        Mon, 07 Dec 2026 02:34:07 -0800 (PST)
Received: from [127.0.0.1] ([20.115.213.86])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b5c7d32fe5sm22708403a91.7.2026.12.07.02.34.06
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 07 Dec 2026 02:34:06 -0800 (PST)
Message-Id: <pull.2332.v2.git.1796639646249.gitgitgadget@gmail.com>
In-Reply-To: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
From: "Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 10:34:06 +0000
Subject: [PATCH v2] refs/debug: free the wrapped ref iterator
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
Cc: Patrick Steinhardt <ps@pks.im>,
    Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>,
    =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

From: =?UTF-8?q?Onur=20G=C3=BCnd=C3=BCz?= <ogunduz@gmail.com>

Commit cec2b6f55a (refs/iterator: separate lifecycle from iteration,
2025-03-12) moved deallocation of ref iterators from the backend
callbacks to ref_iterator_free(). However, the debug iterator still
calls the wrapped iterator's release callback directly. This frees
its backend-specific resources but leaks the iterator itself.

Call ref_iterator_free() instead so that both the resources and the
wrapped iterator are freed. Clear the pointer afterwards to avoid
leaving a dangling reference.

Add a test that compares reference iteration with tracing enabled
and disabled, and checks that tracing emits iterator_advance messages.
Without the fix, the traced invocation leaks under LeakSanitizer with
both the files and reftable backends.

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
---
    refs/debug: free the wrapped ref iterator

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2332%2Ftetsuo%2Fsubmit%2Frefs-debug-iterator-v2
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2332/tetsuo/submit/refs-debug-iterator-v2
Pull-Request: https://github.com/gitgitgadget/git/pull/2332

Range-diff vs v1:

 1:  83f2837006 ! 1:  7741eee32d refs/debug: free the wrapped ref iterator
     @@ Commit message
          its backend-specific resources but leaks the iterator itself.
      
          Call ref_iterator_free() instead so that both the resources and the
     -    wrapped iterator are freed.
     +    wrapped iterator are freed. Clear the pointer afterwards to avoid
     +    leaving a dangling reference.
      
          Add a test that compares reference iteration with tracing enabled
     -    and disabled. Without the fix, the traced invocation leaks under
     -    LeakSanitizer with both the files and reftable backends.
     +    and disabled, and checks that tracing emits iterator_advance messages.
     +    Without the fix, the traced invocation leaks under LeakSanitizer with
     +    both the files and reftable backends.
      
     +    Helped-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
      
       ## refs/debug.c ##
     @@ refs/debug.c: static void debug_ref_iterator_release(struct ref_iterator *ref_it
       		(struct debug_ref_iterator *)ref_iterator;
      -	diter->iter->vtable->release(diter->iter);
      +	ref_iterator_free(diter->iter);
     ++	diter->iter = NULL;
       	trace_printf_key(&trace_refs, "iterator_abort\n");
       }
       
     @@ t/t1405-main-ref-store.sh: test_expect_success 'for_each_ref() is sorted' '
       
      +test_expect_success 'for_each_ref() with tracing' '
      +	$RUN for-each-ref refs/heads/ >expected &&
     -+	GIT_TRACE_REFS=1 $RUN for-each-ref refs/heads/ >actual &&
     -+	test_cmp expected actual
     ++	GIT_TRACE_REFS=1 $RUN for-each-ref refs/heads/ >actual 2>trace &&
     ++	test_cmp expected actual &&
     ++	test_grep iterator_advance trace
      +'
      +
       test_expect_success 'resolve_ref(new-main)' '


 refs/debug.c              | 3 ++-
 t/t1405-main-ref-store.sh | 7 +++++++
 2 files changed, 9 insertions(+), 1 deletion(-)

diff --git a/refs/debug.c b/refs/debug.c
index 639db0f26e..c43d94b2bf 100644
--- a/refs/debug.c
+++ b/refs/debug.c
@@ -200,7 +200,8 @@ static void debug_ref_iterator_release(struct ref_iterator *ref_iterator)
 {
 	struct debug_ref_iterator *diter =
 		(struct debug_ref_iterator *)ref_iterator;
-	diter->iter->vtable->release(diter->iter);
+	ref_iterator_free(diter->iter);
+	diter->iter = NULL;
 	trace_printf_key(&trace_refs, "iterator_abort\n");
 }
 
diff --git a/t/t1405-main-ref-store.sh b/t/t1405-main-ref-store.sh
index 6d8f401a2a..787f91c061 100755
--- a/t/t1405-main-ref-store.sh
+++ b/t/t1405-main-ref-store.sh
@@ -55,6 +55,13 @@ test_expect_success 'for_each_ref() is sorted' '
 	test_cmp expected actual
 '
 
+test_expect_success 'for_each_ref() with tracing' '
+	$RUN for-each-ref refs/heads/ >expected &&
+	GIT_TRACE_REFS=1 $RUN for-each-ref refs/heads/ >actual 2>trace &&
+	test_cmp expected actual &&
+	test_grep iterator_advance trace
+'
+
 test_expect_success 'resolve_ref(new-main)' '
 	SHA1=`git rev-parse new-main` &&
 	echo "$SHA1 refs/heads/new-main 0x0" >expected &&

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
gitgitgadget
