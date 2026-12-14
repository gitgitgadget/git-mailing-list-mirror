Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797244416;
	b=Tjk1fta6GHBoHP/lR+XzfQacG4vsFfgcdF13GSL2UpfZQC0csWIlJn5/JlL9ngk9vPYZ
	 xQbrTMo1dJd4fzcgGA2riCGiGkPUl32Org4Ml6VcRafpc4UqY4pqO0KpGvw1NuprQUgrm
	 BF9om6Nk99UXWZP6TXSDVrSKZWvVtiHAre8kZrHRHzx6+dTexYZRj9HkpvFLC9nnymNiW
	 5mKKazUce6EjqCAogY2J0pCovGR5ajzYf/YXY4+dbtBDBZrAkKnMvIiTMqcV+DlYv5CRW
	 VoaXEGXa8oIV8bF8CGKVQSbziUMy6hp7bXIPata27I0zNy6A66RccwW9dgMVomWhHhQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797244416;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=lm3ZBS5lnusVS9ArQJfVEUNuM+MpsODAyEM6igOL5Ro=;
	b=PMhlWkxrx0OkfC26ZWJOW14/HVHgkFJ00EkIuHjJ4Semiw7/IxKcMBoihGqYpKmNFDiT
	 SAXDF1MR+B0ZR00nQLDLchtBjFkSeMDtpsBsynI3w8o7l6sJNvZZABoNrRHxzq5ReuQRo
	 KtpeXCmjjbcSgquo7NTCJ4V8EATa2pNQgeOQiTPFaFFfy+xxajC9KuSyLfJqijBQNQpKg
	 z0HYzH9ujob0o95cl5BnQUkOnyVrCFbSj8CF/0ar/eSmBWQ/BFp+f0LQ0S5jT1qCzgaLW
	 J4zvhtOZ9HDnrznAEXTQsnNN/BPibk25Vq0GVEDCA7rwX62Peq4+PPAzM7c7PsfNb2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R09DDSlQ;
	arc=none smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 93202606A338
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:33:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 93202606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R09DDSlQ
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1a2761c69fbso5521071c88.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:33:36 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797244416; x=1797849216; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=lm3ZBS5lnusVS9ArQJfVEUNuM+MpsODAyEM6igOL5Ro=;
        b=R09DDSlQddjGyMUUJRfG1Fo0jzMMSCt4Jvv1RmRXXmxq5v8BLdo0nrmgTZPHShxo1G
         6aCwOBZnMTVW7JhnU01APCiD0iTDnspxag4iJMfHClO+x4+mbd7tyFqlXzU8PzcE+lru
         9bAosuHG/EPtzQaJewB4NCH7lWm1V9zxgnChdyVUJmQFdTSvwnT2oMfgfM2kyp5hNyhi
         iOO382wrBP2xsV5ujfPo/f60RhweRLNCdOdV38h+MCIMj5KwPTxKJAUtTg4p17EkOagt
         DkVKHy5oaYlR6tr6HOS6I4PT3I/n2TgLFCzvGV97dYRF2K9ULw1G15YcDOShjPnp8xy+
         XwJg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797244416; x=1797849216;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=lm3ZBS5lnusVS9ArQJfVEUNuM+MpsODAyEM6igOL5Ro=;
        b=fENm/pyfIiPie8R2fa0butoX9EdtRtXeFTtrjXlLnYfbWD4936SCXhN9tjaelenGQN
         X4vQAhbQVaBMy4C8SUBVIWw1ZRglj1ThiM7IWcDoEKbTcAjPcDcWev9tUQCQ5kgw54tU
         Xad2xWdRnFO2MJlCkH3IqNfkZEgpYBHcQj7xWJRewj2oY/ghTUapghd+Q6qFyXiDsrsb
         LK5nBjPQqNSYlvb0CNtyRC/6i9NNTmYhOhvd0IQarebzj0EAjMMxx8aXNFryqWhjxPEN
         nS5pUTk9or3R3G6C3StaUL36Wd8jP/KUJ4CboQXHsrsjFmj9Vna5n+E4j0mWYez/rOES
         nTCw==
X-Gm-Message-State: APuU4Z+xayWxf3docUv8OuwkeDTjte+MuX4I6oPC5JF53ynGfgUDI4M2
	aSfymVS8bNjJDjeW5T8+NYCOR6poJZJGguVlcByz8dBbj/NkXJtGPzG0cP8utw==
