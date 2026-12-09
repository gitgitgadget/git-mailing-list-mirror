Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.177
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796840637;
	b=hJrb2chmUhc/4iXIqTwp9zkw4ac5k5koAdjS5AhYdWbNwZ/HteUIXmXLfkM0Ei7ald27
	 QpBQFKX04ym6R1Fl0pa0Jiu9dyKlR4MZCt7lwfNXVJ38IcAEPubK8CKYPFDNVs0rAqLgM
	 kg3J+lJ2d86MWoAO6Kql9YOBgudb5oSu6Qm+SDxYxzygSRa/zi+sD73C8N3sQWPRcuwi2
	 sKAiRoqfKO2X59iRBWTZSbfjcseMlj2r3d81WzTne4oHS30tZGex2OoSK7A+VEJnP6jyc
	 +G23ZR1ynzuFpPtRjqnNwErTKhVUAJTjSz71rclLnq0Jox4zTLLMkLLiZW1Bvp9r03A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796840637;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=R62WWKyMHLgdMqKirxuQl80hlpZlrV8qfHvNuK5v2R0=;
	b=UG5L1wDz3VuS/QR2s8oUyZAgpaNM8kFnCnDV1MNlkd1s3NpCN4xmxSiEyLhlTzkHiv6G
	 ANxPG1Kjo4jEwwWFnj9oLSpRz0ftp3WaivxQ/6Q2OaTxFvfy0FzcSakhjirCaaiMFJxoo
	 UsLhcCC25ON/P/Y9d+lvSm6P16NriebBozqEs5E3wvUeKy6i0GlwX4AJ9n/EYE2q/ckHe
	 pcumlB6BZviixFal+ka+Ht0SezhwZShWqpGvTvBBdUKXaHE3hewZ94+vS/1k0t7G8/Rai
	 w1UhIUXL/Y6akychYQwlN7GYfUu9biQk/xWqpm4dpGKaRwskgiSr6V0vWLzN6hDYZeQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tM6rhN2K;
	arc=none smtp.remote-ip=74.125.82.177
Received: from mail-dy1-f177.google.com (mail-dy1-f177.google.com [74.125.82.177])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B52FC606A323
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 18:23:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B52FC606A323
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=tM6rhN2K
Received: by mail-dy1-f177.google.com with SMTP id 5a478bee46e88-389abda70cbso1648833eec.0
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 10:23:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796840636; x=1797445436; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=R62WWKyMHLgdMqKirxuQl80hlpZlrV8qfHvNuK5v2R0=;
        b=tM6rhN2KHxbHIexpcjynAeP3sEJKLzA9ip3xbBGwwIPm6di82c8omxQErcz4aupcWC
         67TVKoSY7Q6zMdcuZ5wB9mBp75ljtmVtdwUlhz/hxKII5pxSB5Yy3MleOdlDBuyiNU8k
         O0+ZLEgRoJl1wVM8zBwftigKIKN0mWRD3KD+nLQaUCryCh60cz0ep3DCar6a/WD/lXUF
         Ne/7vkngnUEr/sjf1AodQ/z+MK/ekvidYwoM7IYA4yQKinYxQsRr6olM+KH9p6RKweHO
         afyiUo+7KiDeqsWJWKwmlWibHhJlBD73j/6MFEJyIfZHbuHdOj5cT/RfhuPBaKAVoOXl
         vpog==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796840636; x=1797445436;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=R62WWKyMHLgdMqKirxuQl80hlpZlrV8qfHvNuK5v2R0=;
        b=2JcbyCb3Pk7QJtsYx79Mw6LF5E+rwNqDujvDiFA9sLhaIC9y/YFizBdO6/nK1rk3WY
         H8XY9QSQfxz15GX/1SEIhm5BoY43YODPNhgEZO5VHpEu+Qhqmalcf8/KtZh62/iaU45G
         v9qBTjO0P+iu2ahy0oXy37vmRAzWcvvBAfHMElXu9/KYMQesRjnT4idYPshunmDGuVfW
         2y5lPWtYUKr/mH8gyvXqljRpl6CR3Lpm0vMD9BUPyn39EPfOmrpNkh4+h3mNEqPbDVCc
         GNDGAXs9woOQpCezwB8HCwljFpORUSS/CaSi19F1QPjBsclyBPYdAwzV+yEDw1wA/PWu
         +umQ==
X-Gm-Message-State: AB4q+uGqM2vc68L9Bk5ulr0u/6Y6Q5dQCNCDOiojWhbm0QrBtmWaabMq
	Zd+cFU6bbZRE4Mhht3uwGT3P1FzMe66f7AQ0kwuZJ4TT9OQiQMH2JjWWipYiCiZCMHI=
