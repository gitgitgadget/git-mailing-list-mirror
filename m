Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.41
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796737238;
	b=J1UK8fmSldc5fyVA+pBfk+I35hpemP9pPu+FSFkFiZmEDwgtx0rgqXePBvQcTHDJpT5x
	 i6fSbHI27K1wzoCZnQT6B05XzfPKkJS7TQPFaRLovluILY3pCJlRtbTlwWrftbyw1aFlO
	 eDy0V6ymJaMx0SbKVisZh5pwTbNx03ggoxtV8BDpV1LMoZAQM4LWQDI+fUYmZI8PWSUn0
	 c3tnZ3d5xziyKXQvMSyaupF6vsLpFtjhFQjQ2dBNxaUtKbdrO5vu1pzmO3NOF4LQGGw1P
	 ysaLyLOKKaTtPJHgIfkMfVnyxMAZeWOdiG/VUOPjefxO9jr3pQ/Vou5oVzvY7JUOkCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796737238;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:From:Date:
	 Subject:Fcc:Content-Type:Content-Transfer-Encoding:MIME-Version:To:
	 Cc;
	bh=G2lsPuhxjlEnUm5ux2n58CBV9/VYgnkkKd89eAj/LGM=;
	b=Li3oGZbFnjsV2TVXmYO0kIqI0/D4FVZLNC+JcExeR3JCKWsMRGNRDSrNVQNbGPNAPByn
	 Ht8UI0OsRDStNyYKfUIl00crKVLP7ATMXYHK6EIfLdNjnSwX+eB3TXjVD/gFUrBFjS726
	 DXxryeRCsXwHEhiyDHIawzProWsZPDCDKqYEmHHhOFJ8L3hg7zhx9aqQyOLx7npAZPg0q
	 Eh/44SIr4IQdApGnoBMXIcAX1FAnPnyl1eSMhvxoDb2uVzr4tDBv5RgQvRfGeVHZc4c4e
	 UGMnIoofOVHfgo8WQpcYCYv3qVAmkwGWzK1C1zj0JFSKdE6+Fkw620+oHozDOPLNnhg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqfSwdDR;
	arc=none smtp.remote-ip=209.85.219.41
Received: from mail-qv1-f41.google.com (mail-qv1-f41.google.com [209.85.219.41])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3952B606A33A
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 13:40:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3952B606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=nqfSwdDR
Received: by mail-qv1-f41.google.com with SMTP id 6a1803df08f44-9215934a14cso49453436d6.0
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 05:40:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796737237; x=1797342037; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=G2lsPuhxjlEnUm5ux2n58CBV9/VYgnkkKd89eAj/LGM=;
        b=nqfSwdDR86fI93kof3ji5LO57Sku43vfdCAHEUFLGfGCzlGLq7lFEsc0PSD2XSQooX
         Uy3BXaU2VqDuxgTyb7431I+6S0QnRNEyM0XkDaPhwpJGzzJUYSpe0bM0ks6F5y1DZCQb
         mIPp2oWqbqdNSXQDBu8guedBnYoLJxSnB46WBZzG6Fy6sgZN11T9PA0+yi0+QcfRczlH
         8CvQ1ZA+RjCEjMUbAFFI6fCpfXEnbI9nGfr07UZ6bZKN9fucgj/Xazq9vhLXMk5eLE9x
         IJ6HD/d96yTtcYbxgo7t4WgpevI/BKPr25R2k0yM4u+RpmXnrQDafFJ2uktsvVCgw+ro
         XlRg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796737237; x=1797342037;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:message-id:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=G2lsPuhxjlEnUm5ux2n58CBV9/VYgnkkKd89eAj/LGM=;
        b=EzQvlEk3xAksVFRYZOOEHUeKAPRE57IOYTqIoDA9MGUngi9p9oj1NX6GggLkOJYftR
         JgRMGtw4UGFCTLGTMkKLx1R56VlnROvz3Roah0r7gXtE8tzPV6WaYjQ5DhPlDVU/NF+t
         62eXrBZ3H4qpTOQ1113L5RNd7TdUvVcfs+LPpAraXEGVHZLM3aBuMKFBchTbyEIMLTGn
         PR4n3zNJJ/Qfo0LXnLMKyX+mCJTHnKDu+iV4m2NpTQQtm5ku9IVOAXkBHA0R/o5V3LSV
         mnLMQqgzFod/HflMdbCzqLg0l2CraM7iVirJ8/V3P2LbxJVZbw3tH0FT4VR1gpyVUaDq
         Tx7w==
