Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.216.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243938;
	b=D4ZQadlSyUya2/iIdEtTJhbjqPu5sCw87ozNYqP0NOYOq0/UhUieBjH4OF+8XJIpOoIq
	 KKDuWOCcXaCNzGkiOe9XZ6iJgUY2Vq5GTczMvxJ8g5edmX6cuKChvYMHUv9VHbVyvtfQw
	 vGaDwwDXgqY79vy+DIOZ1t82vnmqRyn4C6AI27VB+dNxoAqtCw8MpGh2Tp+eSAhmya8QA
	 rRsaBjyrkjEZGQPC1zXY31NGuXFX1Cle3GW1+h3u8C9neDqzGkF+/vR0aput7c4/Ip/0s
	 C66DnI2INHzwVdR62fqjOl/EW7yKMH4Pnx3RogvySjM1YQp96HIeLYngBxPhjKceLbw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243938;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=03agJdlFH7Xb1isndOSaqXoqY5X58rg2iWw7+eXmtu8=;
	b=Xrmq04pWP7T7iB3SwY5Pq9lOU4pQQ+7mbkiYT6I90OKgZG1Sct8dwFk5oK9DerbQZ/xu
	 NRpr3IH3ZLRFygEWx2vXp7+ZNICkU5QZEx4n2xxnhXZUbCGlCDl8VuF5M1omWYBGnrIpJ
	 DsVyWF/gLVU9nm1ILdbT4vJLK6LenPgOY1xxG9klAeP/ZLx3i4E8OZc9TNMacCz+ybhDG
	 glYN3APNiuQfjvvl4pHUIXMmfZGGDejN+4J5JmLy9Jtz4nk7+/VWcr4BHAF3ot8KzFzaA
	 CtLKw4gznceY+OujJ1UqaTJeBieJFI51bOivRh9PwRi8uOSte56E8dBAIZrYCPAmNwg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPPPgEvr;
	arc=none smtp.remote-ip=209.85.216.50
