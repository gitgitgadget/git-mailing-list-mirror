Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796972636;
	b=yz/A6c3U97reW1jbUs6wked4oH1MWqTq7OANPVg0GUMA/0XZZX+2mkwGynTNp1m5zJqh
	 b6gCALPDRm8uzGuy00phfv/bRxbG6BS18wK/B7g67oFHjXagoD2cozrNtO9WfDdJjHuea
	 ehot3XwF5P68DFpziZ9AY5Hc9f4IpBQDc2dQE2tCDiTw1jkAYrLMVhCWpvvFtfzzJGB6t
	 ZqTXtkD23jFFq++Iu7RqPzzw4Skc9L/OBOYs6qZQq9IfjqITIsIby4vXwGY2353oYkPhO
	 g44uKKk4gHUNqPAS8mlEblhc6IjAMUvMRt5XfN0770HX7DW2fu5JlGSjpsAX+24paGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796972636;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=np+0+fhYxCdjq7YcBgE7jxC0vwUN9Rp1cDnffF2IHuc=;
	b=VfY8OoQMx5LpY7J1h4tnf5di0vr2ccHoZjkx0MQrH0zXMb1bWCEl+IQE7JCn8E49fcYe
	 EDjjpJWlJHYwwkq/qqxgdgHoAiQE38h3A4N41RYDf23ff7QtY3/q+jyBadWRZqeRb1M1L
	 6K/dVv50GbkgOutcTcqKgBx6JAcFFDXCWLQxqL6B61WrZ1yF1J5+IBTT1fsZ5EyrkMWoD
	 5r8fBlC7ll4hI8LPcMHLm1o8FKItUsU3KQedjVnsRDilpnJV9YIeehUAj2FaM6kbWSABN
	 c/Z9Or+73F4phNLSkSuIWJpoi0uINyLK/sZtMubXavN8MIk7CP9KjNrIE9XAQN1SPlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8XYPlZz;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5393F606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 07:03:56 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5393F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=b8XYPlZz
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bc2a925194so2073825e9.3
        for <git@vger.kernel.org>; Thu, 10 Dec 2026 23:03:56 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796972635; x=1797577435; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=np+0+fhYxCdjq7YcBgE7jxC0vwUN9Rp1cDnffF2IHuc=;
        b=b8XYPlZzij8N+Izw0cy/Mn4jeszWWWLynTZCingoAubKhq8IjXGvQJOLR5vEorc7Mh
         bGgpE+a30MNKZ5z0Tme4MP7DoG5TVJmV1Jye3XllUitq6iSqS70gp49ltHuGV3uZurPG
         fc3XUidnUonLVsruS9DJyO0UiNsdbvs97fpxUcCVny98zudYn4o8mK/WitgCuXl3Ts/f
         pemeHfhQtB2xcAocT1y4cMQYltYoFK7+9Msm0kgRj1FKSsdtUhq602FPW8q6S+hKvUL1
         zAokkL5sd1RFD4L7Wg0OIVK8EmYHtGiDwwVXb7nE9y7l1aMi6tpNO+t58pT6wRPgy5jG
         I9QQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796972635; x=1797577435;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=np+0+fhYxCdjq7YcBgE7jxC0vwUN9Rp1cDnffF2IHuc=;
        b=fZIOI62ehN5zJ3LX/171lqFDck9AEXtvnqUOTW6Tc59BKNFArLTkMD3fC4FaXoVrcV
         hw4UFzSZ1y+qOdLr0xw8WWKhS/CEmsjrVMjlp08rIcbVQvqgzgLKpTBfMzfBb14M14+N
         2i+Zv5dy6/PhQkXM6681Ib9d0lQoYzw8W7PtGUrzX6m9f2dvdkTsaH/JA0U9zz3IlMXi
         ZkpqlGj4qR3FJbg/XRuZ1bJqm3uOXrgRK0FxNn/XcheE3yzt+1ogMzfecwEaHz6m4sOs
         45diIWJanqCiVepEAWxl4dtvt92tAoUCrdv5LK3YTxUQlD+mHAIvQGP/L2DXXThl9zBM
         7IxQ==
X-Gm-Message-State: APuU4Z90SbckVv0blxG54d9S/M3iA5QteBtHXk+NI4xFyYlry9QkDNxx
	7e32gS53vhRAeQAvLGVMPDh5oO7UCCICQwAI2xuE2QA1ntnI9tSYsJgEt+ulwA==
