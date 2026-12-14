Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797243939;
	b=bGPbLBHz7yLpb+6AZKlNMFQyLQVlAsyHwkD3ZP1mDo3MEdRZkuoyrKk8urtznQjVzIZC
	 pRqxWDm34rxVdjg+/1E1vbAS2WsknWOhS4pjPuuuXysG41OyBLh0RpqjQtzK6HGRc+Ic1
	 Q3nnBWHvYRpdwZ4VVB8hmnnw/RojQNXTsoOdUuBN9YwYNsGrWeY4KdIH7rv2hXnrAOEGg
	 E3O8OxpOYqRqEyw0eu0RwV5U6sjFIOMFDBYmD8ZseERuPPiz/x7e7oTmFqbv/4GwLnfTY
	 oXUCfoDQRgKKjbdE97FEqGf0zfZEg2YJk8Q7Xkpy6re0d4Lbm4ahyyD4rNTLN6L19Gg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=cijge1BfF8609Cc7bV0TlQDzrJtmzW8hFt+2n5GNXsE=;
	b=4KmgseOL4k4T5ZH3jSF9NYfGBmlyg1I+D20TFfc4Z7fhO0cOVcmLjrB8RNTa9PJvcon9
	 eaa9EcTWSfqL40d29USPcB7T08G0Yc7YOf5qhWJ+mkIcMify6UXSFGdrkBiMJbMV/XTMJ
	 yKy5jrLXsz8I/hsPY4oE6LkkjfmpSr7SyiGuf9LN/9HTxk5pz/0edJzWKLkBX66y9ZLlp
	 2FHOF3VovRS9CXUyBgwy6SDGk5XkqQRDjzKvc4UrW+qMso346H51DsS0/xOKGbQ/DtPAh
	 jqOF/blLLi3oOny6elbDzLDzgfT5G4bLWmqZCDVtZjQFecayx9f3Z4HB1TV2srmxMqw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf77gjgW;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 131EC606A32F
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:25:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 131EC606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=Pf77gjgW
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f0213202fdso17472405ad.3
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:25:38 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243938; x=1797848738; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=cijge1BfF8609Cc7bV0TlQDzrJtmzW8hFt+2n5GNXsE=;
        b=Pf77gjgWsVCeMau+s/r3hDtVwCNaR3FhHU8VnoKINPrHQm9ez3w/eCMc+zS2adUoun
         yGBUyX5BuOuhaNIwtlpvmCO08RQ0wlmd6mDGtVRcPsi+B2GqZsaeV6ydv/KQUWYUYzox
         hp28MwOwKoXyjs2bbeRpqynuFODTsaD/5lC5yDPYxEPvSyKZU4D4fKskWarxjGhmGn3Z
         Yxaxuqj5tLuoRM9vN45LiyLicp/rM8j/LCXsTK/okOp3OHx7CMbC40FUFMo29YZ/oHez
         dAN8H3RkzNUcuzE1OqiM2nlIHNzqqVjzt2+HMA162OliHSgm5E2CFyaLWHggopA05WBT
         d1Gg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243938; x=1797848738;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=cijge1BfF8609Cc7bV0TlQDzrJtmzW8hFt+2n5GNXsE=;
        b=PY+ofDpub+M4OKzFdHNQWKxYvKqoGGIiL2tqMzRhUjqN0N3yg66BsiHD0HqX5g2Nj/
         6vCdQBUlOTQoe7lZUviOWxemZjqG5LH9c7v+MBqO8iMKpEg+yLepennC6OoAUE4z6PIe
         dU39exYII6RPAlXrfNix718THG9DgxjKnawnEkr8RydwP639H2IvHEYC7v8o0/0PuZje
         34M8vdiRr9pkhhIIcy3q8sD5QEGGurORNzcpSLU1TZpwRkbXmxBSaRcGz6bCqI75f8m1
         5pRXlpMHgPxRShESFYt9CDf5CVF407sKkkO9gq5DHc1rjWeq/ebRTqNr9iZNTVjxj7nS
         Mx7w==