X-Gm-Message-State: AB4q+uEqZszPQ02xCCMa1IiV0yZkS10hQVgFfsx0IVaBtv4iY99yxEk/
	lVwpthQy5gPSmxA8JffNTnXRWi+vJCk5kKEKxjbFRyN9qFtFDpMn7KoycebCnw==
X-Gm-Gg: AZFdTZfi84krt47x1cwnLy4fxDu2+6nrbSymH/ALklDPk2Y3BSc8fUXyWbY+wd0lJD1
	n7yJV3UUpMG69EFjnMoUg9LBLl12K5tmih9JVZnJwKFKmoDp4e4xuK8phRI2Zirn1K5toeZDbdk
	+i/x6tvK4BcSiJpqzQg6GtSznV88CXenihDl+AJ92IdDyY+3t50Drsrv88YpEUftzSLz8Xe4cEt
	49HPOJHfbu/77kj9tVLEsZj/+7g1D33tvwP0I6o7dPtM3++MJs2g0mf3mCms7KR/F8f+5TLI5y4
	4irDFX7Siv7ZgVbG8ylBr7dtYOFzd9ReSQzRb1z2AYdDitW5nwLbdLUqPnhfsrnoeRpcXGctd4g
	FlbdDh7PL/vIpHeXzdSf3xHFtBSS0ceE52uOBLFYKHrqEEOwzvZ/09t2yar2R5IjgWL/Wo5EipB
	SS3489F/ETmdOE+qZRci/HS6vU9ZyStAp5JOqhY0Kw4xkcmd4fL9Ngv86e707FSnnguJthD+2WS
	qcNrZswvlFyTOmRgoUlTFMCrifaJ6tPpXl8GzMVIctTr743ahZCp0u2Z9HF6lIQftau+T33eitY
	zBIObRcTZFRQRK8r23TXE8kJ90Kd88zyPQ==
X-Received: by 2002:a05:6214:268d:b0:91c:6c93:4482 with SMTP id 6a1803df08f44-921e2460a66mr215556956d6.23.1796737237060;
        Tue, 08 Dec 2026 05:40:37 -0800 (PST)
Received: from [127.0.0.1] ([172.208.109.38])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-921e04e24efsm114546536d6.6.2026.12.08.05.40.36
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 05:40:36 -0800 (PST)
Message-Id: <pull.2356.git.1796737236039.gitgitgadget@gmail.com>
From: "Julian Maurin via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 13:40:36 +0000
Subject: [PATCH] remote-curl: match option names exactly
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
Cc: Junio C Hamano <gitster@pobox.com>,
    Patrick Steinhardt <ps@pks.im>,
    Julian Maurin <julian.maurin.dev+github@proton.me>,
    Julian Maurin <julian.maurin.dev@proton.me>

From: Julian Maurin <julian.maurin.dev@proton.me>

Since a3da6948c3 (remote-curl: avoid assigning string constant to
non-const variable, 2024-06-07), set_option() is given the option name
as a pointer and a length, and compares it with
strncmp(name, "<option>", namelen). That only checks the first namelen
bytes of the known name, so any prefix of it matches: "option th false"
turns off thin packs, and an empty name is taken as "verbosity".

