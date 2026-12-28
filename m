Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.160.173
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798479208;
	b=JiwbIIqOfRcLGPw4Hh+Nb6gTtz2XVGsyiGB7Il2qTraII1ofEvsOPT95iwvBmPn0sibY
	 9NOf3lKEUilWca6om73UJKhBcZtMVWRiQZbiapLPjGArtsIpwtq94NcWs7c0iDUnk5ku0
	 7QSUeIsFmgCYVWU9nWpRMfPkUUX5+MqKmCkgQk7zq63tSmTc0fz6aevR+UVz9zrTEqKP+
	 rHoycfC5sYLyTdPbSpXrMXnoTkhMhRsW/C3t9Wkj2aOG1k9dLLcGcUiuG8Xg5St6Go3iV
	 5vW0mUXQwPXaotTmGY+lqXYSYFXYoN9wTQsV4GkunknN7l4k2ICREUjcUYfnVEQwHUA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798479208;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:Message-Id:In-Reply-To:
	 References:From:Date:Subject:Fcc:Content-Type:
	 Content-Transfer-Encoding:MIME-Version:To:Cc;
	bh=U4BI2Rczi4fftshklYzjwvx/U60mqf+fh8pTx65b1XI=;
	b=1vL3t8dKKjoiEQqxktDN+p+PX3RfQ572EM5gFle7ARZ5vJONsdQgrp31aY49rgwfypGP
	 ora17wq9tALDN8HioKcbTG580TxTuvYRfqwNT4b4lbRPTsBh2ttug1ii5s4gUPT4BdRph
	 BhMrlQVkbOwa35k5R8JGiX0iu45PToPSn0SWbuTAdoBY35Mi+oZMmtdiPHITzDHCvAWyH
	 cjqwC/MKVxiM5BejZt3hCzo/QT44XOrqap4Ss1Z57Npbuo5Eu7V8w6uxUepyRh+VODqdi
	 qI3Kqnpae/U5piJnapcDPG4zuONGEiSjLWolYDpXiiGSF6AT7QtFLmnSfbnYU3WJyNg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biOu3w+z;
	arc=none smtp.remote-ip=209.85.160.173
Received: from mail-qt1-f173.google.com (mail-qt1-f173.google.com [209.85.160.173])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0048A606A685
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 17:33:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0048A606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=biOu3w+z
Received: by mail-qt1-f173.google.com with SMTP id d75a77b69052e-56077e73778so59400111cf.2
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 09:33:27 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798479207; x=1799084007; darn=vger.kernel.org;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=U4BI2Rczi4fftshklYzjwvx/U60mqf+fh8pTx65b1XI=;
        b=biOu3w+ziBK/AOq8bKUgGQcY09i+V13oP8mJriOEJENpHHOFDMMQAaBA42pefi0Enm
         U51ws5hLnF2WqdXnQp4fhZX1ShfyEEo8v2SUZFM1wbbc6EA5AGaBTp4QVSLGnBF4aIv4
         HkvOX/kq/rtbJ70aWFHl544nBMJkko2+4tOKu1Ma6JFZu8UOrXBY1EL+ZqyZP1c/Htsf
         DyBesoz2600YneGQ9EyQBjQ/XWh49+xE3zcCVV/aetrBDXV9nGpgv4YyembkwYOivJ63
         vQ1nbngnKwPQmgiHVu3HENRjbkzEtxKVUW2z5VUWWadOxWabyR05LoAHQ0Msq8kOGuLi
         QIhw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798479207; x=1799084007;
        h=cc:to:mime-version:content-transfer-encoding:content-type:fcc
         :subject:date:from:references:in-reply-to:message-id:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=U4BI2Rczi4fftshklYzjwvx/U60mqf+fh8pTx65b1XI=;
        b=JeqPssFNLlfmQcQdNN8itKYZZQCJNCg30RvPyiZx3q4aUZ4QQ5ywlgSShXe8RMD0IV
         Ry5+eoGHMZROshitaPtVBJ1xzAewjCnFVoj0cnoP+jvmi0g3aRsJcy56GGSF16iT/g7Q
         Cj7/LEYZexSnFfIHnZSerZCGfn4bckKAye8K5Lz2zfvx88JpuBvs8qFwVnI+ntuSoJYw
         l4zl/4mf9LxkaXFtigUi6ivpYIM4bdFFGTLrhLcvOOhBFv8wQXLOHnVgFv0YyISAjyoX
         LWc6ghsBUYSUIcPyNKj4OzK8jtVtV6sHo3aKEUBnhJPQ7KM8hObt7e61oJ49AUVj+RxX
         /mQw==
