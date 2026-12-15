Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797339933;
	b=KpKpWJVC43+5Dh9XQEvCbkyUp49L4CFFEmX056Z/ukgsVgpEPp8RcriPgAXl6NdxmCx4
	 RJgPuTFaph+2Nq62/5ormX0vQgm+gue7M8Ih5CoNMFTWnW3xdL0Y142W7ytrD3+JOmtny
	 KYdkmaAk/+uYziDKMbELNQB7JdMHuvSyAy0yB4w4Mda9/tOLM5BOhGU3Z8q3twlMvsfoU
	 P6NxjE2N4RgIBjKk/5u951wfCd2E1hqsZl4H4wqNBPhe3oK3zO7ok66nMkbXVPzILE9Ty
	 1m/MT6cCdlaxvctAkJXQ9pR2Hik4myKmLTahDCMIipR1fXeXXte+FcSegTCdP8WzfTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797339933;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=NGDXj+Y87SB5nJmpj66Y5b180Qs5VmslDl9rFZkLAVU=;
	b=NtkPIUycTOSMAxgTzQj0kmHJvroB/vvCr3pWOidgCVmo6cynYK6WdeGSI3YYg0RD6uEK
	 io+Dg8QLeqsl4lL+0BdwiXGN0LQsvihBmos+M/nN+pvFxUsbQ0VN2XcsUGIdyBnvdzUvJ
	 nonU4QAAhdlGQu/o7wh+fY/oTi4JCJ7JNlGILVoJTY38qTdFMW0Q3R93AXmlDZPw2yZIw
	 3DU0bkaJqVWLqT9hAj6T0gckJ1RDHloxM4abxOA1CakPIb/XDENDoOJJkzE6b3sqqsjqn
	 x2qPLu7YfPmzG8tYj1FDiYVWE2tFsARdGIEISvAEHWKhPuRaK+nJUao2BmOgT+WK4RA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVQIoHKT;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 152BA606A321
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 13:05:32 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 152BA606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=UVQIoHKT
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4bb64ef5a00so5024565e9.3
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 05:05:32 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797339931; x=1797944731; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=NGDXj+Y87SB5nJmpj66Y5b180Qs5VmslDl9rFZkLAVU=;
        b=UVQIoHKTHvcOk6QSagdZnM1MwpiRBdA+0nRZk2eJkUs4GliiVJNKlfzm57Xm1I3yLq
         Y9GEZ3Z/gPdh/+l1E0vPuGj8N/zbhYj+u+ociad51wKWZmzJpOCi6xIMwm6h5z5Guw0b
         hev5uUhq5B05YtjWvrqkKq1MLDJmKcbolpvJIlvfeCbGi6RsEJhpcu9Pt2SIUqzEbN5z
         rMCaKMhXpzQvnSqY01mKLiz1iidmQhWMyXKt21vppWhTS1eJCpHQmQaI3qvi4nuzZbU4
         20jUheXBdkmgj3MUFEGD/IatxET8lFTVeH0E+dP+SHIUBDs5T3qQF1XxPaR32BZU2wAO
         HaYQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797339931; x=1797944731;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=NGDXj+Y87SB5nJmpj66Y5b180Qs5VmslDl9rFZkLAVU=;
        b=K7h1qtEg019NWYtBVGRCNrUItE0FWwYOFbhklxrJDOXy1Fq8aB92Wu4G1yrDLectjG
         Zj5loWyXHWPMor3VOeXAXy08H0jxMVTwRDEEJV4LsTUYVyV8AxCez9IQ/U2W8wgU2iGN
         0ZWUF/6y6XlukBp1mamMSe+bI4AROIIOBIKK5Gb2tWmD64Z9usU9K0qITHToJuRRn4RF
         9lhXHrJ3X1RR7rl47VeTdHAuNFeWu6wSdWjoKL383fIeVPEDQpvrxdgLv/G0/yCM6qvm
         00ThMN5XFQzbSq1SURjz/k2j60vxaTvc7hkW+p7knz1WOlb5HdV8mFumsXnzYzY0l85Y
         ixHw==
X-Gm-Message-State: AB4q+uH3SGbFcGWFJBpTcLKaBV5lr+mF+m7FZJFFSVdHugn4LE5a4WfW
	37klhhw4siNiGEtYrciKDl4e3jW46cGl9UmRG9Z4n1D/1q73Zfw3ksl+GazSaw==