Git itself always sends full option names, so this has no effect in
practice. Compare with xstrncmpz() instead, which also requires the
known name to end where the given one does, so that the helper answers
"unsupported" to a name it does not know.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Julian Maurin <julian.maurin.dev@proton.me>
---
    remote-curl: match option names exactly
    
    Junio noted this while reviewing jm/remote-curl-no-thin (#leftoverbits):
    https://lore.kernel.org/git/xmqqbj7c6bfx.fsf@gitster.g/

Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2356%2FJulianMaurin%2Fremote-curl-exact-option-names-v1
Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2356/JulianMaurin/remote-curl-exact-option-names-v1
Pull-Request: https://github.com/gitgitgadget/git/pull/2356

 remote-curl.c              | 44 +++++++++++++++++++-------------------
 t/t5550-http-fetch-dumb.sh | 14 ++++++++++++
 2 files changed, 36 insertions(+), 22 deletions(-)

diff --git a/remote-curl.c b/remote-curl.c
index 7e5917493d..77b97c5f03 100644
--- a/remote-curl.c
+++ b/remote-curl.c
@@ -63,7 +63,7 @@ static struct string_list cas_options = STRING_LIST_INIT_DUP;
 
 static int set_option(const char *name, size_t namelen, const char *value)
 {
-	if (!strncmp(name, "verbosity", namelen)) {
+	if (!xstrncmpz("verbosity", name, namelen)) {
 		char *end;
 		int v = strtol(value, &end, 10);
 		if (value == end || *end)
@@ -71,7 +71,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		options.verbosity = v;
 		return 0;
 	}
-	else if (!strncmp(name, "progress", namelen)) {
+	else if (!xstrncmpz("progress", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.progress = 1;
 		else if (!strcmp(value, "false"))
@@ -80,7 +80,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 			return -1;
 		return 0;
 	}
-	else if (!strncmp(name, "depth", namelen)) {
+	else if (!xstrncmpz("depth", name, namelen)) {
 		char *end;
 		unsigned long v = strtoul(value, &end, 10);
 		if (value == end || *end)
@@ -88,15 +88,15 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		options.depth = v;
 		return 0;
 	}
-	else if (!strncmp(name, "deepen-since", namelen)) {
+	else if (!xstrncmpz("deepen-since", name, namelen)) {
 		options.deepen_since = xstrdup(value);
 		return 0;
 	}
-	else if (!strncmp(name, "deepen-not", namelen)) {
+	else if (!xstrncmpz("deepen-not", name, namelen)) {
 		string_list_append(&options.deepen_not, value);
 		return 0;
 	}
-	else if (!strncmp(name, "deepen-relative", namelen)) {
+	else if (!xstrncmpz("deepen-relative", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.deepen_relative = 1;
 		else if (!strcmp(value, "false"))
@@ -105,7 +105,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 			return -1;
 		return 0;
 	}
-	else if (!strncmp(name, "followtags", namelen)) {
+	else if (!xstrncmpz("followtags", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.followtags = 1;
 		else if (!strcmp(value, "false"))
@@ -114,7 +114,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 			return -1;
 		return 0;
 	}
-	else if (!strncmp(name, "dry-run", namelen)) {
+	else if (!xstrncmpz("dry-run", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.dry_run = 1;
 		else if (!strcmp(value, "false"))
@@ -123,7 +123,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 			return -1;
 		return 0;
 	}
-	else if (!strncmp(name, "check-connectivity", namelen)) {
+	else if (!xstrncmpz("check-connectivity", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.check_self_contained_and_connected = 1;
 		else if (!strcmp(value, "false"))
@@ -132,7 +132,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 			return -1;
 		return 0;
 	}
-	else if (!strncmp(name, "cas", namelen)) {
+	else if (!xstrncmpz("cas", name, namelen)) {
 		struct strbuf val = STRBUF_INIT;
 		strbuf_addstr(&val, "--force-with-lease=");
 		if (*value != '"')
@@ -142,7 +142,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		string_list_append(&cas_options, val.buf);
 		strbuf_release(&val);
 		return 0;
-	} else if (!strncmp(name, TRANS_OPT_FORCE_IF_INCLUDES, namelen)) {
+	} else if (!xstrncmpz(TRANS_OPT_FORCE_IF_INCLUDES, name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.force_if_includes = 1;
 		else if (!strcmp(value, "false"))
@@ -150,7 +150,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		else
 			return -1;
 		return 0;
-	} else if (!strncmp(name, "cloning", namelen)) {
+	} else if (!xstrncmpz("cloning", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.cloning = 1;
 		else if (!strcmp(value, "false"))
@@ -158,7 +158,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		else
 			return -1;
 		return 0;
-	} else if (!strncmp(name, "update-shallow", namelen)) {
+	} else if (!xstrncmpz("update-shallow", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.update_shallow = 1;
 		else if (!strcmp(value, "false"))
@@ -166,7 +166,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		else
 			return -1;
 		return 0;
-	} else if (!strncmp(name, "pushcert", namelen)) {
+	} else if (!xstrncmpz("pushcert", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.push_cert = SEND_PACK_PUSH_CERT_ALWAYS;
 		else if (!strcmp(value, "false"))
@@ -176,7 +176,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		else
 			return -1;
 		return 0;
-	} else if (!strncmp(name, "atomic", namelen)) {
+	} else if (!xstrncmpz("atomic", name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.atomic = 1;
 		else if (!strcmp(value, "false"))
@@ -184,7 +184,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		else
 			return -1;
 		return 0;
-	} else if (!strncmp(name, TRANS_OPT_THIN, namelen)) {
+	} else if (!xstrncmpz(TRANS_OPT_THIN, name, namelen)) {
 		if (!strcmp(value, "true"))
 			options.thin = 1;
 		else if (!strcmp(value, "false"))
@@ -192,7 +192,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		else
 			return -1;
 		return 0;
-	} else if (!strncmp(name, "push-option", namelen)) {
+	} else if (!xstrncmpz("push-option", name, namelen)) {
 		if (*value != '"')
 			string_list_append(&options.push_options, value);
 		else {
@@ -203,7 +203,7 @@ static int set_option(const char *name, size_t namelen, const char *value)
 						 strbuf_detach(&unquoted, NULL));
 		}
 		return 0;
-	} else if (!strncmp(name, "family", namelen)) {
+	} else if (!xstrncmpz("family", name, namelen)) {
 		if (!strcmp(value, "ipv4"))
 			git_curl_ipresolve = CURL_IPRESOLVE_V4;
 		else if (!strcmp(value, "ipv6"))
@@ -213,16 +213,16 @@ static int set_option(const char *name, size_t namelen, const char *value)
 		else
 			return -1;
 		return 0;
-	} else if (!strncmp(name, "from-promisor", namelen)) {
+	} else if (!xstrncmpz("from-promisor", name, namelen)) {
 		options.from_promisor = 1;
 		return 0;
-	} else if (!strncmp(name, "refetch", namelen)) {
+	} else if (!xstrncmpz("refetch", name, namelen)) {
 		options.refetch = 1;
 		return 0;
-	} else if (!strncmp(name, "filter", namelen)) {
+	} else if (!xstrncmpz("filter", name, namelen)) {
 		options.filter = xstrdup(value);
 		return 0;
-	} else if (!strncmp(name, "object-format", namelen)) {
+	} else if (!xstrncmpz("object-format", name, namelen)) {
 		options.object_format = 1;
 		if (strcmp(value, "true"))
 			die(_("unknown value for object-format: %s"), value);
diff --git a/t/t5550-http-fetch-dumb.sh b/t/t5550-http-fetch-dumb.sh
index b5758f1c9c..3162664e2b 100755
--- a/t/t5550-http-fetch-dumb.sh
+++ b/t/t5550-http-fetch-dumb.sh
@@ -643,6 +643,20 @@ test_expect_success 'remote-http complains cleanly about malformed urls' '
 	test_grep "url has no scheme" stderr
 '
 
+test_expect_success 'remote-http does not accept abbreviated option names' '
+	cat >input <<-\EOF &&
+	option thin false
+	option th false
+
+	EOF
+	cat >expect <<-\EOF &&
+	ok
+	unsupported
+	EOF
+	git remote-http "$HTTPD_URL/dumb/repo.git" <input >actual &&
+	test_cmp expect actual
+'
+
 # NEEDSWORK: Writing commands to git-remote-curl can race against the latter
 # erroring out, producing SIGPIPE. Remove "ok=sigpipe" once transport-helper has
 # learned to handle early remote helper failures more cleanly.

base-commit: d33fd98df5ded28b9e01411e3a272517291825da
-- 
gitgitgadget
