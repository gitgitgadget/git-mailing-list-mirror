Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.221.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797934919;
	b=HrET7XkbdShxMcECXcXAIWg01/+wLkjQTEcM4NDtGz4yXkwu9+KnKkcuAqT5FEWLMedZ
	 mtIIwGZRSjULZcGhb7i5MVU3RB+0l1HfkxEA6RORSe7QSuOvQxYnyQDcLial8rp+b1ti9
	 cVrw9htkYIbnE5coY0L8KnFTVrZxsPTeEmV4en/0t+GnBPZnSUPj/mRCUMhpLAJ+fHaeY
	 2JMk+wPIqYe0UyHPM0L1ESgGyilEvSr3i9u0mOs6R1P+oCVHzGTGfdTtvqMcdOECp4Cic
	 TZXUDtOMghp2QVavHjmIaMTJp5yjXDtoS5im9KHgz4lahS8rGxV7/uz25asuzLaEScQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797934919;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=BpG+FtByqkLHBug9PqyDlKp07i/wxeMPSlKRHCnefs8=;
	b=2Cjmc55I61whQmXdd/6vOIRYptrkZbKumdH5irTQqrMbnPME323WmGelx6lMaitxa7nd
	 n++8In7mCmP9rj1Fqb/3Ud4AriOmoYbfsqZXmXGSHvxYJ19RG4o8fEbHLms38dA1brBhn
	 haZ5n66nEhd0zR04xJht1T9SIUDZdud4cg7ErHvStYNTwfnPx7UaHkfM9qUx1K0qQQU7a
	 2kZdJRppHbudbwbYGMjQNSbTtl+SiCxhHkB6tbZsaafdlu3mFbs1dJufNQ5ZA/MWBdgl/
	 TbYXWDZXQf/7G+wCMj3Mt4GE/QuThvWByOExFgiNVo0N8JaooT2RxgY1lJ6bXhGme2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btcrcSld;
	arc=none smtp.remote-ip=209.85.221.54
