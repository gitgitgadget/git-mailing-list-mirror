Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.149
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797582859;
	b=PkJ4g1XgFo0+k2egbhfOeGR4FYoujtH9xBwX8MTcGYCdCK3ikuLO2n83DVOKTpZBIuh2
	 c9EJiwRFIKrwUgMGI00+VUqrkTMKnQ7oAp54xXqUQG0CSdIj6JitTeLxLnVTGKpHaIktI
	 jRJDl+2hR9qgIKUYlau9uL8O1fWgfetY0CFNlWj84Ii3ymbDA0KcwauAUL5RaM0QORoFg
	 K3JYYQ8xt9ghu+Yb6+qXMDOsA5sfH3iR6bLeU7tbTe5swLKd8EgAdc+j0Df70wa/YpCZE
	 NrBuMaPaUzcovCVEHtRFKNJJd+o1w1VRLHI9xqj6zEkhHpxNcNeXka9kn7cJHm1vafQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797582859;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=H+VGlTH6t9tX/eBqbZCQqKiADffCxZhBZ8jJOQhDIPY=;
	b=hR5jWmgLL+GbNcMdBrvaeGbF5sYQcPwOC2qyTia2BjbwFaE8v6RpOz3LDe71Ya4lM4d6
	 r7QQy9HxdShURgzJHEAw9qPoLSkJXWyDbfFSXcjXbgmHOHGX8Rn07kDUGDSw9PVv5l2JJ
	 FNr/UBjjONbhLC8Qn2Jo1xbU4yz2Mng86/ch9okOq2QIkchpJQzUr6ruV6/bJE4KjvArL
	 XEPcltREYro/3ajpFDeDXKo+JgilbA402EL1SmSSPEhU6TUskomPmPTyI5JpDt9yCVaEy
	 1SaK8HDzzDc0u7CGzEiQEbPCABWP8ryCw/D5+u2Z2b8V0KHRAYGhZ5M3NBLcV4IWcRg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jXQT9P3L;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=T3BtZH+f;
	arc=none smtp.remote-ip=103.168.172.149
Received: from fout-a6-smtp.messagingengine.com (fout-a6-smtp.messagingengine.com [103.168.172.149])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C5A96606A32F
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 08:34:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C5A96606A32F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=jXQT9P3L;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=T3BtZH+f
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.phl.internal (Postfix) with ESMTP id 1543DEC027D
	for <git@vger.kernel.org>; Fri, 18 Dec 2026 03:34:18 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-06.internal (MEProxy); Fri, 18 Dec 2026 03:34:18 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797582858;
	 x=1797669258; bh=H+VGlTH6t9tX/eBqbZCQqKiADffCxZhBZ8jJOQhDIPY=; b=
	jXQT9P3LVrjsgDgGh0dPaVN4hN7N5zIJcM/+cvtOid3EznyaIcBeknxOxDyafso6
	yD3+dr9SCGdosU7zmKvdq4U6PrTNa9S+JQOJ3TqXsR0cZe5vJnwB2YTZWKFfmpeG
	g2ug/HJ6tQURmgc8oODQFQtenWif4CyWVEtr6mfObyXZcjKHQKBxnggagq5sUB5Y
	UIdY++EGhgS2/RM77C9ifC9SAXmEm+RQKWduMDp/1NVd1XOEjUFOQOx7OM+XocX6
	sIq8LAmdT3SR7lCKoxwTQzbVqpYE+es63w4RNNi2rrfjPTKFdr6iJ8Ce/kHiuZEE
	zaWItciLIExYRnYiyXc15g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797582858; x=
	1797669258; bh=H+VGlTH6t9tX/eBqbZCQqKiADffCxZhBZ8jJOQhDIPY=; b=T
	3BtZH+f7VbGLTau2h0Tp46W3uflNInopl/KyioLcCyh40zDc8pHP52srZR/RqeI1
	KQh54avoa8pw2wHC/jS6nsE0J3XY5HOC50ehlZWR1aPrXe95qA6wrmBeXxqt24eb
	nVeuvsNWHoQyKw6HAUAQH1N+nLV4rSEkzyIiU5RIuabHwqVexVsMXqJFiEEgN+8X
	cHivhjd6qmGGegDdeVXRF0KgY5GSNtFHrNK5df2b78yhGKcoz7QC5SiENJbVqJ4U
	6CjZVmGWLvO5CYrKON4kSgJ7TomhVOPRoam3tBwA9lUiRYiiNdHnuNPnwX0CRV6h
	+fU2Ee5t6Z+FJnLb+zRKQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797582858; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:Yv/iT5U5tSYhZdhU/2eibPDzQV5mMwdGbPgbUG3lw67/swS
	SaLNpi/AQpvU+4ry0JNwJQhNKJ00lZ8HbsQYDAdnOGdEpiUlz9udjOHQySJKHRfj
	lECo57oxxBaKZiHLtJBU060CX2/MKUX3uDLT+bs9GBC8gJ1f9dinISM9pK0bRvWW
	9nWiadKJSmAQ1vSjPU+SvzOFdsrczZaFmyaBt68gQtRWkRGGie6PZlC0ADaGkPpc
	PnxY7a0v9D0oDXZv6tAirmrkq0vkau0Hm5JpRWc0O8WkvpM6JG9law0N61xQ7/Fn
	zM0nBPMqvJesD45q0sGF9vWdGTZVF8WeuE885oQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:rlQ0WuRo065fc9TxagEVnfsAKfk35nC97Hx6rZwLn/M=:atUfKWbsOBlhrbQklWOxfhufA9Q0xw4jWv3HP50v35A=;
