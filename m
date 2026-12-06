Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587259;
	b=S39Zp5RqCYz4IeRIW+r48erFFVCilIM+igTuVTp7UkNT52kKys5GMjHgDfR86cFSK1H3
	 G1AnDUX5E+GWHHUmBQ18rtvaBCF1CXhlAcIiascyzvauFcl9adN7ITYIU8IaBrE1yalQL
	 7sDB/xh8SGPRPQljhKL7qCbxBpAXXqQwW/LXGiuBDZSM/4OVR9XUeeaA8c720a48t8ip0
	 cZ+Kp8CrrlV3qEybnoKS8ITB0tQCH4rXXKO3u1Z+dQKURCFd1IS0DZEIDqplG14e7qhGG
	 IxFP2erE/DdzWS85H7cNeWpu0Su3eaNuuqPaPuuq5iITPXxm3HjUjVq+riH+OYpaFcA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587259;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=8thDhgH4ZbhvqmfByiwaDO4OQe7OLeWuvyXJj9JS0Mk=;
	b=V/wkZrL3XtHFYFHwQZwle1A0A7wnW6hGKOY1kUXn4Pdsv4xMMlosedtqwQaGUac8gstZ
	 dzIRHvxq8tP7JxYSLFYpo/M3RGZqHUih4qwR0zAN3uutZSo6u4ESpqzrNpFWqA9+nsAit
	 9Z9UuLoAlSkaN5mQrZZfSRtEEMlnoeH2JSCC/m6qX06CeYv68R9FaU/80EJzgzkjADm5k
	 sav3Hev6CdNL3pkvfYVCx5qHc9pl4XCmXr7v9A7R09zgLkwMzdEqVT3qzB4WjuqyzSVnL
	 wmqACE0bnnU6JPmU7joSpeeh8z0OPBAuxQYKEWb4wA+K9/MxQbDnsnScuFMKeMqkV0w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+KbJ8PI;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1F591606A321
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:00:57 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1F591606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=v+KbJ8PI
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-387504e1934so2775136eec.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:00:57 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796587257; x=1797192057; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=8thDhgH4ZbhvqmfByiwaDO4OQe7OLeWuvyXJj9JS0Mk=;
        b=v+KbJ8PIAjgEmqaIu96nrmdxQZSRw8WrtVhGsRkCoPB8jPMiOIVirMHOlWD/oEw0wl
         /PmzztiKdRINJ60tQ33f2U8Be+MfNjjRZFFl4xMAq7gfwYl8xn4Se/PMjqPyHbEDP3Ea
         S/eSq37OuhrfLKeuEGHmIhz+4/NV/4Ive3PvSsQChzTKp5aip6xtLvNdsuUuXoejlSJH
         P7qjE/x9Fb+wJFp9Gfz5rm+fVX1JQcz0ZTTaTOmpt4ObxQ5ybQvX66S9EikjzTYa5Uf8
         ltEWaaSOCn0rjtAgVqzyXPXC3/RTZMb/gFlOAJmE2n5+KSeg9PGcD0TiEiuAt0h66SKD
         jnXw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587257; x=1797192057;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=8thDhgH4ZbhvqmfByiwaDO4OQe7OLeWuvyXJj9JS0Mk=;
        b=zzBcxLl+AbF2u6mmCm7DZgaB6froEd4NONyUBRvTpfBpk7wSCUni5mVbHw5tzn0OYX
         N5atCK1dOLTmuNpEv7yt6GYdOdtcCPogTVlnsMWtVgwP16w6K2LMvLNSASByf8/yPqOG
         2sYzQ+1ktvoWD81n+kIhIvzdCbQe7ftPEp+lNfP4vGBRGxIFrTxmRJJ0MyY5NPJjTWzF
         vXshsGYTE1abSB3I4r9y0OX9tJirlDRS+br7tHBfyab8xolAecT2asHgyUzWMbbX0aC4
         PQOftN/gkue1j3PcA3Iwqg5xxjh2ULDSUbn0BMyKLZLY+EeztNIpPfcSCbRC+72cIrbz
         f1jw==
X-Gm-Message-State: AB4q+uGopPpY+0DkxeJt68dqdTaIVXcEVsxPmyqLerrdOl9mhyRf+tft
	Y8Lk49T9RzavVv3CF3bQeRF5Vbsd5wLiZszZwA9lyG1USiMAYNOSNMvIeg2Flw==