X-Gm-Gg: AZFdTZfUoTxaMwXxDgIS3ofo24ewaI3BuGG5Ko1dougjT/UkFezhQ9uVztO4bFpcz8W
	6eFxGJCOceAgb2CmDlBdxoAfMAMY2K7FsuGzxjH+lNjgXpfQzJC+wByYOgk38GBE+vakY/jsKuT
	IKW74WyBk1vk5ANjSLJJ5euACET2IhXuSQOGFh/xAPqLW7qInH1ic42Bjr1ES/09gkhBybodsWi
	jswnwVh7fr4GCCO6+CY0Nv8Ks0TpPZkRZlS+YaTJ3HVY39jvVdiWk40zZNZeWwvxRuabvdeDaJg
	gzBRqZHuVHbUxYk8zyfrpfw0Pev+hiOBfzWMThncPRonRLxyDGiXPzgtwIjAqfZeJFQnT7U3ccW
	3WwaPIDV+7zxlmiFmQD3yJ9fKZgur7LU5T7ER3XmrY/D1p83tWkbiv/xhgds536bGyMj7cN8hen
	wKvAtyBQzq6JBNV1bsBarZJDmmLCxA6xbWSyicSgyIYhE2l7MN7y8f6recqD96VbRwalEUy29ZG
	/t9tjdnhgurC0uhylQeGeFEdsXGuN70s+EFkWVahqh6HkzQ4H0WVYbahIPEzkooUfWdHLRtkXcK
	ctaPG+UWCes1VoAA519u5ghAWuk84+hPbtp923kys4xxUrz5pcSngEX537Q4kr4Q35Gt+LCU7RS
	LjLtHVYPW+PsBAA==
X-Received: by 2002:a05:7301:2092:b0:386:aaac:7017 with SMTP id 5a478bee46e88-389bc5fd2f5mr3550466eec.26.1796840635842;
        Wed, 09 Dec 2026 10:23:55 -0800 (PST)
Received: from localhost.localdomain ([73.162.184.155])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389befeb416sm13074241eec.29.2026.12.09.10.23.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Wed, 09 Dec 2026 10:23:55 -0800 (PST)
From: nams1570 <amanganapathy@gmail.com>
To: git@vger.kernel.org
Cc: ps@pks.im,
	gitster@pobox.com,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: [PATCH 1/5] revision: stop on errors from handle_revision_pseudo_opt()
Date: Wed,  9 Dec 2026 10:23:37 -0800
Message-Id: <20261209182341.50308-2-amanganapathy@gmail.com>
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

handle_revision_pseudo_opt() returns a negative value when it reports an
error, for example when --exclude-hidden is used together with
--branches. But its two callers only check for a positive return, so
the error is printed and parsing carries on as if the option wasn't
known. rev-list then complains about an unrecognized argument and
prints its usage, and "git log" dies with "unrecognized argument:
--branches", even though the real error was already shown.

Exit when it returns a negative value, the same way setup_revisions()
already handles a failure from handle_revision_opt(). The next commits
rely on this to report errors from reading refs.

Signed-off-by: Aman Ganapathy <amanganapathy@gmail.com>
---
 revision.c                         | 8 +++++++-
 t/t6021-rev-list-exclude-hidden.sh | 4 ++--
 2 files changed, 9 insertions(+), 3 deletions(-)

diff --git a/revision.c b/revision.c
index 7b64197155..4c35a8d4c9 100644
--- a/revision.c
+++ b/revision.c
@@ -3000,14 +3000,18 @@ static void read_revisions_from_stdin(struct rev_info *revs,
 
 		if (!seen_end_of_options && sb.buf[0] == '-') {
 			const char *argv[] = { sb.buf, NULL };
+			int opts;
 
 			if (!strcmp(sb.buf, "--end-of-options")) {
 				seen_end_of_options = 1;
 				continue;
 			}
 
-			if (handle_revision_pseudo_opt(revs, argv, &flags) > 0)
+			opts = handle_revision_pseudo_opt(revs, argv, &flags);
+			if (opts > 0)
 				continue;
+			if (opts < 0)
+				exit(128);
 
 			die(_("invalid option '%s' in --stdin mode"), sb.buf);
 		}
@@ -3087,6 +3091,8 @@ int setup_revisions(int argc, const char **argv, struct rev_info *revs, struct s
 				i += opts - 1;
 				continue;
 			}
+			if (opts < 0)
+				exit(128);
 
 			if (!strcmp(arg, "--stdin")) {
 				if (revs->disable_stdin) {
diff --git a/t/t6021-rev-list-exclude-hidden.sh b/t/t6021-rev-list-exclude-hidden.sh
index 5fe942a293..52c700ec2c 100755
--- a/t/t6021-rev-list-exclude-hidden.sh
+++ b/t/t6021-rev-list-exclude-hidden.sh
@@ -149,12 +149,12 @@ do
 	for pseudoopt in remotes branches tags
 	do
 		test_expect_success "$section: fails with --$pseudoopt" '
-			test_must_fail git rev-list --exclude-hidden=$section --$pseudoopt 2>err &&
+			test_expect_code 128 git rev-list --exclude-hidden=$section --$pseudoopt 2>err &&
 			test_grep "error: options .--exclude-hidden. and .--$pseudoopt. cannot be used together" err
 		'
 
 		test_expect_success "$section: fails with --$pseudoopt=pattern" '
-			test_must_fail git rev-list --exclude-hidden=$section --$pseudoopt=pattern 2>err &&
+			test_expect_code 128 git rev-list --exclude-hidden=$section --$pseudoopt=pattern 2>err &&
 			test_grep "error: options .--exclude-hidden. and .--$pseudoopt. cannot be used together" err
 		'
 	done
-- 
2.39.5 (Apple Git-154)