X-ME-Sender: <xms:CfAka81GRtb8creTR2praypZODjBnkGa7-2sDxAEGKssNhjAsUI-kw>
    <xme:CfAka-ETs805y1EAEVSjUNtPtmFMi1sdRyWDM0Ixas-HMl8OX_51QH30zBm4caKyV
    pjkYtcLydhntgTWgXVWkaDtFZVpZlmyhA5nV4kTIszgIXv7LoIHEMw>
X-ME-Received: <xmr:CfAka56qcVjHm8yrOJCPhwP48a9LwDFONhk5ysy4aHw9LgXaofqJgt3tTi0YK0x2lMdEMw>
X-ME-Proxy-Cause: dmFkZTEnIoEECVtRFBsxiQeo7yhVviRTyne1RteNqYWry1DPpj/IjzFhM8RYIqNWR6iL4f
    qfaQkcoEOc/md3WatupAJihFSt4pQisfffqXfAc8y73QnqABEIcEAOAEMXEo30QulIzquY
    wxjXDrY19IxfhVaEkSgyP/1ERfnb5R75/+fpKItoAIJ4cSsDLqyrYTCR0Y4EKyW3G69vRf
    rYG15zJ3DGJAeiE+WfyDWFXm5CMC0RR7jkNwFCQT5e8fkck2ebKKEwrqha5ENQmaQ5XZMh
    XGx+U/U32aNCgfvtfK9aeRKZnr8Hdf8Ba4TlSyPo6Jbm73nGaKADO/kCpX8K08uCe1mMeD
    32nEOBeZ+drs0O+Pcth8dc0OZneDrkrYyjlisYk+3yL9lsgps9p6irQkjyQTitkElSVYyZ
    2orSaoOeUjywuWEZdMKgxrAu7yLJz9nghL2Z4cirYAAw4lK1F4jWFAxi9LjQGtBqqbbr4d
    AOhuU6J93wOeL1QR8C6/EFkDx4e1xjG7oyOBpPAs3ZLla4T62Y5lNVzq5u8yxI2MoiSWk/
    TqAYBPb00Z2cyr+soHEFJTeZ45CLPlddd/dG53dhqGDAAxYQc/RAVxGZWsay5Dd2/41eyh
    SPaBMsBQkjAtGgmp5qW2pkI5V5hjUB2O7EHBAZ1A9zRvK0VC0aMRJzBVzqMg
