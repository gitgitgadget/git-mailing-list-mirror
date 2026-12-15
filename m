Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797355029;
	b=O3ep7ZGm7ZjrbEt96zr0AXcl+Xovt2C31+KQgpNUs9E6KAZGZJe2sZxwaOtLNVuxHZtm
	 79c5gxd9Xw3C/FXS/Hb5TOU2oclPnS74htXKOPbuEaWXUsPRwQF1qPpqlFJX4RMRAd1DU
	 qXW+0AMqPY3oe+XBthzdza6TgADfB82S55Ran5f1m4ST7Kai0SsmEpHhUkaPbGMBg5g8W
	 0uDwWa7d2GEV0H6hufG4PyhX8xmRHj2mKCqDhvWMP48HzU1JKMd0a75Ps2MwaAEzzPBu1
	 qMqyZ6ItUKpQZWKKzmrBUmsyviVV7o6cRXMgAQAD3p4oc155DNnvPrL+Vii0m8xqqfQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797355029;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=vtMy4dQUTztnS9AuMBn8trdhb8WHuji5gLRGLj2JBro=;
	b=lpQxyrxWsIjO03RCCftLKnIAIrEAAfCTPbsjosk0XXkhL3IO3FHt/AQk66/+2EbUHJJ2
	 ATHqs7euPe6H9KalrZM12/gP1MYFtZNInFLnK+lCd650dSR4hLJ1RX7QLPBQSDKvUE9+m
	 fKQaB+CCnWl+hr5OK6XOAu/oqTAUv+K58+o4foDld5a68zy3v+gna2G9ZvFT1/0nJ7arf
	 p8wp3oU2vZtqDcrq10k5Mh6KJW2ufbEYvrRH4uuCaAgkrVA5G4l/Q1dMqlx4xkfjzFYpP
	 iNMN4ZyLTYlxdmRov5oOQ2iP+m5igd9h9yuZuUW4FAFth2Kvpv2EJAMPhnS7TzXguCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMSf49Bt;
	arc=none smtp.remote-ip=209.85.160.52
