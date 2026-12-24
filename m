Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.214.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798108983;
	b=Xo5eOomt20RGwQOwz78ImAF48Mh5T0FO59NhXlWKxXmMXvBQnfRd6g/q2uCfrI4+k+L4
	 DIui8igZYCGRYeBvHMh1lXAQwbOJ1sXPYZ7vGrzckOJOPnxpseYxhpQoPoU6+xFKVLvMb
	 J26zHBeY5FmmA5lUZYylTbqMdPj/hVMahZgogtqD48lq+ohDryi7ihLecz47Fvv10n/is
	 Fc9BA4ozQzfT62IK5X0e3TL8UhhEvqNh2wfoNufBTqn5Yt8VUWO+mMaKkvOMCnlsUgfgg
	 /byblN2sQX8FogCtHkqTwciOmPcG22vkNM2ICUpz22qFEru/xE9S8rPHbXfqmXGSx6A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798108983;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=mHZvGSXtQsu1VQUscbbnJHnh0nSBkLYTS0pEHR4FRfI=;
	b=kxgaVBPK/ubJRsZP5nXw9bMQ6VGUNzlEUbvjK+hKFoe2rTZGtoppl6Z60hN8McTJGywq
	 l+I7UvRt7aSehh2e7T4TMMM0LuHS4Sj8H0y8s0QP2w94Dm+KCw0EtCulYjY9sgx4lBSue
	 wFBGo3m9LNYwVY9OzC/ISPnzmR+UdliMLRIXr00xrHCB+rVUeUXRiNkEmQ/2WH4Qmyok7
	 8tQ/lPwcCsMBjMcDDJH8X9S2U8mQZJADNCa4VtYiVNBgiwB0kgCAMY+FPWxi6T9ofJ2JW
	 ZmKmAK0+e6J7R7UQiAyFpEIhaxi0B0xhJijUSsvWud1gRKHUAlXPwZPkJNvkgih2PGg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbhQ7XDo;
	arc=none smtp.remote-ip=209.85.214.173
