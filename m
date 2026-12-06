Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.172
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796587253;
	b=IXfnbmEuRZykFr7WtvLiz3lyHgY1iwvJSAj797z2OncIyCpzICUqyqHX1KXO+0sha9Tb
	 xf/sjatHl+QbSAIWKSsSIFr40Xd/9J8VU1aLBwuAtPP6A28wOLeFaCc4J5mie/OoONhvO
	 KFyVHb+Mp1ab4P9vil4+LqZvZ7Vrpn+B9LwcafuXVHMAtbYOdj9Xh22G1ykFzeXhwbpcY
	 J+W68RREReSHGpVC+aEs7dR+MJ9w08ywvjuq2jIU6pootZO7PVmDoEHtfpBS+wlIsrkPF
	 uv6xvxQmvxSdkybykaw3N2hwqezsZzn0BdY1W3qDQZuQqwp7u9aJevZ2YM2nQV7kQwQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796587253;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=5DgKhwBPDWROhzraz3bQdmuHOxm4smHapXu9daHc+lQ=;
	b=B4ll4IEIEYv339MUuqbFLr2N0DpqLMgLCIhq4t+d5sivwu+MmJyKKhrjozHAGdvJDUGP
	 suRMr5z/nX4aFF/eElQdjF0oW5dlM0esb1Ne5OIg3ie8Us40HIgUYGe1oslrarkN/3M2p
	 gsutcvR0pXJrQRwZYNTHLlfqH/nyeDPSWie2SKO082VGZngtd+XcNdM3x0tWB6RNnb3IS
	 l7qe9PqmtlYyqFz7D7hsfkDQ02djtQXY1L+6Y9yFyIr5aKCg7RDzDDvi9aAWZ2MH33C4C
	 3fI2cVuZQn9c64rLa1cal8AAv4ZajrMpoVUyyI1HC9le9SdphW/Pl6nZxEOpD3YCd0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ul6rz+2A;
	arc=none smtp.remote-ip=74.125.82.172
Received: from mail-dy1-f172.google.com (mail-dy1-f172.google.com [74.125.82.172])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 522A8606A31F
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 20:00:53 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 522A8606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ul6rz+2A
Received: by mail-dy1-f172.google.com with SMTP id 5a478bee46e88-38699cf08dfso3961718eec.1
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 12:00:53 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796587252; x=1797192052; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=5DgKhwBPDWROhzraz3bQdmuHOxm4smHapXu9daHc+lQ=;
        b=ul6rz+2AjGHeWZRZ59FdA9bQRBjd3tK9GXrhci7Cfk+oPEugr0A79mnYHgHxjrAPT4
         rj2FtXXb0UQn+Kmn9H171ohRupJkAQ41XqJEveRMe9JIowqLmyEeVq3SpjvUtjARF+mV
         q2GvXDtgkTCAdH6Ifr/CFF6Sk1j7q3XumgVLTJsvysTPqa22qqq7JlyuxX3d9o8egFWa
         HjfFOXNYje4JUIYoD6+ggFEz3AM4wYfcSSQcDKBgEpDffsCMTwhkHGdYb1NVHacuiu0s
         04mP/eS3Pl1vxb42jg8o5r5OS2B7+qtUuT5pYI6EwKu+/U/la38TnlOex05VpLF+SS4L
         vJTA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796587252; x=1797192052;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=5DgKhwBPDWROhzraz3bQdmuHOxm4smHapXu9daHc+lQ=;
        b=2rzcKCYy93ZUcVFVpvmpF2XbeHAEECWt/c+0/sLEdi7i4rxhm6rfHGdnCFtwyAktVW
         R8gXIc5OErcsCJGbl6I1mEZbB7l2rthrcNoI1LBOYZlSj5evwdqENHtvYHa6qcerWkWW
         p1hWmi53zYTYEUjnvCXMHn+h6ORR02MiQ7Cnkh+1D3t8JJkfR+tjnrKP+TD+TSjyr/E+
         Qsbnjmxo3lh/+Krx7xGiF0w/GGv6tVEno2PN5Xgv8pD3BSqH2CJZMhjMlgwqz8YDJ5ZU
         DZzm6Db3LLoV8c6ADQOMNgR2sWL4+/XMyTTUUwb79GZvNJvYl89fz4fxBJO/vdRZHTWH
         km1w==
X-Gm-Message-State: AB4q+uHNBDNQtOGw8z9QHAxsx874iDq+pmgzp3N4M7NI3fcu6p9hCicc
	aGRlFyiLeVzqz9Z5l7DHix6kIzYmoOW9Ww9bC0w5hPSAxZZ510YR18dkfy3/Tg==