X-Gm-Message-State: AB4q+uFlXDY7Vo2xLAb9zpGnyCnXkmFqnbzOKWFEELqbtu/dXCAzRTTN
	SuyoQ/CLR5hkiqhyZwV6cMUc7wHTf5OEboy7+2AqSvPM6Y5owQJkx355usNaVpt5
X-Gm-Gg: AZFdTZeJ0O3lApPYA3S1CljRGjepBj0VttjqU9D4jIL12Ry2VByGi9PK4vU+zVmdS6p
	NbGeX31TyN6TxkpHXClGMEy2AdAva4pllY9qWP1kLB9Q6R90WfGWNerHr0OuNkjTbb/6iT0Q85K
	XIke4Zfh/O3ioz8ihjFQo1INSiYGVUUJ/pv8CFPrgeQvkSn2tTVAchJVA/U7/5FIGyXfnX5r3TB
	sB0JQTh2s+POmEv2+hIjBz/yx2ejxOdJ2navuu40o7XXwqTVVBUo/UuZ3K9UKgZ4lh+fQpceEwp
	02NaR/Mcs7hmoBz9LIfO0oOT0b6NHs7JviLRiTejVGpbWv0BFnGgFz4GaSG8IUwN/5IH7F1kUrT
	m2DWim0RChcBD4NwOM1GrOmluGSUqs71sdtILgnqak8RmL3gBkyVCPQH8bY+g4L4B9EUAULlu56
	nKIUuXEP3zPj8JL9MTlY0FjgnBbofzCnz/Tj8nPLEiGdKLspXIBnyLCbX9+jshh+wxD1VnRyAwb
	i5xsZE6Pn7zW95+PAXmba9Pj/hwjCqVPEeBbYBA33scSIATeKJnFR/uCJwhG/PF6I4lP1UduqIK
	6zUldAtKAKxcMcFNaNk6WvmOUIg2E9on
X-Received: by 2002:a17:902:ecc9:b0:2e9:4b65:369f with SMTP id d9443c01a7336-2f49f5a03c6mr52600205ad.34.1797243938302;
        Mon, 14 Dec 2026 02:25:38 -0800 (PST)
Received: from [127.0.0.1] ([52.190.141.33])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f4b307b65fsm39607395ad.20.2026.12.14.02.25.37
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 14 Dec 2026 02:25:37 -0800 (PST)
Message-Id: <cd4c0314a4397a04e5e17cc2190e539600230b8b.1797243932.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
From: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 10:25:31 +0000
Subject: [PATCH 3/4] submodule: add remove_path_from_gitmodules_in_index()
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

remove_path_from_gitmodules() edits .gitmodules directly in the
working tree, which makes it unsuitable for operations like '--cached'
that must leave working tree files alone.

Add remove_path_from_gitmodules_in_index() to read the staged
.gitmodules blob from the index, strip the submodule section in a
temporary file under $GIT_DIR, write the updated blob to the object
database, and update the .gitmodules index entry without touching the
working tree.

Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
---
 submodule.c | 81 +++++++++++++++++++++++++++++++++++++++++++++++++++++
 submodule.h |  2 ++
 2 files changed, 83 insertions(+)

diff --git a/submodule.c b/submodule.c
index 6feb42cbb6..3d36209a8c 100644
--- a/submodule.c
+++ b/submodule.c
@@ -32,7 +32,9 @@
 #include "read-cache-ll.h"
 #include "setup.h"
 #include "advice.h"
+#include "tempfile.h"
 #include "url.h"
+#include "write-or-die.h"
 
 static int config_update_recurse_submodules = RECURSE_SUBMODULES_OFF;
 static int initialized_fetch_ref_tips;
@@ -181,6 +183,85 @@ int remove_path_from_gitmodules(const char *path)
 	return 0;
 }
 