X-Gm-Gg: AZFdTZeA27upttVBGkR0iayEPyJbTpsdvqMFzg7yZqt63lXrHKLONbks9fbbLSqJ60s
	fhx94F2Mr/q6aHM20Dw+QNbiqGcOS9NMtzVZ9sBN/4XnTNCDm46Q6jG2nBWNkllTKThsDBJoePX
	PHPpP6rm52QuJqK5lbHiJONO9PCpUwrt73g96YlQ6y+QTHS8Z/ShsQOLXxJj+G05LEJqENZgvOB
	S/Phkf4uGms+aUrmm0k9Dz3t/sG05MB+L78Aw5+X4ZOvGhPGvm5kgP8LUns6lF3S0VVtWi45V4Z
	78qUUqA0u2GEd10/JkzsQ+P/eKTRG9vf+xMviKKLPoI1OUjAwCTtrOZtot9cI++fXv+vOz8Rr1f
	nq2ivpN9r7OGsQwvmYBCVA7mh1Ukd3bMk2MGfju5aRpFAufMhC8wA45rM+kFwphj+zgiW1Y6eYk
	OL4dM6J/PKbndZ+mkUVLnit06dNtQZvecGWv3f67Yas7pycmZhVKsjAdBpaQOJd/R7Ub4SP0zpo
	lS3FNHGYtUYQWOVvmpLiK1XyAndQLs+JgM8E5/HgZgd/4f8A89BThkpZSAnzK5lnz8hM+FW+E+k
	NyOqmonI3jQZHEM3UiJZqgkzHcwJFhYXVG1b/HOa9iYasb/A0vHNtS4H+90yyNmN8j75qVG99mq
	iXUBCDudptOp5iBcdM5O9eQ==
X-Received: by 2002:a05:7300:ed85:b0:386:a728:6c12 with SMTP id 5a478bee46e88-3875212ba66mr11423047eec.8.1796587256999;
        Sun, 06 Dec 2026 12:00:56 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm34858078eec.13.2026.12.06.12.00.54
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 12:00:56 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v7 3/3] bundle-uri: do not die on unresolvable relative URIs
Date: Mon,  7 Dec 2026 01:30:44 +0530
Message-ID: <20261206200044.98397-4-aniketgupta3001@gmail.com>
X-Mailer: git-send-email 2.54.0
In-Reply-To: <20261206200044.98397-1-aniketgupta3001@gmail.com>
References: <20261105152842.566318-1-aniketgupta3001@gmail.com> <20261126115803.30015-1-aniketgupta3001@gmail.com> <20261202204608.97770-1-aniketgupta3001@gmail.com>
 <20261206200044.98397-1-aniketgupta3001@gmail.com>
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

A bundle list, either advertised by a server or given to "git clone
--bundle-uri", may contain relative URIs. They are resolved with
relative_url(), which calls die() when there are more "../" components
than the base can absorb, so one bad entry aborts the whole clone.

Resolve them with relative_url_gently() instead. When that fails,
bundle_list_update() reports the problem as an error, drops the bundle,
which has no URI to use, and stops parsing the list. Dropping it keeps
the clone from complaining a second time that the bundle has no URI. A
"uri" key without a value is handled in the same way.

What happens then depends on where the list came from. For a list
advertised by a server, the bundles before the bad entry are still
used and the ones after it are not. A list given to "--bundle-uri" is
read from a file and rejected as a whole. In both cases the clone
carries on and fetches what is missing from the remote.

This resolves the TODO in t5750, so update the test to match.

Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 bundle-uri.c                | 25 ++++++++++++++++++++++---
 t/t5558-clone-bundle-uri.sh | 16 ++++++++++++++++
 t/t5750-bundle-uri-parse.sh | 24 ++++++++++++++++--------
 3 files changed, 54 insertions(+), 11 deletions(-)

diff --git a/bundle-uri.c b/bundle-uri.c
index 41c817eefb..8f65e991c8 100644
--- a/bundle-uri.c
+++ b/bundle-uri.c
@@ -134,6 +134,15 @@ void print_bundle_list(FILE *fp, struct bundle_list *list)
 	for_all_bundles_in_list(list, summarize_bundle, fp);
 }
 
