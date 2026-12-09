Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.42
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796819077;
	b=bmgfThnZk+ze8zP7Ul9hxC/38amoXhGfbESuWrtQswSKk3o2vtC4AR96RDSvJGUIedoF
	 edi1EZz7KuIKjAo91lAcK9apBppas//I8g3HHAnrNAokv34rtjaNXdTxA06JVOrpRjMIT
	 mXjxcNJtZ8OXlELoVSx5eQvhM4Yxq14kn2pfd29NS8GuYMCEjqYaxaV8SYlGuFggCgGJW
	 26EOEqgJemdAYp0Y7QVTXdBVr0jJUVhL4AwkzHRo6yI4lqYw7FA/IoDv7dxQXp2I4dUuj
	 PgwnRW2UfbwHhcvYXFn5vkM6dUZjtEo+rPS1ZRggZsowvLKgZodaNCMksjRdW52eKwA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796819077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=ZvFFjtPo8GfmjDRPbTCjdIr+1mgn/d3JUMosByJQLNQ=;
	b=IfirjfwK543+sXgGbFNWQtwGW6TPowJ0Z7wVjmN3ZEI6dOJrj43yVUt6tVAI75sVsqem
	 9zpyWzX9QW/tMM+6kTZN7F8Yckfj/q0WzM5GCSAtytjOJ0yKLZ7TRiN6VUok0u4j1X2BS
	 tFDdN9C048+xqb8hYLVNwv4vuSqSvQaFJFd1oT3ONwCsyRHk6IIOsnowxTAmZmGEe9qGI
	 ApsJwBi/DLjhwThbjzPRBjiMiUPnLe74c1CFxtTWbsjFrBGlP/wg7b4T9uOpV8ennVvd5
	 dHkGWDva8t0v4RZVtGm0/MofgYTYDZJt3tzNvK3k9vLJVLft/VTCl+T8DfqcQUrgrrQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WB6+YmMT;
	arc=none smtp.remote-ip=209.85.128.42
Received: from mail-wm1-f42.google.com (mail-wm1-f42.google.com [209.85.128.42])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1C693606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:24:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1C693606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WB6+YmMT
Received: by mail-wm1-f42.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so4688745e9.3
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 04:24:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796819075; x=1797423875; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=ZvFFjtPo8GfmjDRPbTCjdIr+1mgn/d3JUMosByJQLNQ=;
        b=WB6+YmMTLY/+izB6iFlOSXM5gNwdtgMBtpxUSlXceedQ1Syu/7XtuyXj5fpl5477s8
         DnahdU1QVTA7rMm7veAq2b4kLoGXgPD7fsO60HyAs8uVQHrT9mDWRlNhH6oeOMgUg0mD
         j+eJCyGk7SqkNKz91G6T5KmeeH1U3qqwWyIVRyh2JMqXaErfS0gdWK1a2cYI0yb/meLK
         Sh+WbeztxMcdUU0XZ5tvHtUw9npc7lM2s0ecl+SntWiCSZ7LWM5XUCnjaU/Ima5b98Jr
         39ka6XXBi0bDUlxDZrSwMbdHJ2Slqp7ui0L7YAaGyic/1yQlHCNUBj1Bqt3kTTO9ita6
         Vyww==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796819075; x=1797423875;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=ZvFFjtPo8GfmjDRPbTCjdIr+1mgn/d3JUMosByJQLNQ=;
        b=pQTGRpLpS2hQ/TsFcho7471v0KRsx0mECViUcAkthccRiheywLnR7XuLRjJoAw00Vi
         PDjc/xY+eQoySOIKGqHqFyXaxMx/+eiR6KghPKPMlOXqTH2hIiX3wIKq/QZ1z29DRNUl
         bLUgnTabr8keNn4eCBc4ciZiN4h3a9f2zjmY/2UA3gseeAo/PEhTYN1nqWC8K9EifkVi
         y0nvEWt7AEeoqT2lVvqBFqIzFlJ+xTp5XZRIN1DIvjjILIVX6lAJf2igaxSe2kTK1tb4
         C+ylJGS+/Pc4/3iJTuTCU20ClJ08762hOCnJ07tcv2pdW7pnrr9EoBazPrskq0HWs0o0
         vVoQ==
X-Gm-Message-State: APuU4Z+eV+Vurw7q5TMn1F4V2yWp+imu+L2xHKln3yXVzQuOLrLeIo+i
	lV5B3vDLfjOkcpDsaZ4ME3NjkxRlGzG/C8PyxCve8C3tTivk+UZOYhc6ellZRQ==