+/*
+ * Remove the "submodule.<name>" section from the staged .gitmodules in istate
+ * without modifying the working tree. Return 0 if updated, -1 otherwise.
+ */
+int remove_path_from_gitmodules_in_index(struct index_state *istate,
+					 const char *path)
+{
+	struct strbuf sect = STRBUF_INIT;
+	struct strbuf buf = STRBUF_INIT;
+	const struct cache_entry *ce;
+	struct cache_entry *new_ce;
+	struct tempfile *tmp;
+	enum object_type type;
+	struct object_id new_oid;
+	unsigned long size;
+	void *blob;
+	char *tmp_path;
+	int pos, ret = -1;
+
+	if (is_gitmodules_unmerged(istate))
+		die(_("Cannot change unmerged .gitmodules, resolve merge conflicts first"));
+
+	pos = index_name_pos(istate, GITMODULES_FILE, strlen(GITMODULES_FILE));
+	if (pos < 0)
+		return -1;
+
+	if (get_gitmodules_section_for_path(istate, path, &sect) < 0)
+		return -1;
+
+	ce = istate->cache[pos];
+	blob = odb_read_object(the_repository->objects, &ce->oid, &type, &size);
+	if (!blob || type != OBJ_BLOB) {
+		free(blob);
+		strbuf_release(&sect);
+		return -1;
+	}
+
+	tmp_path = repo_git_path(the_repository, "gitmodules_tmp.XXXXXX");
+	tmp = xmks_tempfile(tmp_path);
+	free(tmp_path);
+
+	if (write_in_full(get_tempfile_fd(tmp), blob, size) < 0 ||
+	    close_tempfile_gently(tmp) < 0) {
+		warning(_("Could not remove .gitmodules entry for %s"), path);
+		goto out;
+	}
+
+	if (repo_config_rename_section_in_file(the_repository,
+					       get_tempfile_path(tmp),
+					       sect.buf, NULL) < 0) {
+		warning(_("Could not remove .gitmodules entry for %s"), path);
+		goto out;
+	}
+
+	if (strbuf_read_file(&buf, get_tempfile_path(tmp), 0) < 0 ||
+	    odb_write_object(the_repository->objects, buf.buf, buf.len,
+			     OBJ_BLOB, &new_oid) < 0) {
+		warning(_("Could not remove .gitmodules entry for %s"), path);
+		goto out;
+	}
+
+	new_ce = make_empty_cache_entry(istate, strlen(GITMODULES_FILE));
+	oidcpy(&new_ce->oid, &new_oid);
+	memcpy(new_ce->name, GITMODULES_FILE, strlen(GITMODULES_FILE));
+	new_ce->ce_flags = create_ce_flags(0);
+	new_ce->ce_namelen = strlen(GITMODULES_FILE);
+	new_ce->ce_mode = ce->ce_mode;
+	if (add_index_entry(istate, new_ce, ADD_CACHE_OK_TO_REPLACE))
+		die(_("staging updated .gitmodules failed"));
+
+	ret = 0;
+out:
+	free(blob);
+	strbuf_release(&sect);
+	strbuf_release(&buf);
+	delete_tempfile(&tmp);
+	return ret;
+}
+
 void stage_updated_gitmodules(struct index_state *istate)
 {
 	if (add_file_to_index(istate, GITMODULES_FILE, 0))
diff --git a/submodule.h b/submodule.h
index 1a465a1208..c8b84bf6dd 100644
--- a/submodule.h
+++ b/submodule.h
@@ -50,6 +50,8 @@ int is_writing_gitmodules_ok(void);
 int is_staging_gitmodules_ok(struct index_state *istate);
 int update_path_in_gitmodules(const char *oldpath, const char *newpath);
 int remove_path_from_gitmodules(const char *path);
+int remove_path_from_gitmodules_in_index(struct index_state *istate,
+					 const char *path);
 void stage_updated_gitmodules(struct index_state *istate);
 void set_diffopt_flags_from_submodule_config(struct diff_options *,
 					     const char *path);
-- 
gitgitgadget

