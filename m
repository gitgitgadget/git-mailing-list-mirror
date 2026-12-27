Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798415889;
	b=O+uWaALJVTsl6xCzlJF2YLjgTjKzoGo8HWa2u5yRGMLsUxBPl/KYSLZhisDnDhREejmN
	 on6wZ/T/JGNayCFcP54gvEjEfkrgqgZZRMoux+1zwtpBiTdZpRCKXfT9tVtXKMsLb9wF8
	 pRG5yls2ueABgY4kZ/2XKgkLboGJZOyBO9iG8sr0jMIauBjMfrgG7Wq3Y/baMMB/9mOU+
	 Zq8Mels3611vp/p5Ae/XUWZ0ejGq4H+yd7RB3cHJPMy61ETSqBl7gF8B4V5vyplZtYLpw
	 nsKO3zwsbALyD5hYgTcEw3ChTWS/KK8A347NStdD7C4uqBUYLa3HMqsFtDrGrMeVv9g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798415889;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=fkRe/Z9fLdqH+fbFHtsEaiE9cjU1blJyWDzAAVdn2Nw=;
	b=qdtXX452wJtKy1l5kHjE6gACO9eg52asGo0mp4huhe6Y7FZhygeHJ21v3LZGL2QFsfZx
	 FqyER7Ohiw6YGe1WDUdsCdOTl/+OD+T18nOZw+QfQ3wHjON4y+PJLPipJMxdUMAva81+m
	 kD7QoEJSHr7Z4Cy2G1h9sZ0cwoBvryY3Uaj33SUP6LkP080+sOYMG1/P9D8sAZMAlTavZ
	 GbkcKFYeUcK9JuErFbQw2B1NElvNVoSpGxtC19qIuySMpDExOIBfUezRWayhWMYtyxFv4
	 NgYs7GgLD4TVZVtE/IhxT/Q7sOGghfywB8320wj6AWw3L2hdoWm6kDqAUXsgri2MkyQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzvyenvW;
	arc=none smtp.remote-ip=209.85.221.41