X-Gm-Gg: AZFdTZfja9G8NmFhhvLSZKvz5gCSSJJ77b/cVB2BBVCIrQIuDJ3r3MMQvUzQE1YJUfo
	Uweu/Ho3mcpXzjuJhLHmdCVbwh7u+Grqn2pkn0vVfibMiSgmHPHC9nExIBB1QhPOxXLwmySzex+
	lkSCOhNWw8bR1pysjoDbo6vc46Sb2wUFWxRm7H9WSWjF4eUdLaphA63l1MZBm5K5cYnkORPI8Rn
	SgqfaweWuvQ9ECf3asgY4Vdd/i3vZYA41ZgsGwNbA8C+Zyzwid11gTZ+Bag3yRYFWwwH9IZ1dmD
	XyHfyvxns7tZoHWp/2LmvhrxMplkJDkWUU51ZOEVgMKHWoRibnT0zb4xM7/LoefcUbMLntUe9+H
	GcpaUgWNRLIMBTWTWh0w+HkaMfM7wNfYcCd+pqSsWN+GaHuXPYYeEW1IgJFuE0UZ3NIzYPsx0g6
	Xs6771gPt4Ue46R59eFzi5dAOfIo7zze3/+pN86eIEwwEMFJ7uZIYNDnswI2s6xlLHjXTMeTIBm
	TX2jyG5HGX/JpCQlPC3U0C8lSA90t0uqiP2PsyNIPvdoZUbTqK1f5HuOxbzNlYir9NkJEwIQu/s
	8xRKkx2lpn+djO/0C7VqgJn0Mm2g9VNh28eirsfc7PuMTrpGBigd
X-Received: by 2002:a05:701a:6999:20b0:1b2:48db:23dd with SMTP id a92af1059eb24-1b621baeef3mr5326808c88.16.1797244415506;
        Mon, 14 Dec 2026 02:33:35 -0800 (PST)
Received: from [127.0.0.1] ([52.157.33.41])
        by smtp.gmail.com with ESMTPSA id a92af1059eb24-1b622149410sm20960198c88.10.2026.12.14.02.33.34
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:33:35 -0800 (PST)
Message-Id: <ceb84834f55a11532a52fd4387ccda5f06a05894.1797244413.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
References: <pull.2523.git.git.1797244412.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:33:30 +0000
Subject: [PATCH 1/3] grep: keep name_base_len as size_t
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
Cc: Kristofer Karlsson <krka@spotify.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Elia Pinto <gitter.spiros@gmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

In grep_tree() and grep_cache(), name_base_len holds the length of
repo->submodule_prefix (a strbuf length) and is later passed to
strbuf_setlen(&name, name_base_len).

Because grep_submodule() initializes submodule_prefix from the
submodule's path in the superproject tree, a submodule nested under a
directory of 2^31 bytes or more would truncate name_base_len to a
negative int and hit BUG("strbuf_setlen() beyond buffer").

Store name_base_len as size_t to match strbuf's length type.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 builtin/grep.c | 4 ++--
 1 file changed, 2 insertions(+), 2 deletions(-)

diff --git a/builtin/grep.c b/builtin/grep.c
index 765438f444..b89e124c02 100644
--- a/builtin/grep.c
+++ b/builtin/grep.c
@@ -537,7 +537,7 @@ static int grep_cache(struct grep_opt *opt,
 	int hit = 0;
 	int nr;
 	struct strbuf name = STRBUF_INIT;
-	int name_base_len = 0;
+	size_t name_base_len = 0;
 	if (repo->submodule_prefix) {
 		name_base_len = strlen(repo->submodule_prefix);
 		strbuf_addstr(&name, repo->submodule_prefix);
@@ -620,7 +620,7 @@ static int grep_tree(struct grep_opt *opt, const struct pathspec *pathspec,
 	struct name_entry entry;
 	size_t old_baselen = base->len;
 	struct strbuf name = STRBUF_INIT;
-	int name_base_len = 0;
+	size_t name_base_len = 0;
 	if (repo->submodule_prefix) {
 		strbuf_addstr(&name, repo->submodule_prefix);
 		name_base_len = name.len;
-- 
gitgitgadget