X-Gm-Gg: AZFdTZeRs4+QixvdhQlJQOOTI1rqdHGee4dYLndGBEnwHiryAzyKvkrugl7cygYcQY1
	JZuAZto/vCCEb2YXHiAfa7YsMdZTGpSxiLd9NZs1ChxmkkLmAfCqLP5neyNn/cXX+RUX2/i3US9
	lV75JrHxglhRI7jacbqIkjpmOO9vCWrGEwFXRzoEeF487IDQyVCgfHYM9ST/i6tRBVy26nMeTzH
	LwjzYdPleQmMH/WNoGb2VaUiPunC2nv4D4jaAob1rMgZv0d1nXe7teWAVsrRKEa5OTNW8W3wJw1
	+10vhD74eznKQO7xBaiY2PASuE1pEig4yr/+Q4BN1gSSyz3AeZsOoRna2mUPAT1nknjh9ng6OgC
	MfG00f0E3ITW09MizdFR29c1QD+LRljiIbFE7nuzpiHUa2Rwf2lQMhFK4pBl3x7ugkRMcmq1bUV
	0LP42x0rycedEQsnKEmzV3umFw0+WU8myKfjdfvtmNNUNznm6LiI/e178F0xmV9VuQPpCwzxQHx
	nctQJ3OTbv8ujuzW/jjljWaS/KwvvEYYIZ0skPDx9aBOrwWRrMaAvj1/4C395S4ybcXWtgInOCN
	WqJ7VZrM5Tmra8PNddD6v+0uZ/dAXW6i1mq24Hgwt2lwWKonpfLo6nRiGiNWx710wg8VmsHa+ju
	k6Xs8cBsVoRt8nGvbwiZQnPGuu19ajkIaEbTx6/n2bE7yLcKg+DMvhDE21iWa+1ucZS1RrZLsQ5
	8N8qnC5dUqoP+K+apwd3Ioe6pUs33Ls7pAqkqSEh+LaU8QP9RRVFfTI+gzbdHd3YJ/K9RsOaAsm
	PHuRR6Bnts=
X-Received: by 2002:a05:600c:3b18:b0:4bc:1dce:fa57 with SMTP id 5b1f17b1804b1-4bc368dfd3cmr181682525e9.35.1797339931426;
        Tue, 15 Dec 2026 05:05:31 -0800 (PST)
Received: from christian--20230123--2G7D3 ([62.35.114.108])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd897b559fsm69948785e9.13.2026.12.15.05.05.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 05:05:30 -0800 (PST)
From: Christian Couder <christian.couder@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Tanga Joris <tangajoris@gmail.com>,
	Elia Pinto <gitter.spiros@gmail.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: [PATCH v3 2/3] apply: use size_t for the size of files to create
Date: Tue, 15 Dec 2026 14:05:21 +0100
Message-ID: <20261215130518.2584405-7-christian.couder@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.56.gcff5349da8.dirty
In-Reply-To: <20261215130518.2584405-5-christian.couder@gmail.com>
References: <20261214165047.2377520-4-christian.couder@gmail.com>
 <20261215130518.2584405-5-christian.couder@gmail.com>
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

`patch->resultsize` is a `size_t`, but create_file() copies it into
an `unsigned long` before passing it to create_one_file(),
try_create_file() and add_index_file(), which all take an `unsigned
long` size too. On LLP64 platforms like 64-bit Windows, where
`unsigned long` is 32 bits, a result of 4 GiB or more is then
silently truncated, both in the worktree and in the blob written to
the object database.

For `git apply --3way` with the built-in merge driver, this cannot
currently happen, as xdl_do_merge() errors out if the merge result is
bigger than LONG_MAX. But we want to get rid of that check in a
following commit, and results from other code paths, like external
merge drivers, are not limited that way.

Let's use `size_t` for that size in all these functions. Everything
they pass it to, odb_write_object(), convert_to_working_tree() and
write_in_full(), already takes a `size_t`.

Signed-off-by: Christian Couder <christian.couder@gmail.com>
---
 apply.c | 8 ++++----
 1 file changed, 4 insertions(+), 4 deletions(-)

diff --git a/apply.c b/apply.c
index 627f2fcebe..7be426879e 100644
--- a/apply.c
+++ b/apply.c
@@ -4491,7 +4491,7 @@ static int add_index_file(struct apply_state *state,
 			  const char *path,
 			  unsigned mode,
 			  void *buf,
-			  unsigned long size)
+			  size_t size)
 {
 	struct stat st;
 	struct cache_entry *ce;
@@ -4546,7 +4546,7 @@ static int add_index_file(struct apply_state *state,
  */
 static int try_create_file(struct apply_state *state, const char *path,
 			   unsigned int mode, const char *buf,
-			   unsigned long size)
+			   size_t size)
 {
 	int fd, res;
 	struct strbuf nbuf = STRBUF_INIT;
@@ -4597,7 +4597,7 @@ static int create_one_file(struct apply_state *state,
 			   char *path,
 			   unsigned mode,
 			   const char *buf,
-			   unsigned long size)
+			   size_t size)
 {
 	char *newpath = NULL;
 	int res;
@@ -4719,7 +4719,7 @@ static int create_file(struct apply_state *state, struct patch *patch)
 {
 	char *path = patch->new_name;
 	unsigned mode = patch->new_mode;
-	unsigned long size = patch->resultsize;
+	size_t size = patch->resultsize;
 	char *buf = patch->result;
 
 	if (!mode)
-- 
2.56.0