+static int drop_bundle(struct bundle_list *list,
+		       struct remote_bundle_info *bundle)
+{
+	hashmap_remove(&list->bundles, &bundle->ent, NULL);
+	clear_remote_bundle_info(bundle, NULL);
+	free(bundle);
+	return -1;
+}
+
 /**
  * Given a key-value pair, update the state of the given bundle list.
  * Returns 0 if the key-value pair is understood. Returns -1 if the key
@@ -214,11 +223,21 @@ static int bundle_list_update(const char *key, const char *value,
 	strbuf_release(&id);
 
 	if (!strcmp(subkey, "uri")) {
-		if (!value)
-			return config_error_nonbool(key);
+		struct strbuf err = STRBUF_INIT;
+
+		if (!value) {
+			config_error_nonbool(key);
+			return drop_bundle(list, bundle);
+		}
 		if (bundle->uri)
 			return -1;
-		bundle->uri = relative_url(list->baseURI, value, NULL);
+		bundle->uri = relative_url_gently(list->baseURI, value, NULL,
+						  &err);
+		if (!bundle->uri) {
+			error("%s", err.buf);
+			strbuf_release(&err);
+			return drop_bundle(list, bundle);
+		}
 		return 0;
 	}
 
diff --git a/t/t5558-clone-bundle-uri.sh b/t/t5558-clone-bundle-uri.sh
index e86ed7d30c..e7a3e17775 100755
--- a/t/t5558-clone-bundle-uri.sh
+++ b/t/t5558-clone-bundle-uri.sh
@@ -1351,6 +1351,22 @@ test_expect_success 'bundles advertised with empty URI' '
 	test_grep ! "expected packfile" err
 '
 
+test_expect_success 'bundles advertised with unresolvable relative URI' '
+	git clone --no-local --mirror clone-from \
+		"$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" &&
+	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config uploadpack.advertiseBundleURIs true &&
+	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.version 1 &&
+	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.mode all &&
+	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.bundle-1.uri ../../../../../../../../bundle.bdl &&
+	git -C "$HTTPD_DOCUMENT_ROOT_PATH/bad-relative-uri.git" config bundle.bundle-1.creationToken 1 &&
+
+	git -c transfer.bundleURI=true clone \
+		"$HTTPD_URL/smart/bad-relative-uri.git" target-bad-relative-uri 2>err &&
+	test_grep "cannot strip one component off url" err &&
+	test_grep ! "has no uri" err &&
+	git -C target-bad-relative-uri fsck
+'
+
 # Do not add tests here unless they use the HTTP server, as they will
 # not run unless the HTTP dependencies exist.
 
diff --git a/t/t5750-bundle-uri-parse.sh b/t/t5750-bundle-uri-parse.sh
index a91c1b428d..f035fc99a7 100755
--- a/t/t5750-bundle-uri-parse.sh
+++ b/t/t5750-bundle-uri-parse.sh
@@ -68,17 +68,16 @@ test_expect_success 'bundle_uri_parse_line(): relative URIs and parent paths' '
 		uri = <uri>/bundle.bdl
 	[bundle "two"]
 		uri = bundle.bdl
-	[bundle "three"]
-		uri = <uri>/../bundle.bdl
 	EOF
 
-	# TODO: We would prefer if parsing a bundle list would not cause
-	# a die() and instead would give a warning and allow the rest of
-	# a Git command to continue. This test_must_fail is necessary for
-	# now until the interface for relative_url() allows for reporting
-	# an error instead of die()ing.
+	cat >err.expect <<-\EOF &&
+	error: cannot strip one component off url '\''<uri>'\''
+	error: bad line: '\''bundle.three.uri=../../bundle.bdl'\''
+	EOF
+
 	test_must_fail test-tool bundle-uri parse-key-values in >actual 2>err &&
-	test_grep "fatal: cannot strip one component off url" err
+	test_cmp err.expect err &&
+	test_cmp_config_output expect actual
 '
 
 test_expect_success 'bundle_uri_parse_line() parsing edge cases: empty key or value' '
@@ -328,4 +327,13 @@ test_expect_success 'parse config format edge cases: keys without a value' '
 	done
 '
 
+test_expect_success 'parse config format edge cases: a uri without a value drops the bundle' '
+	printf "[bundle]\n\tversion = 1\n\tmode = all\n[bundle \"one\"]\n\turi\n" >input &&
+
+	test_must_fail test-tool bundle-uri parse-config input >actual 2>err &&
+	test_grep "missing value for .bundle.one.uri." err &&
+	test_grep "mode = all" actual &&
+	test_grep ! "bundle .one." actual
+'
+
 test_done
-- 
2.54.0 (Apple Git-157)