X-Gm-Message-State: AB4q+uFiZVZY9+FKQgT82GK1ohodqGw4bQW/ZjPw59NRD5pZWyNgTIP9
	JCtTG49m+SzRSpRdqHrFXGPyGoCGfTrdqJxklIL7j6VN3NuFVhCqee0Sh8HVvt9Z
X-Gm-Gg: AZFdTZe8OIoSqCfzEn9Y1GayWSACmJuZUbJ4U1KHMtUFepzJhdncOYDK9R/s09ECsbV
	DPPihzEG8NznPL0CDFoUMCGCczPrQ4aD09BGIF1vQfYLp8TsrlYwB38QpKz5nl4bzEZ92h23ZbW
	Z6qNFEi3HrIv5cbYU7a5nNkW2Elha4NAZyHubIw6xYDbT6YFvhvIifI9/J+1+UrY8O35w1TvqUK
	kf/n9yfRkGWpzCqkaxIoyexBR255foW80JH98jx3Iy9T/yAoFFpDZA/E0Ly0AxicSQRGyLAxSPX
	OA71N+dT4I1YVykaRohOruoQegUoSb7DqJ6nvan+J5QYYmevOcHauJ0UB0QVA/VTg44Dvr3xWza
	HC2L2DohP7deA3OUA94muJE8bSPaYmRb+Jx6loW6xtAobJ2RpnE6vYiGRIhRYOm5ioIMoBH60C2
	42d/rBgJmwNU046qkiAPrADLwV+jLsnD3m2/OGftnjvoifYfh2CT6RB2cbLD8xCTvE/eCf9Rxbg
	HfZlJQa8zZy+7IoFAF/1AGiZEGPoHt6CkdPH5VyAVH5tFy2F4xAdtpjXqG/WZF5IaI6JnrmPJ6u
	yplCytem6HgNKpa3ArT89zVCjjtHJpHLrtG8hMt//yNuOpdi71G6nA==
X-Received: by 2002:a05:622a:38e:b0:560:87c8:62dc with SMTP id d75a77b69052e-5608f47b02bmr383097241cf.33.1798479206970;
        Mon, 28 Dec 2026 09:33:26 -0800 (PST)
Received: from [127.0.0.1] ([9.234.220.235])
        by smtp.gmail.com with ESMTPSA id 6a1803df08f44-9246edc58a6sm235628196d6.5.2026.12.28.09.33.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Mon, 28 Dec 2026 09:33:26 -0800 (PST)
Message-Id: <fcb25ad6314cb39ed60daf01ba62234410356786.1798479203.git.gitgitgadget@gmail.com>
In-Reply-To: <pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com>
	<pull.2437.v3.git.git.1798479203.gitgitgadget@gmail.com>
From: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Date: Mon, 28 Dec 2026 17:33:17 +0000
Subject: [PATCH v3 1/7] remote: copy remote_tracking_refname() from
 hn/fetch-refmap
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
Cc: Aniket Gupta <aniketgupta3001@gmail.com>,
    Phillip Wood <phillip.wood123@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>,
    Harald Nordgren <haraldnordgren@gmail.com>

From: Harald Nordgren <haraldnordgren@gmail.com>

Copy a minimal part of hn/fetch-refmap while waiting for that topic to
be merged. Later patches in this series use remote_tracking_refname()
to look up the remote-tracking branch of a pushed branch, and need
nothing else from that topic.

Once hn/fetch-refmap is merged, drop this patch.

Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
---
 remote.h | 17 +++++++++++++++++
 1 file changed, 17 insertions(+)

diff --git a/remote.h b/remote.h
index e68af54261..19147a37fc 100644
--- a/remote.h
+++ b/remote.h
@@ -304,6 +304,23 @@ struct ref *get_remote_ref(const struct ref *remote_refs, const char *name);
  */
 int remote_find_tracking(struct remote *remote, struct refspec_item *refspec);
 
+/*
+ * Return the remote-tracking ref that refname on the remote is stored
+ * at, or NULL if there is none. The caller frees the result.
+ *
+ * NEEDSWORK: this is a copy of the function that hn/fetch-refmap adds.
+ * Drop it once that topic is merged and use the one from there.
+ */
+static inline char *remote_tracking_refname(struct remote *remote,
+					    const char *refname)
+{
+	struct refspec_item query = { .src = (char *)refname };
+
+	if (remote_find_tracking(remote, &query))
+		return NULL;
+	return query.dst;
+}
+
 /**
  * struct branch holds the configuration for a branch. It can be looked up with
  * branch_get(name) for "refs/heads/{name}", or with branch_get(NULL) for HEAD.
-- 
gitgitgadget