X-Gm-Gg: AZFdTZeczcEALdEHurnVI4wEYjvvznzxu5M3Y8kuAmLeCmezIaIJ0m+wZThYOJpsISd
	VZjP39jbKcDxz2kpUKeISX5Ec6FJwXr9F+6qnP5F0rQYgvz+DDH1bS4CTaMSggARMcU+Z0R3V5g
	2gyrDM5lRQSHAHSMzwJZ7kpYflmDrh2+Z9wK49mWoggIyauS46F747lZHdCnSnsOg/OfZTarhp0
	+wwc5+Tq5RhAI59cZyLWpojy/7ADj0acOMrSJqFDm1CrimDfp3moTdt4flua5tt9CTo4gI6ChjA
	kG9SIcLnPgTj/oy4N6YtBxO99jNUEwvoOeNdLFxJ549sr8NwrwzUvH1zGh1INhcn2lB7201ccjj
	ZaOpPZhYszNI7OP7aq0tipy+i1cyn6/O6aSazjS+VScOjlIoNYLSIH57VAzM+kh6V0NIXJfTCBF
	wJQLUG/RI3O0gQIr7KGoQYJy65o/6NdpEIWO38E4rBLtm0FjQjIDHoCkTYzj5Pc7qdixqXJwT14
	Nj1I/DpLH7NF98DCD+77nVevl1Hm7ktCc/9KjBp3M+kYHzyFDr987xxsSDjkgDroD58XXOVM8cf
	NHWmSX5yJKGS1qhwqyF4N5nmX1KUznp9fH3S0V1e+RNtHfA/iQ==
X-Received: by 2002:a05:600c:19cc:b0:4bb:5f43:23bb with SMTP id 5b1f17b1804b1-4bc27a40ea1mr26720985e9.33.1796972634510;
        Thu, 10 Dec 2026 23:03:54 -0800 (PST)
Received: from ubuntu26lts1.example.com ([146.70.182.36])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc2a4d7a70sm22037755e9.14.2026.12.10.23.03.53
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 10 Dec 2026 23:03:53 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org
Cc: Elia Pinto <gitter.spiros@gmail.com>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Antoni Borowski <antekborowski11@gmail.com>,
	=?UTF-8?q?Jean-No=C3=ABl=20Avila?= <jn.avila@free.fr>,
	Eric Sunshine <sunshine@sunshineco.com>,
	Elijah Newren <newren@gmail.com>
Subject: [PATCH v2] describe: document and test the --debug option
Date: Fri, 11 Dec 2026 08:03:49 +0100
Message-ID: <e80a7838ebb2f239114a0b590ae252e13f80be62.1796972048.git.gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <20261209122433.741887-1-gitter.spiros@gmail.com>
References: <20261209122433.741887-1-gitter.spiros@gmail.com>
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

The option dates back to 8713ab3079 (Improve git-describe performance
by reducing revision listing., 2007-01-13), which kept the debugging
output added during that work because it may help users understand
why describe picked one tag over another. It is still the only way to
see the candidates, their distance from the commit and where the
search stopped, including when it gave up early because --candidates
is too low, so it is worth keeping and documenting.

Describe what the trace contains, say that its format is not
guaranteed to be stable, and mention that --debug has no effect with
--contains. Add a test that checks that the description goes to
standard output and the trace to standard error, without leaking into
standard output.

Signed-off-by: Elia Pinto <gitter.spiros@gmail.com>
---
Changes since v1:

 - The commit message no longer claims that --debug shows a
   lightweight tag losing to an annotated one. Without --tags,
   lightweight tags are not candidates at all. An annotated tag on
   the same commit replaces a lightweight one before the search
   starts, and with --tags the nearest tag wins whatever its type.

 - The documentation now says that --debug has no effect with
   --contains. In that mode describe hands the work to name-rev
   without passing --debug on, so nothing is printed.

Junio, about exposing the candidates more explicitly and leaving
--debug to developers, I think that would be a separate piece of
work. This patch only documents what --debug does today, and since
the text says the format is not stable, it does not get in the way
of such a change.

This overlaps with ab/describe-no-i18n-of-debug-messages, which stops
translating these messages and adds a "Debug: " prefix. The test only
looks for substrings like "searching to describe" and "traversed", so
it passes with or without that topic.

 Documentation/git-describe.adoc | 12 +++++++++---
 t/t6120-describe.sh             | 14 ++++++++++++++
 2 files changed, 23 insertions(+), 3 deletions(-)

diff --git a/Documentation/git-describe.adoc b/Documentation/git-describe.adoc
index b2cb1e47e4..b9a2a5d7f4 100644
--- a/Documentation/git-describe.adoc
+++ b/Documentation/git-describe.adoc
@@ -81,9 +81,15 @@ OPTIONS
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
+	This option has no effect when used with `--contains`.
 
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

base-commit: effcdde351a5f37d13f21ce6d2af9c61f156cfe6
-- 
2.53.0