X-ME-Proxy: <xmx:CfAka0und-6lPiIwbMr0GpWKGsnvwybboq0T4MTWUFlmeq1LTPVjqg>
    <xmx:CfAka67SpPkSL7kYuDI_n8NHd6XY4XyZkF_Opd6kaoqQ2EmQRmgWTg>
    <xmx:CfAka_VVdMtnUiqTTtGHEbdnEfPbsQv3_yWAuSKcdWC5OTdy8QPHPA>
    <xmx:CfAka8_KiWHzsrxgHxaDWxO9__O_0i_uapPg-h0GFV13wHxTx_LoHQ>
    <xmx:CvAka_LKvWJG1luGF3Wl6rcbgfAuh5Zy0wgQw3rxHJHglc6mAamzHqT2>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Fri,
 18 Dec 2026 03:34:17 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 08bf870d (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Fri, 18 Dec 2026 08:34:16 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Fri, 18 Dec 2026 09:34:03 +0100
Subject: [PATCH v3 1/7] builtin/fast-import: stop reporting packfile
 statistics
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
Message-Id: <20261218-pks-packfile-global-statistics-v3-1-73a9df1f9d33@pks.im>
References: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
In-Reply-To: <20261218-pks-packfile-global-statistics-v3-0-73a9df1f9d33@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

By default, git-fast-import(1) prints a bunch of statistics about all
kinds of internal details of Git. This includes for example how many
objects have been allocated, the number of refs processed, or the amount
of memory that was allocated.

Reporting this kind of information is highly questionable, doubly so as
it is done by default, as a user really shouldn't have to worry about
such internal implementation details. For some of the above metrics it
could be argued though that it's indeed interesting to learn about the
number of objects processed to get a sense of what git-fast-import(1)
has done. But for other kinds of information that's not the case, as it
is without a doubt purely internal implementation details.

One of these reported implementation details is our packfile statistics.
These include information like for example the system's page size, the
number of open pack windows or the number of calls to mmap(3). Reporting
that kind of information, and that even by default, is just completely
uncalled for. This information may be useful to a developer, but a user
really shouldn't have to care about any of this.

More importantly though, with pluggable object databases we shouldn't
assume that we're using packfiles in the first place anymore. The
current implementation of git-fast-import(1) still does, but we will
convert it to use transactions sooner rather than later.

Let's just unceremoniously drop reporting packfile information to the
user. If anyone complains (which I highly doubt), then we may consider
reintroducing this as trace2 data. The same is arguably true for many of
the other reported statistics. But for now I care about the packfile
subsystem, only, and hence those are left as-is.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 Documentation/git-fast-import.adoc |  5 ++---
 builtin/fast-import.c              |  6 ++----
 packfile.c                         | 36 ------------------------------------
 packfile.h                         |  2 --
 4 files changed, 4 insertions(+), 45 deletions(-)

diff --git a/Documentation/git-fast-import.adoc b/Documentation/git-fast-import.adoc
index 5201e493345..e374c1ac561 100644
--- a/Documentation/git-fast-import.adoc
+++ b/Documentation/git-fast-import.adoc
@@ -48,9 +48,8 @@ OPTIONS
 
 --stats::
 	Display some basic statistics about the objects fast-import has
-	created, the packfiles they were stored into, and the
-	memory used by fast-import during this run.  Showing this output
-	is currently the default, but can be disabled with --quiet.
+	created and the memory used by fast-import during this run.  Showing
+	this output is currently the default, but can be disabled with --quiet.
 
 --allow-unsafe-features::
 	Many command-line options can be provided as part of the
diff --git a/builtin/fast-import.c b/builtin/fast-import.c
index ab5d2a23448..686e40b5143 100644
--- a/builtin/fast-import.c
+++ b/builtin/fast-import.c
@@ -4153,7 +4153,7 @@ static int option_parse_early_allow_unsafe(const struct option *option,
 int cmd_fast_import(int argc,
 		    const char **argv,
 		    const char *prefix,
-		    struct repository *repo)
+		    struct repository *repo UNUSED)
 {
 	struct fast_import_state state;
 
@@ -4163,7 +4163,7 @@ int cmd_fast_import(int argc,
 			       N_("format of the commit/tag dates"),
 			       PARSE_OPT_NONEG, option_parse_date_format),
 		OPT_BOOL_F(0, "stats", &show_stats,
-			   N_("display some basic statistics (objects, packfiles and memory)"),
+			   N_("display some basic statistics (objects and memory)"),
 			   PARSE_OPT_NONEG),
 		OPT_CALLBACK_F(0, "quiet", NULL, NULL,
 			       N_("disable the output shown by --stats"),
@@ -4346,8 +4346,6 @@ int cmd_fast_import(int argc,
 		fprintf(stderr, "       pools:    %10lu KiB\n", (unsigned long)((tree_entry_allocd + fi_mem_pool.pool_alloc) /1024));
 		fprintf(stderr, "     objects:    %10" PRIuMAX " KiB\n", (alloc_count*sizeof(struct object_entry))/1024);
 		fprintf(stderr, "---------------------------------------------------------------------\n");
-		pack_report(repo);
-		fprintf(stderr, "---------------------------------------------------------------------\n");
 		fprintf(stderr, "\n");
 	}
 
diff --git a/packfile.c b/packfile.c
index b32b4cd75da..5aa9b009174 100644
--- a/packfile.c
+++ b/packfile.c
@@ -36,38 +36,10 @@ char *odb_pack_name(struct repository *r, struct strbuf *buf,
 }
 
 static unsigned int pack_used_ctr;
-static unsigned int pack_mmap_calls;
-static unsigned int peak_pack_open_windows;
-static unsigned int pack_open_windows;
 static unsigned int pack_open_fds;
 static unsigned int pack_max_fds;
-static size_t peak_pack_mapped;
 static size_t pack_mapped;
 
-#define SZ_FMT PRIuMAX
-static inline uintmax_t sz_fmt(size_t s) { return s; }
-
-void pack_report(struct repository *repo)
-{
-	fprintf(stderr,
-		"pack_report: getpagesize()            = %10" SZ_FMT "\n"
-		"pack_report: core.packedGitWindowSize = %10" SZ_FMT "\n"
-		"pack_report: core.packedGitLimit      = %10" SZ_FMT "\n",
-		sz_fmt(getpagesize()),
-		sz_fmt(repo->settings.packed_git_window_size),
-		sz_fmt(repo->settings.packed_git_limit));
-	fprintf(stderr,
-		"pack_report: pack_used_ctr            = %10u\n"
-		"pack_report: pack_mmap_calls          = %10u\n"
-		"pack_report: pack_open_windows        = %10u / %10u\n"
-		"pack_report: pack_mapped              = "
-			"%10" SZ_FMT " / %10" SZ_FMT "\n",
-		pack_used_ctr,
-		pack_mmap_calls,
-		pack_open_windows, peak_pack_open_windows,
-		sz_fmt(pack_mapped), sz_fmt(peak_pack_mapped));
-}
-
 /*
  * Open and mmap the index file at path, perform a couple of
  * consistency checks, then record its information to p.  Return 0 on
@@ -291,7 +263,6 @@ static int unuse_one_window(struct object_database *odb)
 		else
 			lru_p->windows = lru_w->next;
 		free(lru_w);
-		pack_open_windows--;
 		return 1;
 	}
 	return 0;
@@ -307,7 +278,6 @@ void close_pack_windows(struct packed_git *p)
 			    p->pack_name);
 		munmap(w->base, w->len);
 		pack_mapped -= w->len;
-		pack_open_windows--;
 		p->windows = w->next;
 		free(w);
 	}
@@ -665,12 +635,6 @@ unsigned char *use_pack(struct packed_git *p,
 			if (!win->offset && win->len == p->pack_size
 				&& !p->do_not_close)
 				close_pack_fd(p);
-			pack_mmap_calls++;
-			pack_open_windows++;
-			if (pack_mapped > peak_pack_mapped)
-				peak_pack_mapped = pack_mapped;
-			if (pack_open_windows > peak_pack_open_windows)
-				peak_pack_open_windows = pack_open_windows;
 			win->next = p->windows;
 			p->windows = win;
 		}
diff --git a/packfile.h b/packfile.h
index ed3378c4576..bab9931d00e 100644
--- a/packfile.h
+++ b/packfile.h
@@ -217,8 +217,6 @@ int for_each_object_in_pack(struct packed_git *p,
 #define PACKDIR_FILE_GARBAGE 4
 extern void (*report_garbage)(unsigned seen_bits, const char *path);
 
-void pack_report(struct repository *repo);
-
 /*
  * mmap the index file for the specified packfile (if it is not
  * already mmapped).  Return 0 on success.

-- 
2.98.0.rc2.307.g244b56dba8.dirty