X-Gm-Gg: AZFdTZcfcfZKWDfmzHcPw+3A4MW7g2xYghDa8qgNLG+CWigSADJ0w4QQJ1phtauqdfW
	gQjbqlnwlz/LCJWCEy06FcPDA8RNz+pK/mwf268VFVkfUi+VTm4ECDTtC0h9dS2yiVbSiGT/gaa
	6YoSkO9BMMBMOhFgZqgqJ6NCJswRxIJ+ulAMF66afe/SuC4E7FLj4JmdWhTQQg1O41RVCAGhkzg
	hxxX8uDqcAdgco0T5XTLV+5Q7+Vh0CX2+rzKC4yp/JUt8s/a+oRnKdBB1kIFkKZw/Oo5Dosjoxj
	u5Zz9VquhocsV3cOVPxHbCwV6i0TAXYBIdx6nq00uTFvZXCqt5EZu0AnSM8DwOmYlSE6G+Lr5ol
	wCYYtAwyx5zCvPiGhZyLAef1a4ID0lSuQPzXHWSAwgaJ2xGmcCS93RMgC1Po467PbHb2u36Lqp7
	hfE+AxpG2WNpGH0bDa2ojdAmOEkCg/UKf3dRB9a+Jw55MaaIFrNdyGBsAHFQM6yOo9/KnPM5rq7
	1W4VjWwGvR4RblhfGIZlcKI3qs+9SqsaesRNVF2CaDmVy+KWeurw9xbxEK01/i8NJXmXpvjQePC
	8eEDfLP1NVqV3lbZKyRAgDPzCK8N8Xt/He/KdaXPlu+EcFimpg==
X-Received: by 2002:a05:600c:4e14:b0:4bc:5e8:80ed with SMTP id 5b1f17b1804b1-4bc0ed341b4mr48214215e9.25.1796819075221;
        Wed, 09 Dec 2026 04:24:35 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.14])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc11cda245sm45633205e9.4.2026.12.09.04.24.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 04:24:34 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Antoni Borowski <antekborowski11@gmail.com>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>
Subject: [PATCH] describe: document and test the --debug option
Date: Wed,  9 Dec 2026 13:24:29 +0100
Message-ID: <20261209122433.741887-1-gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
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

The documentation of "git describe --debug" only says that it shows
information about the search strategy on standard error. It does not
say what that information is. No test in t6120 uses the option either,
so nothing checks that the trace goes to standard error and the
description to standard output.

The option dates back to 8713ab3079 (Improve git-describe performance by
reducing revision listing., 2007-01-13), which kept the debugging output
added during that work because it may help users understand why describe
picked one tag over another. It is still the only way to see the
candidates, their distance from the commit and where the search stopped,
e.g. when a lightweight tag loses to an annotated one, or when
--candidates is too low, so it is worth keeping and documenting.

Describe what the trace contains, and say that its format is not
guaranteed to be stable. Add a test that checks that the description
goes to standard output and the trace to standard error, without
leaking into standard output.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
This overlaps with ab/describe-no-i18n-of-debug-messages, which stops
translating these messages and adds a "Debug: " prefix. The test only
looks for substrings like "searching to describe" and "traversed", so
it passes with or without that topic.

 Documentation/git-describe.adoc | 11 ++++++++---
 t/t6120-describe.sh             | 14 ++++++++++++++
 2 files changed, 22 insertions(+), 3 deletions(-)

diff --git a/Documentation/git-describe.adoc b/Documentation/git-describe.adoc
index b2cb1e47e4..9b6784f5d8 100644
--- a/Documentation/git-describe.adoc
+++ b/Documentation/git-describe.adoc
@@ -81,9 +81,14 @@ OPTIONS
 	supplied commit).  This is a synonym for `--candidates=0`.
 
 `--debug`::
-	Verbosely display information about the searching strategy
-	being employed to standard error.  The tag name will still
-	be printed to standard out.
+	Show on standard error how the candidate tags were searched
+	for. This includes each argument being described, each
+	candidate tag with its type (head, lightweight or annotated)
+	and its distance from the commit being described, the number
+	of commits traversed, and where the search stopped. This helps
+	to understand why a particular tag was chosen. The exact
+	format of this output is not guaranteed to be stable. The
+	description itself is still printed to standard output.
 
 `--long`::
 	Always output the long format (the tag, the number of commits
diff --git a/t/t6120-describe.sh b/t/t6120-describe.sh
index 7a7c46658a..2cd3d086f3 100755
--- a/t/t6120-describe.sh
+++ b/t/t6120-describe.sh
@@ -77,6 +77,20 @@ test_expect_success setup '
 '
 
 check_describe A-8-gHASH HEAD
+
+test_expect_success '--debug describes to stdout and traces to stderr' '
+	git describe --debug HEAD >out 2>err &&
+	# the description itself still goes to standard output
+	test_grep "^A-8-g" out &&
+	# ... and the debug trace does not leak into it
+	test_grep ! traversed out &&
+	# the search progress goes to standard error
+	test_grep "describe HEAD" err &&
+	test_grep "searching to describe" err &&
+	test_grep "annotated" err &&
+	test_grep "traversed" err
+'
+
 check_describe A-7-gHASH HEAD^
 check_describe R-2-gHASH HEAD^^
 check_describe A-3-gHASH HEAD^^2

base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
-- 
2.53.0