X-Gm-Gg: AZFdTZe83ZD5ft+0n4k+17VqE19RqqZPQnn6hrcnpKYO4KYBwLHbWJ5G0jRepdDE9pO
	4rCYYP37lMidFwAElSxOUixCmbhRmb331AkMi+uwPq/ypy1qqDy1PG6qXIC8xkHasuCRvfH3pFm
	PYCyUzClRbkH/x8TRSEed9GwGDvp4msdohp0NzLIegBEWjJJNpFDtaSyGc3SU42xipsDkXbtcMU
	dkrgcPaX5EH7DM1V+ZXZgkUnZP8b1fk9ew6cxp3a7dECUKU9DgiFHcnklToZD/qBXMnoRgK/v4O
	GA6OMGGaefBh/4vSMz0hEeqKfkP3judZUqcAfBk1ekqkbsbnj6fmDYX8nzogc5jSt0HXwJN2B+r
	v4kLQA7OyvV3o+p8HDOOT5WPmi6QeruHT9HBBuPyDKEyXP3GGMcEJIdkBGfDW+gf+o2Esrs25yn
	z4JHn2JM/jifLsnjCygFC+XBS1rjTHF4LO1EKnVVeW+44Yo5Ny+Vzg0xyJeJ/ZzVo0dYkuir8eR
	PKOdEUbT8J5fpy/dPczgk8VJSsse0FVc2wMS6MmKv9Yy4ZKObH28q+0N8NQ98B4+RASS4PTcBOH
	Jox1iZ2dKwPvgMgTYVBdu/FFGxb6UyjWqkdzcCmoAOhPSHTtw4YJdMnp3Gdf67tZ10hwqmh5fhG
	sxDInCx9/KJKYp2pv0eBULA==
X-Received: by 2002:a05:7300:e5c2:b0:386:5adb:ac29 with SMTP id 5a478bee46e88-387520ebd0fmr8296668eec.7.1796587252150;
        Sun, 06 Dec 2026 12:00:52 -0800 (PST)
Received: from localhost.localdomain ([223.190.80.135])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521c102esm34858078eec.13.2026.12.06.12.00.50
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Sun, 06 Dec 2026 12:00:51 -0800 (PST)
From: Aniket Gupta <aniketgupta3001@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Derrick Stolee <stolee@gmail.com>,
	Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v7 1/3] remote: add relative_url_gently()
Date: Mon,  7 Dec 2026 01:30:42 +0530
Message-ID: <20261206200044.98397-2-aniketgupta3001@gmail.com>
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

relative_url() calls die() when there are more "../" components in the
URL than the base URL can absorb. A caller that would rather carry on
has no way to do so.

Add relative_url_gently(), which returns NULL and adds the reason to a
strbuf instead of dying. relative_url() is now a thin wrapper around
it that continues to die, so existing callers behave the same.

Signed-off-by: Aniket Gupta <aniketgupta3001@gmail.com>
---
 remote.c | 34 ++++++++++++++++++++++++++++------
 remote.h |  8 ++++++++
 2 files changed, 36 insertions(+), 6 deletions(-)

diff --git a/remote.c b/remote.c
index 2b7d26b844..3bca10364e 100644
--- a/remote.c
+++ b/remote.c
@@ -3108,7 +3108,8 @@ void remote_state_clear(struct remote_state *remote_state)
 }
 
 /*
- * Returns 1 if it was the last chop before ':'.
+ * Returns 1 if it was the last chop before ':', or -1 if there is
+ * nothing left to chop.
  */
 static int chop_last_dir(char **remoteurl, int is_relative)
 {
@@ -3125,16 +3126,15 @@ static int chop_last_dir(char **remoteurl, int is_relative)
 	}
 
 	if (is_relative || !strcmp(".", *remoteurl))
-		die(_("cannot strip one component off url '%s'"),
-			*remoteurl);
+		return -1;
 
 	free(*remoteurl);
 	*remoteurl = xstrdup(".");
 	return 0;
 }
 
-char *relative_url(const char *remote_url, const char *url,
-		   const char *up_path)
+char *relative_url_gently(const char *remote_url, const char *url,
+			  const char *up_path, struct strbuf *err)
 {
 	int is_relative = 0;
 	int colonsep = 0;
@@ -3176,8 +3176,19 @@ char *relative_url(const char *remote_url, const char *url,
 	 */
 	while (*url) {
 		if (starts_with_dot_dot_slash_native(url)) {
+			int chopped;
+
 			url += 3;
-			colonsep |= chop_last_dir(&remoteurl, is_relative);
+			chopped = chop_last_dir(&remoteurl, is_relative);
+			if (chopped < 0) {
+				strbuf_addf(err,
+					    _("cannot strip one component off url '%s'"),
+					    remoteurl);
+				free(remoteurl);
+				strbuf_release(&sb);
+				return NULL;
+			}
+			colonsep |= chopped;
 		} else if (starts_with_dot_slash_native(url))
 			url += 2;
 		else
@@ -3205,6 +3216,17 @@ char *relative_url(const char *remote_url, const char *url,
 	return strbuf_detach(&sb, NULL);
 }
 
+char *relative_url(const char *remote_url, const char *url,
+		   const char *up_path)
+{
+	struct strbuf err = STRBUF_INIT;
+	char *out = relative_url_gently(remote_url, url, up_path, &err);
+
+	if (!out)
+		die("%s", err.buf);
+	return out;
+}
+
 int valid_remote_name(const char *name)
 {
 	int result;
diff --git a/remote.h b/remote.h
index cca02033b9..940474fa71 100644
--- a/remote.h
+++ b/remote.h
@@ -478,6 +478,14 @@ void apply_push_cas(struct push_cas_option *, struct remote *, struct ref *);
 char *relative_url(const char *remote_url, const char *url,
 		   const char *up_path);
 
+/*
+ * Like relative_url(), but if `url` cannot be resolved against
+ * `remote_url`, return NULL and add the reason to `err` instead of
+ * dying. `err` must not be NULL.
+ */
+char *relative_url_gently(const char *remote_url, const char *url,
+			  const char *up_path, struct strbuf *err);
+
 int valid_remote_name(const char *name);
 
 #endif
-- 
2.54.0 (Apple Git-157)