Received: from mail-wr1-f41.google.com (mail-wr1-f41.google.com [209.85.221.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 745C4606A31F
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 23:58:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 745C4606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=FzvyenvW
Received: by mail-wr1-f41.google.com with SMTP id ffacd0b85a97d-4f16b711e33so200491f8f.2
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 15:58:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798415888; x=1799020688; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=fkRe/Z9fLdqH+fbFHtsEaiE9cjU1blJyWDzAAVdn2Nw=;
        b=FzvyenvWq81IX7CmNayLRQhLI4ImMqU+HXoH6QzwIP2xisLsFuMHBbrSzq/5dGRPHK
         nRG/raYhJuN7F4Rijc7GJKyY5M1a+va8pt59ukh6mnhtdE60y6HmaPq+1DDraQ/WIEP6
         20fifTXLywQC3BpgTAl6TMqtcbucX1nTrOy7jFecrHRKylV3vCJ156Ho8fSaPoAn9804
         1vCX6O/AJJOtxbQ+kyv+ZBoIwR91we0XuwsDDRddInjHwx5OcgxsvJD0tyVDAfKGaK4Y
         myJlKLYox3/5/fNMXRxdS1dgQ0gUC9uL0snjj/I3l3lRYbnoSdmZef9krH3rwiSkflsI
         ralw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798415888; x=1799020688;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=fkRe/Z9fLdqH+fbFHtsEaiE9cjU1blJyWDzAAVdn2Nw=;
        b=QcQAXNvqiv8AVh1An0BYIyOZwZbpA9ucfN9SKQviPvuK1MIj+a+oqtK6y+utHE0J7Q
         8MLoRjIAK2ti+zCIwRReSezsU0aKm4ORq+oJWQ0IKJcFrw+ySCzjaoRYos0nIhTVQ/1L
         dZJi2Hsd3bJh5CHvt9XIdpiuVXf9tLwIhdjgp54VbYHgJXAVloMUbcf8EKkEv1ac/G5R
         xU8QCalSF1Xx0XUNerCo7SpR91SaAEyeo+pz8F67xwrriPpx2pWUxw6NcS5MxYLBzjDo
         W0DYO6xd0/V3QuZCwPzJFOfiYaTVmgAg7NK01yPGbsBnCVb5D0UB4LEC6xlnP2OdkA1v
         IzTg==
X-Forwarded-Encrypted: i=1; AL+hErFVna61ailQefRA+Ul6aDFi8ExzyukM0wCFmaDJ7/00DGmw0fwmQy357Q58eWSYwWCZdcQ=@vger.kernel.org
X-Gm-Message-State: AB4q+uGWyhxho3KQZp0K1CawovlGCvMf5g1N8RyV6BI7E/JDgd5zlKFj
	mPh4Y3xl4gIvLzE2Dg6UfK62SD75wiUd4Nb4v9u7ZbDKkA5WuCSnOKWm
X-Gm-Gg: AZFdTZf3pRSOwX/9h4hANYgloeprAxecH57CsSXbXK/mXeixSY6ZesNLmCOmp60b0Sd
	aE6gA6rgYn67pHFBNvYr8DWjp2929gCkbWdcXXSlCJzmK+TwLhwyAMnPjdwqZdP6mYkEVXfkUEl
	Z20PunGqjpaDLihgN1mIh8JwRQrmleWdvcc4Mj0bI6VR2dnJkm+zNfdIIhWTGuBtgUlGKXOsci5
	etkiTvSGykXh6XWyeiSVhSLwe9vx+yMJBpv3Xiebrsn59f6FADFP6MsETHU9coTmSpK3fs6gKdS
	f24zMvhJwtRQvMTVRXJVD+R6OGEIFso7+sxN8AmqgQZ77EmOf+qlNvyyDPH6L/VlnD54X3/E/xD
	3+4Qadh5vd26t2KZ01vE7u2Wy0KiJADsUltxOG32QR9draDYyEOpCFHi6sAzAwOBtBZjoR1lD3c
	8lG4kEBiZhCCNpfONzLi3tx9nNq4LHTSlX3HkjrsmeyRdiwqQ/Yu14CONLP9wakNtpuIW520/Xr
	BdhZcCkmWZUjL03Eahj/87FAkB+w1/bFqTBYxcWI7hZF/d9CV7VKjhAWFnyGx/ttYZw8ajArM1i
	rB47iBD5jfWw0nfHTNGIQivJVyarqwOiZjdJKTub+RSxsFXOz2vY0y1HhfK7/eUQCmmeCmja
X-Received: by 2002:a05:6000:2c06:b0:4f1:4c5a:43f5 with SMTP id ffacd0b85a97d-4f14c5a4474mr19683471f8f.49.1798415887451;
        Sun, 27 Dec 2026 15:58:07 -0800 (PST)
Received: from GODS-GIFT.localdomain ([197.211.57.72])
        by smtp.gmail.com with ESMTPSA id ffacd0b85a97d-4ef9d2c7288sm54475394f8f.58.2026.12.27.15.58.05
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Sun, 27 Dec 2026 15:58:07 -0800 (PST)
From: Cynthia Uche <herroyalpriestess@gmail.com>
To: herroyalpriestess@gmail.com
Cc: christian.couder@gmail.com,
	git@vger.kernel.org,
	kaartic.sivaraam@gmail.com,
	siddharthasthana31@gmail.com
Subject: [Outreachy PATCH v2] doc: update stale cmd_*() signature examples
Date: Mon, 28 Dec 2026 00:56:35 +0100
Message-ID: <20261227235635.3310-1-herroyalpriestess@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <20261222101909.696-1-herroyalpriestess@gmail.com>
References: <20261222101909.696-1-herroyalpriestess@gmail.com>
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

2ac93bfcbc (builtin.h: update documentation, 2026-01-09) added the
`struct repository *repo` parameter to the cmd_*() prototype in
builtin.h, but several places still show the old signature:
api-parse-options.adoc, MyFirstObjectWalk.adoc, api-trace2.adoc and
a paragraph in builtin.h itself.

Update them to match. In api-trace2.adoc, the example is
hypothetical and keeps using the_repository, so only the signature
changes.

Also describe the `repo` parameter in builtin.h: when it is NULL,
and that a `RUN_SETUP` command invoked with only `-h` or `--help-all`
outside a repository gets a NULL `repo` instead of dying, so it
must not dereference `repo` before handling those options.

Helped-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Mentored-by: Christian Couder <christian.couder@gmail.com>
Mentored-by: Siddharth Asthana <siddharthasthana31@gmail.com>
Signed-off-by: Cynthia Uche <herroyalpriestess@gmail.com>
---
Changes since v1:

* Also fix the cmd_checkout() example in api-trace2.adoc, as
  Kaartic suggested. The example is hypothetical and keeps using
  the_repository, so only the signature changes.
* Reword the paragraph about `repo` in builtin.h, to cover the case
  where RUN_SETUP is demoted to RUN_SETUP_GENTLY for -h and
  --help-all.

v1: https://lore.kernel.org/git/20261222101909.696-1-herroyalpriestess%40gmail.com/

 Documentation/MyFirstObjectWalk.adoc           |  2 +-
 Documentation/technical/api-parse-options.adoc |  2 +-
 Documentation/technical/api-trace2.adoc        |  2 +-
 builtin.h                                      | 12 ++++++++++--
 4 files changed, 13 insertions(+), 5 deletions(-)

diff --git a/Documentation/MyFirstObjectWalk.adoc b/Documentation/MyFirstObjectWalk.adoc
index 76e635b93a..78198837ea 100644
--- a/Documentation/MyFirstObjectWalk.adoc
+++ b/Documentation/MyFirstObjectWalk.adoc
@@ -67,7 +67,7 @@ We'll need to include the `parse-options.h` header.
 
 ...
 
-int cmd_walken(int argc, const char **argv, const char *prefix)
+int cmd_walken(int argc, const char **argv, const char *prefix, struct repository *repo)
 {
 	const char * const walken_usage[] = {
 		N_("git walken"),
diff --git a/Documentation/technical/api-parse-options.adoc b/Documentation/technical/api-parse-options.adoc
index c0ebe50e1b..8e26707334 100644
--- a/Documentation/technical/api-parse-options.adoc
+++ b/Documentation/technical/api-parse-options.adoc
@@ -88,7 +88,7 @@ Steps to parse options
 . define `builtin_foo_options` array as described below
   in section 'Data Structure'.
 
-. in `cmd_foo(int argc, const char **argv, const char *prefix)`
+. in `cmd_foo(int argc, const char **argv, const char *prefix, struct repository *repo)`
   call
 
 	argc = parse_options(argc, argv, prefix, builtin_foo_options, builtin_foo_usage, flags);
diff --git a/Documentation/technical/api-trace2.adoc b/Documentation/technical/api-trace2.adoc
index 918e517c2e..67c37d523c 100644
--- a/Documentation/technical/api-trace2.adoc
+++ b/Documentation/technical/api-trace2.adoc
@@ -881,7 +881,7 @@ Command Details::
 	information can be sent to Trace2 as it is discovered.
 +
 ----------------
-int cmd_checkout(int argc, const char **argv)
+int cmd_checkout(int argc, const char **argv, const char *prefix, struct repository *repo)
 {
 	trace2_cmd_name("checkout");
 	trace2_cmd_mode("branch");
diff --git a/builtin.h b/builtin.h
index 4e47a4ebd3..473d40cc17 100644
--- a/builtin.h
+++ b/builtin.h
@@ -97,8 +97,8 @@
  * How a built-in is called
  * ------------------------
  *
- * The implementation `cmd_foo()` takes three parameters, `argc`, `argv,
- * and `prefix`.  The first two are similar to what `main()` of a
+ * The implementation `cmd_foo()` takes four parameters, `argc`, `argv`,
+ * `prefix`, and `repo`.  The first two are similar to what `main()` of a
  * standalone command would be called with.
  *
  * When `RUN_SETUP` is specified in the `commands[]` table, and when you
@@ -108,6 +108,14 @@
  * convert a user-supplied pathname (typically relative to that directory)
  * to a pathname relative to the top of the work tree.
  *
+ * `repo` is the repository the command operates on. It is `NULL` if
+ * the command specifies neither `RUN_SETUP` nor `RUN_SETUP_GENTLY`.
+ * It is also `NULL` if a `RUN_SETUP_GENTLY` command is run where no
+ * repository is found. A `RUN_SETUP` command normally dies in that
+ * situation, but when its only argument is `-h` or `--help-all`, it
+ * is called with a `NULL` `repo` instead. Such a command must not
+ * dereference `repo` before handling those options.
+ *
  * The return value from `cmd_foo()` becomes the exit status of the
  * command.
  */
-- 
2.98.0

