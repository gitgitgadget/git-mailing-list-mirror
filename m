Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.222.182
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796738820;
	b=d4NWxb305bp1jnXPnn4lLe3qqscTrfg9McFUy1Pn7h73EVNciF4Dw7PUW7lhsnpugczS
	 CH678Siw+36K6pJ1QmxCEP9BTpGwnVbodqww+yD5FsUymJEQ4s2mvHnDR601zI7B5uP7d
	 mjNmhKbghNy+A0n4ww0EcwKw+rPIBEEVSi4UZnfOummSlHcJXAvmbWb0oUkksNU/jTihF
	 OxEVH4c+Xah7kE3lMzL7lWGkHuIdFKmcEkMLMJDLjZuJB202J+Gc9QGfC9xlx0iiJnHRC
	 jCxGA2PH7lyCT50kepbPck1eDGKGGGneacsKrHoaRdvAhh19f76aUx9sq6CsmhojtCA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796738820;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Fcc:To:Cc;
	bh=Yb52KfDLpi2z9NcNKGnEXRJksToIh5oIt8V4oV66xRY=;
	b=d2+N0MYodxN5ReNtK9GWS6LqCVSphWnHwlZdBBm28Ocs45f0XwdrvWjqZWm5hfTdoayx
	 fjT1AkaaAprowC6K/vdNbCyjHWgfMVOn6MIzs6IBQGJI/jYYzLB9xZjXDO5ZldMhScUWB
	 17O9xhvknrgN0CjoZNnaLcwNxPkw3fNWtLFf3gHGzuWtl82MeBXBI5EIaprhzJ3+/NGvP
	 W72ZshN3TDT7OeQc3fy5idpdlWcN4KVvBTLpB2B0rkPvmQ6/6UOhdtb4GErqjNcz3Jfrz
	 LHRSSPQkAD8bZuisTnpmIIdQniZubsbxE9CdonKTeoiB8sevAFHNS4ANvzxoHr/pfHA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nezNOGa5;
	arc=none smtp.remote-ip=209.85.222.182