Received: from mail-wr1-f54.google.com (mail-wr1-f54.google.com [209.85.221.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 15AD0606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 10:21:58 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 15AD0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=btcrcSld
Received: by mail-wr1-f54.google.com with SMTP id ffacd0b85a97d-4ef5f92842eso390902f8f.3
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 02:21:58 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797934917; x=1798539717; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=BpG+FtByqkLHBug9PqyDlKp07i/wxeMPSlKRHCnefs8=;
        b=btcrcSld5NG4pj0Mm38vTimox76EVF7v4o1S7Eu0RrR49l8DlpMFM3VHjoXbyAKeDN
         vV/W7ygVmZITvo1reECANKsNL0wZg8Q6HkaNsDMZPk2wbpGk4MBM32Usz35BR6aXGajq
         RVDcaq6kydtSwhVWPo3koM5pMllpR+acDkx6Vzov6kSx+84JlAw/e8hw8Nitv3Rbd9Tu
         BWsS9pR2N4cVSmX7vEzjG06UgLG6TeE1FvXe0gboFfXWRHFaLn/ZtmscEBb8rBsMgsU/
         uXUiGL9QDvj+GDgNUiHZ3mJnoq21n1NRQT+dHUW/Jjv5cR1167Svd9+pk0m74+JVZ0Uy
         1tQg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797934917; x=1798539717;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=BpG+FtByqkLHBug9PqyDlKp07i/wxeMPSlKRHCnefs8=;
        b=YHiIxpNSzakiKV6pKbBsC5IQdyE1oY8ge3GfH7nj55Iw2KN0EN/fjsVXpK0mOMSOTp
         CLoFPg+3p6eG5dRFv8PoX5mzlpZrMHtzBHa5dbLTPD9w1mcKT9rGhYjlEAKgkN/6rtA3
         adyc3p8tOdkkGc4MsF08KBnqRJm8Gz/TC5Qdir/mvv9lCqd/nPYpXPyHkMQGvBOxeUFP
         G2yf+kQs0jq06JRenQ7GNf/etr7DPMn1uQU8SocuBWmDAcm0HcdtHK5kqSqMWiTeR+Bo
         h8fmrmEONeUMzVrachyieVl7v+s1yJn51v/jTvivIaPwv9cqQlRu4oLWhS+xTM38jEYv
         aNrA==
X-Gm-Message-State: AB4q+uHwGdP1WRZLxPw+krychwmXzIhXfXZz/5tZyIAwlk74a9/tN0oJ
	XPDgl4hJBSn8AfQzGeOAZwlomP8vJw/ocIrjFUXYdqLjpKp3YgB0/FEqOhWuQQ2W
X-Gm-Gg: AZFdTZcuni0l+8pTZ+oUJOvR2i/NR8cuN9kGJYBoO4lHlRkkwpxuCzYELhJw83oPPtN
	wktemeAZH5mCTE75RD+ty5xXP+UJEkkpJSWAvBgJPdz9gkaVQ+p2knyTi5IotzunueWnpkQMyFZ
	RKy+N41PoLfNORvEGFyyvS/fuhyCA+W/tnUJueSEHHw4rEyzJW1uLXUrS5brlsxJwFyyURiOTrh
	WJFIqtL3z8QMMEbx4sGvoctgQb7YUNwod4hRyUmWic/6XHUb0fjIFJMP3R4A2w79xwUdxiegDjR
	shN+vRpXGRdEi0rluNvvJlX88vZtihaxZbtE2jKK+xM7aV2xAu0bVvCDsq6I5sTsIcRUTHeeWI9
	MPqECoY7tAokWF3xAvaGMvxSkn5ly/c1t3V0c3oQC4RQbFyXVhSMXyK4YBzi/h/ePt3/O0Lr0BG
	tLTuXMrThmiCxlJOi/tbafslPrPtohRzB0Zcfmn3XPf5qWSK8lJFtQ2FJFin8MBgcQqEjEZzCpk
	zbrUnjf6j/Isj29AS2hadyWqWydJSrAfsIs4ZOtjXmUrrgyPSrh1vH8jdO6cJLef9Nri/OqI0hU
	lj08duXVhV/iCVCkPlUhzzSvPDfRpYoNOAEEdCD3IdLXM6N27u9wV1PlHgM8Fp5BNnJuA22R
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr23910915e9.35.1797934917173;
        Tue, 22 Dec 2026 02:21:57 -0800 (PST)
Received: from GODS-GIFT.localdomain ([197.211.57.75])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb5f32b42sm157549765e9.1.2026.12.22.02.19.54
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 02:21:56 -0800 (PST)
From: Cynthia Uche <herroyalpriestess@gmail.com>
To: git@vger.kernel.org
Cc: christian.couder@gmail.com,
	kaartic.sivaraam@gmail.com,
	siddharthasthana31@gmail.com,
	usmanakinyemi202@gmail.com,
	herroyalpriestess@gmail.com
Subject: [Outreachy PATCH] doc: update stale cmd_* signature examples
Date: Tue, 22 Dec 2026 11:19:09 +0100
Message-ID: <20261222101909.696-1-herroyalpriestess@gmail.com>
X-Mailer: git-send-email 2.98.0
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

Examples in api-parse-options.adoc and MyFirstObjectWalk.adoc still
show cmd_foo() without the struct repository *repo parameter, as does
a paragraph in builtin.h. The prototype in builtin.h was updated in
2ac93bfcbc (builtin.h: update documentation, 2026-01-09); update the
remaining places to match, and describe the repo parameter in
builtin.h.

Helped-by: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Mentored-by: Christian Couder <christian.couder@gmail.com>
Mentored-by: Siddharth Asthana <siddharthasthana31@gmail.com>
Signed-off-by: Cynthia Uche <herroyalpriestess@gmail.com>
---
 Documentation/MyFirstObjectWalk.adoc           | 2 +-
 Documentation/technical/api-parse-options.adoc | 2 +-
 builtin.h                                      | 8 ++++++--
 3 files changed, 8 insertions(+), 4 deletions(-)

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
diff --git a/builtin.h b/builtin.h
index 4e47a4ebd3..9c15fef58e 100644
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
@@ -108,6 +108,10 @@
  * convert a user-supplied pathname (typically relative to that directory)
  * to a pathname relative to the top of the work tree.
  *
+ * `repo` is the repository the command operates on. It is `NULL` if
+ * the command does not use `RUN_SETUP`, and also when `RUN_SETUP_GENTLY`
+ * is used outside of a repository.
+ *
  * The return value from `cmd_foo()` becomes the exit status of the
  * command.
  */
-- 
2.98.0

