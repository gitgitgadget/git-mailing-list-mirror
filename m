Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.219.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797980392;
	b=QqVzQxUIGufZ86kVbMW4KRceJYcvchSycMFe8xEpcB8aOnoDudGF/Nrq9d+s7VjK5SNe
	 3v1mrwOUZ7wIxCdmupQnPYNxaEysvTAtem3pIPjwBJhaG9L1LTkIohDOeFLq72fp8/1Uo
	 bQv2INh6xmOD7V3CV8tfac4a+3DGSCNrc0miwTARhVU1GPJ9GHSEMIbdCn8c69eFNAcsh
	 1F+DK3y591sto7zagdVtXc9YrjjaMnB+09RvwLfdKw5eeiUJZe5eYPNRtBxgd/vnitJPW
	 Vdr6+TSgAv2Bg9hu7h4tY7LTD9ytt86yy8jqe0bZ7FdV9He99jypMmQUZxNW9jbJpzw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797980392;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=tQ2WtJuvWS2nylQgu9/YQ2FDaqtMM3fF4M9u4SXLCgw=;
	b=HU7KAlN6tjnst5VRHIt/QHyPPrvypYOAvSqLYmlkfu2OX2g+ojmSYe5wZcp/elwWoSGN
	 woyETOwXrZeP56jUUZ0TmIUjkvMk2THsW57LxNtwZf77MYH8cbnYcYIenBHcez8xNfFTo
	 rFOYQxf6ZQTbW370bR+iAfSjokVHOsyetSde55qMbVR8CXLhcav9kYPgPBM1B+bYtEMwD
	 rwYfZNnm3zEqY375q6TZ8fug+29o/10sGFHRGtsFJZdXq6z4Cs8FxfhpKpaHm0Ht75flV
	 XsoDjFqmBhnVdk8MyeT4mWq7vPotVUxMREOGyB/DRrCXhOQEwixY2TlpIpsvRQiYXJw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prreouno;
	arc=none smtp.remote-ip=209.85.219.47