Received: from mail-qk1-f182.google.com (mail-qk1-f182.google.com [209.85.222.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C50D5606A688
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 14:06:42 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C50D5606A688
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nezNOGa5
Received: by mail-qk1-f182.google.com with SMTP id af79cd13be357-94962d80d34so287081385a.2
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 06:06:42 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796738802; x=1797343602; darn=vger.kernel.org;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=Yb52KfDLpi2z9NcNKGnEXRJksToIh5oIt8V4oV66xRY=;
        b=nezNOGa5qVtAJCiNhGdkL0evTTFysE4m/aa/EYPbPMT4NYKXkIWS80DDug1o1cwbH5
         CKXzOye9mrKOUSB1I/xgKwBw3ZK2plFccn/Z/U3sLE/DMEfPR7oKEnnIhV3BSSJykqsQ
         4UtIy7RbNLrzZwkInGy77ldjhJytgbCM39NQ792YrBD7UgfT5wOZDFdywEo4JDebuSJ3
         QKnPFIUYNXvoYHBQaYWVbrxpiN8mA94unN1XiqsORl27Bvmyum2GdPsgf8ZMwy42TLr9
         tfeofrYLgezLo8gYMaTS03fhMrj/APlebBhdbnTZa9G2ehO3OTKxsn/FUZDRhUyPx0pF
         Urqw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796738802; x=1797343602;
        h=cc:to:fcc:content-transfer-encoding:content-type:mime-version
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Yb52KfDLpi2z9NcNKGnEXRJksToIh5oIt8V4oV66xRY=;
        b=wJ9gkpHtKXb0frVgusvjUMAmkB8nSJA9E53TQDvi68YgvIqjMDmfa950Jkn2WaywYb
         9a9aSAtbVjRi/YAJol5BjdpMuA5ar3hZTNrFUI2Vg80U72OFoSZc6nOHcL/43eQKOjGL
         8i4ootf/9EgIoeoYjfxvmK8ZxTxGxd8ExrCPFgPqa2x98N1GkRykqkk2QZxhuWIwAdUV
         qMgpGfEqr1o8vmqvvDzmlHxkN99rGMzaXdLjidQNljAP3hhudOqpBXiAqosagyw/GSD4
         2P3i4TqXQXMIln0cpRhEdlcZeZZ0Hdnzmx3wAGxjA5cgayK6vJNm9RzKAVKLStHUWu+f
         Palg==
X-Gm-Message-State: APuU4Z+fWRuGTYuYttYX9vHlIaL+6mmMEdhZzHngM0N/Xg+zjm1yp96C
	R6r8Wso/2EQr4XCUrZDHOidcWxILpiB28mPbLUiq4X1xHumOgngqKK6lBQodaw==
X-Gm-Gg: AZFdTZfomoM+dDg+gjwBOCudp4rYNVELz2r0QMdFxqJ6/s/74awSFBqrAWf0O+B1YRN
	YluzHqAfwo39b/0swD1hNJfLJQuHcygOOOXadSENoyzaSXH5VDrpEvGyk3TI9A7my7y2qV0XBco
	mTekpbQLlvWvbb2GP4J0P3+7xaKHi825xiAYbX/wDW+WVIBW8Rralz+DhABStXxDpE56/GmOeGT
	OD/HlyYrsghrWIgb8u94c67H8Vit3hlkEp3+afxlmNkMnvnAerfRT4seofqxGB7t9W96OEaUhNU
	H9DojVhcsR6Gw5xLaxB76ipflL7ecjvVYPm5VQsUPV5HAoLq16pkH/ej9+DSp51X1JZGUBJ/Kxo
	WVou7pLjTalQhySrDqTO76dPUS8K7+70BAVgxiqw2HuZVC4VQjBDnB/SFvB2kb4lSBbAfRGNl9q
	vbMTcNGOEL/2LG3l7TP0iIS/fc3G+Ht/8elakLb8MiE2kEjov20xcj/2Z9bDyeMSsskvChWTKSB
	GoiQX3A2JcSX0yeLlcZ3l6DUcGTaY0g2qu2hhVCObXgwaDPpRdcxSwPAlBkF8RE8Q7fomLwvTCr
	1J6rbfamadCwH2KxlOXgo64boK+9/GgG2rTdOs9L4pSL1XauU6mbbb3sBx5FsLdoL1qBB/WlLxL
	oR9Ua1hWF03k8LcrxfaJN
X-Received: by 2002:a05:620a:6313:10b0:94a:8337:5cb6 with SMTP id af79cd13be357-94a83375f31mr1449790385a.45.1796738801321;
        Tue, 08 Dec 2026 06:06:41 -0800 (PST)
Received: from [127.0.0.1] (ec2-3-41-210-136.compute-1.amazonaws.com. [3.41.210.136])
        by smtp.gmail.com with ESMTPSA id af79cd13be357-94a7f49f3adsm1201995285a.18.2026.12.08.06.06.40
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 06:06:40 -0800 (PST)
Message-Id: <pull.2332.v3.git.1796738800205.gitgitgadget@gmail.com>
In-Reply-To: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
References: <pull.2332.git.1795664263318.gitgitgadget@gmail.com>
From: "Onur =?UTF-8?Q?G=C3=BCnd=C3=BCz?= via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 14:06:40 +0000
Subject: [PATCH v3] refs/debug: free the wrapped ref iterator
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
wrapped iterator are freed.

Helped-by: Patrick Steinhardt <ps@pks.im>
Signed-off-by: Onur Gündüz <ogunduz@gmail.com>
---
    refs/debug: free the wrapped ref iterator

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2332%2Ftetsuo%2Fsubmit%2Frefs-debug-iterator-v3
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2332/tetsuo/submit/refs-debug-iterator-v3
Pull-Request: https://github.com/gitgitgadget/git/pull/2332

Range-diff vs v2:

 1:  7741eee32d ! 1:  ec7fee2ed5 refs/debug: free the wrapped ref iterator
     @@ Commit message
          its backend-specific resources but leaks the iterator itself.
      
          Call ref_iterator_free() instead so that both the resources and the
     -    wrapped iterator are freed. Clear the pointer afterwards to avoid
     -    leaving a dangling reference.
     -
     -    Add a test that compares reference iteration with tracing enabled
     -    and disabled, and checks that tracing emits iterator_advance messages.
     -    Without the fix, the traced invocation leaks under LeakSanitizer with
     -    both the files and reftable backends.
     +    wrapped iterator are freed.
      
          Helped-by: Patrick Steinhardt <ps@pks.im>
          Signed-off-by: Onur Gündüz <ogunduz@gmail.com>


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