Received: from mail-pj1-f50.google.com (mail-pj1-f50.google.com [209.85.216.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0D9606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:25:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0D9606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=YPPPgEvr
Received: by mail-pj1-f50.google.com with SMTP id 98e67ed59e1d1-3b564fe29cfso1491601a91.3
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:25:37 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243937; x=1797848737; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=03agJdlFH7Xb1isndOSaqXoqY5X58rg2iWw7+eXmtu8=;
        b=YPPPgEvr/4+tP6lbpRdOVDHRigdZXzBSYQ+6lBnO16Rei7sCyZHwRhy5s5IwOis3IZ
         B/ZnT8Nm6zPdN285veaL3yvao6UKAurHgMeEVDYHuUnd6f8yf8xrwchWeiuQcSxD/33S
         mMFNWGe9xTczj4G5bDBZtHv1mF9TP5cKfekRBatP+wAdQMjN51/cVe1UWmRNavKD37ne
         m4wB+1ULCZE89jE5z2nWrfXMh/5T4Nouo0mZaaKDnLcIQqoXBhevq6lL0H454syqQoAY
         vUewOpG3whe9L9wVMLm66Lw6pBdvxvK6bw7KluzlBJvkx6Gzc1SJIJPAGQNfTwSvf39u
         LNnA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243937; x=1797848737;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=03agJdlFH7Xb1isndOSaqXoqY5X58rg2iWw7+eXmtu8=;
        b=VJNe23xy3ig+O3LLiY5o/eVgdxeQIz3MKVSL0S1w6bWjuyfpYC5KUS6EZY7FyHn2CI
         1EPhDI3N5ZAlZSzTwHGZ+Nu4PfM/UCv0ExQQ0BV0A+jGVwZrdY6od0k/8Vd7kg3AIKB5
         V61Awr/6AfmLtYe/xoM4NahrvNF2xRcMtPozIaV1qZYAfQDFqJuxDe3ZkIndghfmK5dX
         sUH3YTf0wF8qxRvsi0wuu0nQHe9h3L2e9dkcd9QIYVOC/NlIUaxaxeuioPJq9I61N+dW
         3t0cFnfomu5bvjfa0cl34b0vKt0JkgZ0iz90ZYiwuiPgzO6OLunvxFA/soS+4VfcijC+
         5mGw==
X-Gm-Message-State: AB4q+uGuBul6BUqzqXNPXGPUSdBRg9JbEb4HP6luG8fDLGG7fiP5lGCh
	Ir1RO1Lu7YLW29skY/nEhZG7b+zj7bANDi+y38ZrUsHZWtGYwXwbUTMi2VhG9YQt
X-Gm-Gg: AZFdTZen1koxnB5Hh2JDkgqCidgv0F9uRxQ96zBl64YgGOrKDJpBoTYXfd9Zzfhf9nc
	jHqRucn9oznBApsMA6XdoROEfjs9cnuEAncr1bWQlPupqY4Kxlc/dX8YqSYyZytUD/Pzx3viUs6
	A2l+a63uUIVCzS0SwOqX76FMKVkkeuWSWd4jZDip0MduNbSOZy9sMMd8HXZTRUCVx6uEh6uV4cZ
	AGOhIArbN/YjCEMbvJz1Asmgp95YwP0kWWgTZkgPTBXFHL+qX737X8yPnDfj7YTQU1d6uBcNixJ
	flzjFsh1L4XfSsf9MDwgqqnDILra3yxvTs5yqqnqYh5q4JGuNybwuPXCC0YU1Ykd2sb5IMLN0/3
	z/9TCLwvTL44jq9GOZlcLLgEyaUQSqoTuhx7gHDIfN1LtE3atSeOl55prSiIOf8y+CZCkyDY/+c
	Wl/oBIM6vI1K7pl8cN6xfQp6SyEQi3f9G2lfX+fh+0RCxcVoL1gngdZLrWQQAJdful6hlQaQQC2
	w2aw6x07gnAbPsE0QOLUBZDdlKEP700MQzyTlkNYjt3D4X4woWfDOP7AEc5JerjDDS/ibOz24LS
	c9JYIwWyztS3stXqJb3E4EzHadumfkaC
X-Received: by 2002:a17:90b:3fcf:b0:3b8:adaf:261f with SMTP id 98e67ed59e1d1-3b8e9d2d277mr4315945a91.2.1797243937020;
        Mon, 14 Dec 2026 02:25:37 -0800 (PST)
Received: from [127.0.0.1] ([52.190.141.33])
        by smtp.gmail.com with ESMTPSA id 98e67ed59e1d1-3b8bf34407csm16784548a91.4.2026.12.14.02.25.35
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:25:36 -0800 (PST)
Message-Id: <7466346f53b3f12095b8bb5f41a3fdff14e754f1.1797243932.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:25:30 +0000
Subject: [PATCH 2/4] submodule: extract get_gitmodules_section_for_path()
 helper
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
Cc: Alessio Attilio <attilio.alessio@protonmail.com>,
    Alessio Attilio <attilio.alessio@protonmail.com>

From: Alessio Attilio <attilio.alessio@protonmail.com>

Extract the unmerged check, submodule path lookup, and
"submodule.<name>" section formatting from remove_path_from_gitmodules()
into a get_gitmodules_section_for_path() helper.

This prepares for removing a submodule section from the staged
.gitmodules blob in the index without duplicating the lookup logic.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 submodule.c | 30 ++++++++++++++++++++----------
 1 file changed, 20 insertions(+), 10 deletions(-)

diff --git a/submodule.c b/submodule.c
index a74d1925aa..6feb42cbb6 100644
--- a/submodule.c
+++ b/submodule.c
@@ -138,6 +138,24 @@ int update_path_in_gitmodules(const char *oldpath, const char *newpath)
 	return ret;
 }
 
+static int get_gitmodules_section_for_path(struct index_state *istate,
+					 const char *path,
+					 struct strbuf *sect)
+{
+	const struct submodule *submodule;
+
+	if (is_gitmodules_unmerged(istate))
+		die(_("Cannot change unmerged .gitmodules, resolve merge conflicts first"));
+
+	submodule = submodule_from_path(the_repository, null_oid(the_hash_algo), path);
+	if (!submodule || !submodule->name) {
+		warning(_("Could not find section in .gitmodules where path=%s"), path);
+		return -1;
+	}
+	strbuf_addf(sect, "submodule.%s", submodule->name);
+	return 0;
+}
+
 /*
  * Try to remove the "submodule.<name>" section from .gitmodules where the given
  * path is configured. Return 0 only if a .gitmodules file was found, a section
@@ -146,21 +164,13 @@ int update_path_in_gitmodules(const char *oldpath, const char *newpath)
 int remove_path_from_gitmodules(const char *path)
 {
 	struct strbuf sect = STRBUF_INIT;
-	const struct submodule *submodule;
 
 	if (!file_exists(GITMODULES_FILE)) /* Do nothing without .gitmodules */
 		return -1;
 
-	if (is_gitmodules_unmerged(the_repository->index))
-		die(_("Cannot change unmerged .gitmodules, resolve merge conflicts first"));
-
-	submodule = submodule_from_path(the_repository, null_oid(the_hash_algo), path);
-	if (!submodule || !submodule->name) {
-		warning(_("Could not find section in .gitmodules where path=%s"), path);
+	if (get_gitmodules_section_for_path(the_repository->index, path, &sect) < 0)
 		return -1;
-	}
-	strbuf_addstr(&sect, "submodule.");
-	strbuf_addstr(&sect, submodule->name);
+
 	if (repo_config_rename_section_in_file(the_repository, GITMODULES_FILE, sect.buf, NULL) < 0) {
 		/* Maybe the user already did that, don't error out here */
 		warning(_("Could not remove .gitmodules entry for %s"), path);
-- 
gitgitgadget