Received: from mail-pl1-f173.google.com (mail-pl1-f173.google.com [209.85.214.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8FC8F606A68A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 10:43:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8FC8F606A68A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vbhQ7XDo
Received: by mail-pl1-f173.google.com with SMTP id d9443c01a7336-2f5a104417eso23250205ad.0
        for <git@vger.kernel.org>; Thu, 24 Dec 2026 02:43:03 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798108983; x=1798713783; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=mHZvGSXtQsu1VQUscbbnJHnh0nSBkLYTS0pEHR4FRfI=;
        b=vbhQ7XDocrjWWJELW2HJv5cr4bM8sXvb6nFtdQrCbksVtQExR+wU9b/EpCm/3GypbI
         5wIYl5eqWhvBsbaTec1wx43Pd9F5gF0HFpnXxpGZzz+d4bed1X69D6znTE92n+cNcJLh
         /liyEmej1XaMSQsfmnHuGPmuSQX0OEz7N5uF0L7fcQSFtn9gyn0b135r00c+C/1wh1rW
         nSWISBdRfSbVWv1rxlMJRKsGD8lIxnnIvieTO2OLi984RyFDqI0ahqhSJE369OsN05fl
         PHvb7bU00OofOaYotIXzxFXOhHQ83BXrHRZNi/oXL74DQHP7IwIJ6RULVnmWDGANqVio
         OgyQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798108983; x=1798713783;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=mHZvGSXtQsu1VQUscbbnJHnh0nSBkLYTS0pEHR4FRfI=;
        b=ES37R0mr8oFUEgagA+v8y/FuVLEmihpSNiSVP1MgMt2EzF+SZNQ7lCEsnqXJDCffNn
         Y5E1AVfOOf/vOX5T7q4i5fVW9s9c+Nzv7zGDStkxJrXbBzA6ouBqleAR8GQrA30NuFtm
         v2GtVtgCZ1SynCYh6AKe06OxVas4xU0T7inV99PgrxrQ51/w756NrFWceZp3DKclmF0d
         hIJyF0AYcptkAM3c9SS9+JvwdcE66fHzlqaFjo+QbNp03EYM4k9vD4GsKL03oaq4wKdq
         YJ9GMlEt1NrLA5lSbE4313O1ap2Fjr8B2dP+Ovfs0PvP35auulqYDoQWQ17ra23qEykr
         ZNmw==
X-Gm-Message-State: AB4q+uH1s/ahXj6vesqf3fi85k/14yKnSlclXpMkHmWNPaixzQ7AVoHF
	A31J090iiwneYSA9UHCbbhi9Cea2LenBlSr2wEgr/80h0ISKzXdRKHvwBNwviIgM
X-Gm-Gg: AZFdTZfTxPv/SCrk/ohvCcXylEWT5cHtlB+WXpY1YDgVnBJ+acRiVZzn7UvbPnZdAV2
	9jl2MwUr/G41DudWlm1YNymszVxsy+gz3dNV6BH+jilUC2BQgYIx7WANYUCmF1G68MkJ3kkDsMN
	W46GsuvzbQYnlpIspl5XiViAojzj2aLM83+Ik+a6O+PkziVfJIlqzFaWFZzWJrc77KfbhzkzDNb
	opAZWdnmL12qCwhUQJOcEdX30AqStSCZxCytJ5a1r3R4akkV+wACGMH+mIKgoPDBjhNmSJdhLC0
	AmqtBYFjhQ5Pg/IL40Kd3sG2oUHU01kMOVOcqyc1KuBhuAnrHR2ZJzjcnoX9DuCcf9VGGdtGrxB
	hv5WdE1tR2eUCZ6LLPfGYsB+8dDhOj0nzjU3eMAUtwuEZhEXXfcfllX8SGmskXB1+/hRBZaQj6x
	ekbLFwCfsTP1iRYxJ5wq7uagAjNiT8ppHhTHr9aApRZcEdSZULIheN+2o5CVE9fJAPGCKqlKRhv
	BvC/1iIXzhFts586RgjSj8Iitj28bLQO4TPaeI3r3e0GjJ1JfKB6bNVd04h/QQKlInxYVwKcwYQ
	c3siVRvi6g626WOuq4pdvcnIXV2AOqNRABmu/qeys9oGwGoVGyWM06o=
X-Received: by 2002:a17:903:28d:b0:2f5:3434:6e99 with SMTP id d9443c01a7336-2f765a045aamr59612705ad.39.1798108982728;
        Thu, 24 Dec 2026 02:43:02 -0800 (PST)
Received: from [127.0.0.1] ([20.120.252.248])
        by smtp.gmail.com with ESMTPSA id d9443c01a7336-2f58a51a6e5sm115169165ad.55.2026.12.24.02.43.01
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 24 Dec 2026 02:43:02 -0800 (PST)
Message-Id: <b49028eec9eef84c5c5627863e7e3b204ebcf65f.1798108979.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
References: <pull.2425.git.git.1790667030497.gitgitgadget@gmail.com>
	<pull.2425.v13.git.git.1798108979.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Thu, 24 Dec 2026 10:42:48 +0000
Subject: [PATCH v13 02/13] branch: move the deleteMerged opt-out check into a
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
Cc: Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Jasper Mayone <me@jaspermayone.com>,
    Tuomas Ahola <taahol@utu.fi>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

A later commit adds "git branch --delete-integrated", which deletes
branches whose tips are not reachable from their upstream. Those must
honor branch.<name>.deleteMerged=false as well. Move the check into a
helper so it can be used in both places.

No change in behavior.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 branch.c | 33 ++++++++++++++++++++-------------
 1 file changed, 20 insertions(+), 13 deletions(-)

diff --git a/branch.c b/branch.c
index 186ef00436..b8ac74a0ce 100644
--- a/branch.c
+++ b/branch.c
@@ -1264,6 +1264,24 @@ static int branch_pushes_to_upstream(struct branch *branch,
 	return ret;
 }
 
+static bool opted_out_of_delete_merged(struct strbuf *key,
+				       const char *branch_name,
+				       unsigned int flags)
+{
+	int opt_out;
+
+	strbuf_reset(key);
+	strbuf_addf(key, "branch.%s.deletemerged", branch_name);
+	if (repo_config_get_bool(the_repository, key->buf, &opt_out) ||
+	    opt_out)
+		return false;
+	if (!(flags & DELETE_BRANCH_QUIET))
+		fprintf(stderr,
+			_("Skipping '%s' (branch.%s.deleteMerged is false)\n"),
+			branch_name, branch_name);
+	return true;
+}
+
 int delete_merged_branches(const struct strvec *upstreams,
 			   const char **argv, unsigned int flags)
 {
@@ -1292,7 +1310,6 @@ int delete_merged_branches(const struct strvec *upstreams,
 		const char *branch_name;
 		struct branch *branch;
 		const char *upstream_refname;
-		int opt_out;
 
 		if (!skip_prefix(branch_refname, "refs/heads/", &branch_name))
 			BUG("filter returned non-branch ref '%s'", branch_refname);
@@ -1310,18 +1327,8 @@ int delete_merged_branches(const struct strvec *upstreams,
 					FILTER_REFS_BRANCHES, DELETE_BRANCH_SKIP_UNMERGED))
 			continue;
 
-		strbuf_reset(&key);
-		strbuf_addf(&key, "branch.%s.deletemerged", branch_name);
-		if (!repo_config_get_bool(the_repository, key.buf, &opt_out) &&
-		    !opt_out) {
-			if (!(flags & DELETE_BRANCH_QUIET))
-				fprintf(stderr,
-					_("Skipping '%s' (branch.%s.deleteMerged is false)\n"),
-					branch_name, branch_name);
-			continue;
-		}
-
-		strset_add(&deletable_branch_names, branch_name);
+		if (!opted_out_of_delete_merged(&key, branch_name, flags))
+			strset_add(&deletable_branch_names, branch_name);
 	}
 
 	protect_stacked_branch_bases(refs, &deletable_branch_names,
-- 
gitgitgadget