Received: from mail-oa1-f52.google.com (mail-oa1-f52.google.com [209.85.160.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6DCA6606A33F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 17:17:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6DCA6606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=mMSf49Bt
Received: by mail-oa1-f52.google.com with SMTP id 586e51a60fabf-4bd734cf350so654579fac.1
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 09:17:09 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797355028; x=1797959828; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=vtMy4dQUTztnS9AuMBn8trdhb8WHuji5gLRGLj2JBro=;
        b=mMSf49BteWzb1pUug4+HO3Wv0ITE2c+U9qeU9Eh2v/ZAzLE188qB/tn2aXVmf3BJTv
         SVubhV2FxH4GpcLXNw9kGKelpRaVqsdp8GNKjTSTURcavWhXovWYtC58xgE8LVs3OFaw
         k8I6Q1u4DMl1pMBBLIbhL3lToQo5YaF1XHlw3HW8g87Zs0P930DAG/OISK/fCzxFIA/n
         fWs2eYgBqzewOje2FKg9Xx8LHEfX5UJ/SDutKV69XiP+HYVg94tvXD1PTmTvCn+7zDDz
         yLvc998LaeipAgLL68mGRWlyuUADRSym60pojMIx31DM4Lbe6DslGdSvOJFM0UvDPwh1
         +o0w==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797355028; x=1797959828;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=vtMy4dQUTztnS9AuMBn8trdhb8WHuji5gLRGLj2JBro=;
        b=I5FpIiknnY0D6XgCj2+g/GeZH1JywSorfj4d1SMKd2x/cHTIRKCq3xKZOe0l+TPJUQ
         F+xS5yVuXaI217fSQ6O2sHEYON7jjtGuiIeIpR8H50HvgfuLlYq4L3zX10V/sDsn2deG
         qVXJ1thaa25wTQXJzRNrVufUOO+X8bzr69wUZ70OxuqAuVFALanxg7vhMhMdVhucmmya
         cgYDfD5pTxe2rjGRmf1avO/EYZlI9gFEUiIzLXGg7FSh49AzTFmejLbiMzAnDBj2Cs//
         UsjeMrc1ZSdkqx4n5wxkzZslfdN2uPNc2yKlDYT/rzSYU7joZrpViAsqKld4RWnwrTrn
         hqdw==
X-Gm-Message-State: AB4q+uElm8aZ5rs24VHn/LCCcpBUgRAH8qPlZHfWziEXL4tTzOSLl5r1
	K3Rlg05Df/ugejiJhnvq/onTFh8zsKB2Ue9SIdDEyXycJpkWp81ksVMJJdlSekcX
X-Gm-Gg: AZFdTZeeQAuGYjZ5IW6VZGDlJOmVXZlN2hiXMzUPyBXnMc7Q6IbdhJ6eQ9Df7CUqISg
	Z197iT4iEJo5k4OdL0IUAGiHsTY5M9l+qYoawstv7QxzTij7j1uxxcnQ0+vcC3peGshNpkr/btQ
	ToAJpfTAnNeWd/kabwYucYwgKR/lhyLt0tBNVyTAGeFWjTVvLkFZrtixZ9tbg2N99onEOl7P1JG
	eRlAG1Ztj1DTBzfgOjHMsdOIIvThQnk+1UzWvJJxzkQZAUMFh7X7un7rD09hmJQRC49alXZB9VB
	D+EN0iguPUsm5YkVI+SU3G4MsnMyaAd8e1f0dGHJfiSjF9OHXA/4STY1xR2QP1CEpGRtPp2qGOl
	CHDMcR6Yz8D3+Q4YuVmMFM9wlbialXMx9qKwnG164JxvJBeZukdVDXS7QQ+IPfkjmD9dQ8tq7mo
	4DmvCuymnekXSOdVG3iCeOrbSOnnnDX7BETHWacsmIA2odbqQvkAZf5Ct+c1uNA3RAb1+sYKhM0
	/RizyURwluVER0XB/NsXrlHxpIvoAkfKC5Soes2opjVwJimBY8hyqjaIAVgtEv8TcT7J5iyIGbm
	zplWhRKrEIoUTKFTlsyiO23EXkj17g==
X-Received: by 2002:a05:6870:6c07:b0:471:3325:80ca with SMTP id 586e51a60fabf-508bd784904mr244166fac.5.1797355028163;
        Tue, 15 Dec 2026 09:17:08 -0800 (PST)
Received: from [127.0.0.1] ([20.83.39.98])
        by smtp.gmail.com with ESMTPSA id 586e51a60fabf-506bca08b7asm2056230fac.15.2026.12.15.09.17.07
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 09:17:07 -0800 (PST)
Message-Id: <13051ed48acd257bbce6f2286f07581a61b30bdd.1797355022.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 15 Dec 2026 17:17:00 +0000
Subject: [PATCH v2 2/4] config: add git_config_remove_section_in_mem()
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
Cc: Ben Knoble <ben.knoble@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Add a helper that removes every occurrence of a section from config
contents held in a memory buffer, mirroring the section-removal half
of repo_config_rename_section_in_file() without writing a temporary
file.

Lines outside of the removed sections are copied verbatim, so comments
and the rest of the formatting are preserved.

This will be used to rewrite the '.gitmodules' blob staged in the
index.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 config.c | 61 ++++++++++++++++++++++++++++++++++++++++++++++++++++++++
 config.h | 10 ++++++++++
 2 files changed, 71 insertions(+)

diff --git a/config.c b/config.c
index 275e709f06..e9c509bdd7 100644
--- a/config.c
+++ b/config.c
@@ -3623,6 +3623,67 @@ int repo_config_copy_section(struct repository *r, const char *old_name, const c
 	return repo_config_copy_section_in_file(r, NULL, old_name, new_name);
 }
 
+/*
+ * Remove every occurrence of the section `old_name` from the config
+ * held in the `buf`/`len` memory buffer and write the result to `out`.
+ * The input is left untouched, and is not modified otherwise: lines
+ * outside of the removed sections are copied verbatim, including
+ * comments and formatting.
+ *
+ * `old_name` follows the same rules as the name arguments of
+ * repo_config_rename_section() and friends.
+ *
+ * Returns the number of sections that were removed, or a negative
+ * value on error.
+ */
+int git_config_remove_section_in_mem(const char *old_name,
+				     const char *buf, size_t len,
+				     struct strbuf *out)
+{
+	const char *pos = buf, *end = buf + len;
+	struct strbuf line = STRBUF_INIT;
+	int ret = 0;
+	int remove = 0;
+
+	if (!section_name_is_ok(old_name))
+		return error(_("invalid section name: %s"), old_name);
+
+	while (pos < end) {
+		const char *nl = memchr(pos, '\n', end - pos);
+		size_t content_len = nl ? (size_t)(nl - pos) : (size_t)(end - pos);
+		size_t line_len = content_len + (nl ? 1 : 0);
+
+		strbuf_reset(&line);
+		strbuf_add(&line, pos, content_len);
+
+		if (line.len) {
+			size_t i = 0;
+			while (i < line.len && isspace((unsigned char)line.buf[i]))
+				i++;
+			if (line.buf[i] == '[') {
+				if (section_name_match(line.buf + i, old_name)) {
+					remove = 1;
+					ret++;
+					pos += line_len;
+					continue;
+				}
+				remove = 0;
+			}
+		}
+
+		if (!remove) {
+			strbuf_add(out, line.buf, line.len);
+			if (nl)
+				strbuf_addch(out, '\n');
+		}
+
+		pos += line_len;
+	}
+
+	strbuf_release(&line);
+	return ret;
+}
+
 /*
  * Call this to report error for your variable that should not
  * get a boolean value (i.e. "[my] var" means "true").
diff --git a/config.h b/config.h
index b048f63571..6f5581b212 100644
--- a/config.h
+++ b/config.h
@@ -423,6 +423,16 @@ int repo_config_rename_section(struct repository *, const char *, const char *);
 int repo_config_rename_section_in_file(struct repository *, const char *, const char *, const char *);
 int repo_config_copy_section(struct repository *, const char *, const char *);
 int repo_config_copy_section_in_file(struct repository *, const char *, const char *, const char *);
+
+/**
+ * Remove every occurrence of the section `old_name` from the config held
+ * in the `buf`/`len` memory buffer and write the result to `out`, leaving
+ * the rest of the contents untouched. Returns the number of sections
+ * removed, or a negative value on error.
+ */
+int git_config_remove_section_in_mem(const char *old_name,
+				     const char *buf, size_t len,
+				     struct strbuf *out);
 int git_config_system(void);
 int config_error_nonbool(const char *);
 #if defined(__GNUC__)
-- 
gitgitgadget