Received: from mail-qv1-f47.google.com (mail-qv1-f47.google.com [209.85.219.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0F8D6606A337
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 22:59:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0F8D6606A337
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=prreouno
Received: by mail-qv1-f47.google.com with SMTP id 6a1803df08f44-924234c90b7so12450426d6.2
        for <git@vger.kernel.org>; Tue, 22 Dec 2026 14:59:51 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797980391; x=1798585191; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=tQ2WtJuvWS2nylQgu9/YQ2FDaqtMM3fF4M9u4SXLCgw=;
        b=prreounogDBj+wci9dmTslXrbmW5PRXWqWa7z0La1SnYuKpmCVH/+YOjJ3ys87/c/w
         Bz2wPS3qXc0At4hPkoKwsSUARn9Wj/IRmrgCl/u91MTIdOTGXawQ6PIIqrmWjX75lepK
         rQRYh49DMiuFU2Khms9g81twSr6NkJY8dggx0JQgJElgDwNzxg+vcZk86rYbbHOGU8up
         4mfl5mew2YAWb7/iBUfV3Mu+sE9nK2X80fGRmkAnic172SJoQfg1Uwd+1ZKIUhp8J0gr
         3jW9+qdAa0BBTtoYjZvOlwe+cCvH+KIDW597jRLejpF3JHAav591MF7AMLk1rW7bFK0s
         JMdg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797980391; x=1798585191;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=tQ2WtJuvWS2nylQgu9/YQ2FDaqtMM3fF4M9u4SXLCgw=;
        b=X7ldW+m5CLfFH+Jx7GstD7eRh2780P+wj+XjNql4ySsC2wUtrDQ7KSbZaV6TlIQHqA
         haFS7JkfWODsY38dwwnkMaVh3ymGwmPWNBeghNY1svupuNqgqhhyu+R/61D4xmO/soUe
         NbAgB8mzLnFLxV2Bgw0QkkAvRdLkNAZfBwBlsqGGgGxel8Kkr7Ko47ybLx1S3S6UJuwy
         df9Xz1BPW5f3g+5Hpb0iN5bWdpAKyLIfvHzmJ0re3glLPNsZ9iZypd5UGZfc6yiIrvke
         fYLabIICJS0yc8Vg5BjyJaljBVS4uZX5qT3M786Pzjcu+ur9rq+8HjVyAn13TS6A/Pmh
         0QyA==
X-Gm-Message-State: AB4q+uHZfSlq/Gd9rLOFpccez/5dKxmzl2WUBgbd5C795qUIXrK5pBou
	A0clQPZWDNJwN00J9KdezZbSjwZDUWliL6f+9ckHyTB2kaU8hEGOcIGkb7Aw/fdi
X-Gm-Gg: AZFdTZfSwAX2WNJdzuPlU5TRHpJk4wckzMCXv+63MHuoiuFQDMc9T3l/A7A+pWHbsUI
	xrt/lDRt13TD5/1cj1uC9uc++CI/2Tt5fAxU5a1QUFFr0L7MUqUAp6YaTMS+/SKvuBeGBArtJ/X
	+Auaz1w+REN5YaFq+WdQ3uZjCJ0aBgLKHA77OVYVgHrU83OjG9RzjYSl6syFcXxfzD+AbFNB9SM
	yEuUxib+tbw1S1uSRICP4luHDeGcwOmg8BFFio35Klas/SNiktdPqpz+gAGR+gHJ+9v1WmkB1D3
	8BpW+0Dnr5QzVck8z6x3+3ooBaaEH4QWkb/bJKwq5NY5Vnv4mW6g9STvRA2MTJe+Rra+yz6Icig
	8FnvHNuvQID9fq6SXsMrP8s/+7GUE2v55XnV3qZEquAYXt1tNhsfQd6nU7AM7/0spVDeIL3gjP5
	+y5bSlzkMgAYH0TQNwWx72hhoIHq40+HN/6L5+gekMgdozi3dCZE+zwpaO5xD9L4FZCGV/iARod
	CeUHc2OzASYt2XMUhYXtHHBiwXn/Xa846RPzPNihcSN1pHw9Eben8DE+9pdFyO+D0kxy+/ak7EA
	fd+/fmbZ0ztHX9Jnq4z/RHNZMCZgCvm3Uot5YzSyq9b2hQJ4O+NwmXNh
X-Received: by 2002:a05:6214:451f:b0:924:9d71:6e23 with SMTP id 6a1803df08f44-9249fe5b54emr69518946d6.38.1797980391071;
        Tue, 22 Dec 2026 14:59:51 -0800 (PST)
Received: from [127.0.0.1] ([172.200.222.237])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246ef15ee4sm92273446d6.11.2026.12.22.14.59.50
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 22 Dec 2026 14:59:50 -0800 (PST)
Message-Id: <44dd3aaf50fc4390c5e163ca7e1fec863ec603cf.1797980386.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
References: <pull.2412.git.git.1789829246437.gitgitgadget@gmail.com>
	<pull.2412.v18.git.git.1797980386.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 22:59:43 +0000
Subject: [PATCH v18 4/7] fetch: extract collect_upstream_from_remote() helper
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
Cc: Phillip Wood <phillip.wood123@gmail.com>,
    "D. Ben Knoble" <ben.knoble@gmail.com>,
    Matt Hunter <m@lfurio.us>,
    Kristoffer Haugsbakk <kristofferhaugsbakk@fastmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

When a fetch has no refspec to work from, we decide what to fetch from
two sources: the remote's configured fetch refspec, and the current
branch's upstream, if it lives on that remote. For example, after

    git clone --single-branch <url>
    git switch -c work
    git push -u origin work

the remote's refspec only covers "main", but a refspec-less "git fetch
origin" still fetches "work" into FETCH_HEAD, so that a plain "git
pull" finds the branch to merge. See 49ca2fba39 (fetch: add
branch.*.merge to default ref-prefix extension, 2022-09-08).

That "does this branch build on this remote" check was inlined for
just the current branch. Move it into its own function,
collect_upstream_from_remote(), so the same logic can be reused for
branches other than just the current one.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 builtin/fetch.c | 18 ++++++++----------
 remote.c        | 15 +++++++++++++++
 remote.h        |  9 +++++++++
 3 files changed, 32 insertions(+), 10 deletions(-)

diff --git a/builtin/fetch.c b/builtin/fetch.c
index 53957e6b18..68bcf9d88e 100644
--- a/builtin/fetch.c
+++ b/builtin/fetch.c
@@ -2047,8 +2047,6 @@ static int do_fetch(struct transport *transport,
 	if (rs->nr) {
 		refspec_ref_prefixes(rs, &transport_ls_refs_options.ref_prefixes);
 	} else {
-		struct branch *branch = branch_get(NULL);
-
 		if (transport->remote->fetch.nr) {
 			refspec_ref_prefixes(&transport->remote->fetch,
 					     &transport_ls_refs_options.ref_prefixes);
@@ -2063,14 +2061,14 @@ static int do_fetch(struct transport *transport,
 			else
 				follow_remote_head = BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
 		}
-		if (branch && branch_has_merge_config(branch) &&
-		    !strcmp(branch->remote_name, transport->remote->name)) {
-			int i;
-			for (i = 0; i < branch->merge_nr; i++) {
-				strvec_push(&transport_ls_refs_options.ref_prefixes,
-					    branch->merge[i]->src);
-			}
-		}
+
+		/*
+		 * The configured refspec may not cover the current
+		 * branch's upstream (e.g. a narrowed -t refspec), so
+		 * make sure we can still fetch it regardless.
+		 */
+		collect_upstream_from_remote(the_repository, transport->remote,
+					      NULL, &transport_ls_refs_options.ref_prefixes);
 
 		/*
 		 * If there are no refs specified to fetch, then we just
diff --git a/remote.c b/remote.c
index 649606abe1..6316489470 100644
--- a/remote.c
+++ b/remote.c
@@ -1975,6 +1975,21 @@ int branch_merge_matches(struct branch *branch,
 	return refname_match(branch->merge[i]->src, refname);
 }
 
+void collect_upstream_from_remote(struct repository *repo,
+				   const struct remote *remote,
+				   const char *refname,
+				   struct strvec *tracked)
+{
+	struct branch *branch = repo_branch_get(repo, refname);
+
+	if (!branch_has_merge_config(branch) ||
+	    strcmp(branch->remote_name, remote->name))
+		return;
+
+	for (int i = 0; i < branch->merge_nr; i++)
+		strvec_push(tracked, branch->merge[i]->src);
+}
+
 __attribute__((format (printf,2,3)))
 static char *error_buf(struct strbuf *err, const char *fmt, ...)
 {
diff --git a/remote.h b/remote.h
index 60ec0f30e3..41ad530206 100644
--- a/remote.h
+++ b/remote.h
@@ -361,6 +361,15 @@ int branch_has_merge_config(struct branch *branch);
 
 int branch_merge_matches(struct branch *, int n, const char *);
 
+/*
+ * If refname's branch builds on remote, add its upstream on remote to
+ * tracked. A NULL refname means the current branch.
+ */
+void collect_upstream_from_remote(struct repository *repo,
+				   const struct remote *remote,
+				   const char *refname,
+				   struct strvec *tracked);
+
 /* list of the remote in a group as configured */
 struct remote_group_data {
 	const char *name;
-- 
gitgitgadget

