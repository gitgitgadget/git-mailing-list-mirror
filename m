Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697023;
	b=RgepOQLbbkfm2hY/vcnWVsu+QcUvXGYVZLzkKY3rVX8pEovfbezy0VUTAVhukrmDgBke
	 IcqPKjnYd6dL3oUvpOwI1jY8cdO7Lwm7cygHNEbS54JL6qWVjwVPGCON1h9My4O32ZvE7
	 d6rFZK9u7b5sylCAhCb7JUs8FxcsF1Xozv9sX0Q0AznQGtqqjotA3QCEu3PGfuNuBV7ue
	 dR6uFrgMROP7hSPFqLxeOZpZFLgu1Nbc6EeUgCSJuoTaZAmWvhIrLvgsfgeBtzI2de7hr
	 +YXebT8xbTRN/D7WG66P6fwo/YGlS+pMhFM0iKCFiMJ3ZrdSmymgfwl8TQp9JUCvYVQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697023;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=bDedlf+uTQ4id8Ay4cwsIzqE+U+9lDMwZNRENbg+Ghc=;
	b=sigX6EMPsooFS0lzmF7Q9rMgVrr+OjxOESI5k9764AqT+PP75QjEDi75DZK2eZN+omlh
	 oXQRuZkAotGXvzMyWpjVqg6Y5isb2H5L+4qdMGLf9TnOXb8JZ/hGz2KbGJDOYo+lz6DZi
	 R17vVgn4MxxmyrW/wME4DIptUzI9q7VaFNq+h2sMzBmBRsfLi7BGObH5PvyT+o9gJB2TO
	 8WmtNNgXhKdpCFGpJszSBBB4lSwHoiVU3CxDXzuzNrytWndopYOM0XmPVgSs21VIFEHyV
	 xOltpwRTmSlyMCoa9WnKtecIaCz6g7i70Ml7WhR38HHiRahU7wjFSecVV0ehHmjkviw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=IBrqYofq;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0D2F606A333
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:30:22 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0D2F606A333
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=IBrqYofq
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1796697016; bh=saJUiniOZNlyz2PpW6oi4Lq7aVBblxUy+oKajy58cdM=;
	h=From:To:Cc:Subject:Date:In-Reply-To:References:From;
	b=IBrqYofqg6hj/X1l6Hq5Ix7Maav3VBsTNa+38aDf2MuL+NgzLRaOni/aYAXn/oaIw
	 Vs3ALrWdGt+1YIN1/aeiZNS/OGlkRw8tvwwY3W/wd3L0zV2uQ/UJaAAYHLOOAZGbyF
	 EL3WolO4FgjFYR7Kv1cOdyVt+duBQad+FkZlkl+8=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 75F43642FE;
	Tue,  8 Dec 2026 02:30:16 +0000 (UTC)
From: Matt Hunter <m@lfurio.us>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Colin Hinton <colinlewishinton@gmail.com>
Subject: [PATCH v3 1/3] fetch: refactor get_follow_remote_head() setup code
Date: Mon,  7 Dec 2026 21:29:12 -0500
Message-ID: <20261208022943.3357950-2-m@lfurio.us>
X-Mailer: git-send-email 2.98.0.rc0.260.g8fecd35053
In-Reply-To: <20261208022943.3357950-1-m@lfurio.us>
References: <20261018235508.848-1-colinlewishinton@gmail.com>
 <20261208022943.3357950-1-m@lfurio.us>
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

In the next patch, we will extend followRemoteHEAD lazy evaluation to
cover values configured by individual remotes.  We already have function
get_follow_remote_head() which performs the parsing for this setting,
but will need to setup a specific invocation to it, based on the
configuration in effect for the current remote, further complicating the
main logic in the do_fetch() function.

As a preliminary step, let's move these details, including the logic to
decide whether to use a remote's setting or the fetch.followRemoteHEAD
fallback, into get_follow_remote_head().  This way, a single one-liner
call will perform the entire evaluation.

Suggested-by: Junio C Hamano <gitster@pobox.com>
Signed-off-by: Matt Hunter <m@lfurio.us>
---
 builtin/fetch.c | 43 ++++++++++++++++++++++++++-----------------
 1 file changed, 26 insertions(+), 17 deletions(-)

diff --git a/builtin/fetch.c b/builtin/fetch.c
index 1f76ae624262..fa45a460cb1b 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -187,20 +187,38 @@ static int git_fetch_config(const char *k, const char *v,
 	return git_default_config(k, v, ctx, cb);
 }
 
-static enum follow_remote_head_settings get_follow_remote_head(const char *setting)
+static enum follow_remote_head_settings get_follow_remote_head(
+		const struct transport *transport, const struct fetch_config *config)
 {
+	int ret = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
+	const char *setting = NULL;
+
+	/*
+	 * See remote.c's handling of remote.<name>.followRemoteHEAD
+	 * for the analogous, still-unresolved case.
+	 */
+	if (transport->remote->follow_remote_head)
+		return transport->remote->follow_remote_head;
+	else if (config->follow_remote_head_seen)
+		setting = config->follow_remote_head_raw;
+	else
+		return ret;
+
 	if (!setting)
 		die(_("missing value for 'fetch.followRemoteHEAD'"));
 	else if (!strcmp(setting, "never"))
-		return FOLLOW_REMOTE_NEVER;
+		ret = FOLLOW_REMOTE_NEVER;
 	else if (!strcmp(setting, "create"))
-		return FOLLOW_REMOTE_CREATE;
+		ret = FOLLOW_REMOTE_CREATE;
 	else if (!strcmp(setting, "warn"))
-		return FOLLOW_REMOTE_WARN;
+		ret = FOLLOW_REMOTE_WARN;
 	else if (!strcmp(setting, "always"))
-		return FOLLOW_REMOTE_ALWAYS;
-	warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"), setting);
-	return BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
+		ret = FOLLOW_REMOTE_ALWAYS;
+	else
+		warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"),
+				setting);
+
+	return ret;
 }
 
 static int parse_refmap_arg(const struct option *opt, const char *arg, int unset)
@@ -1978,16 +1996,7 @@ static int do_fetch(struct transport *transport,
 		if (transport->remote->fetch.nr) {
 			refspec_ref_prefixes(&transport->remote->fetch,
 					     &transport_ls_refs_options.ref_prefixes);
-			/*
-			 * See remote.c's handling of remote.<name>.followRemoteHEAD
-			 * for the analogous, still-unresolved case.
-			 */
-			if (transport->remote->follow_remote_head)
-				follow_remote_head = transport->remote->follow_remote_head;
-			else if (config->follow_remote_head_seen)
-				follow_remote_head = get_follow_remote_head(config->follow_remote_head_raw);
-			else
-				follow_remote_head = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
+			follow_remote_head = get_follow_remote_head(transport, config);
 		}
 		if (branch && branch_has_merge_config(branch) &&
 		    !strcmp(branch->remote_name, transport->remote->name)) {
-- 
2.98.0.rc0.260.g8fecd35053

