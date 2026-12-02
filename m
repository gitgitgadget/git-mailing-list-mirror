Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217601;
	b=Ls9GrvcXAC91QGQbBf4ILvEi0XZbiO25P0P4t4AId4nuU7IviwEt1KSnJh/cvfe2GyEk
	 jZml7+ZrfJVBQJN9o8NBhSY3ZyJqiGb11mtBnVyIm3mDEbUQym75+/ObaWdNbXgXBeJep
	 7okCstjLhjQ32IEDcY9Zq891JFxCKYr71czVX9vC4lXic2ZmFG8R1SqXW/wD+lZfqMC3j
	 Vyi1yLQK4wRDshVXbwnu7pbgRCvKs8+XQnqI8JudaL65YSuI7VphH/re24SrckaCfNsDb
	 WcA5gb27LDOUQssUfsQ/rlMAp3ir06VFa0KkXg+YC9H3CXAYNXOYLiTTAxibwLWBl8g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217601;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ltr3g0ku6i+2qNMMbMHsO61JFjVYOXnxRCMdVErkDeI=;
	b=3+OiEkCNvsqQQaV49aGU4hFHw3ZoeF7QEPiibQ5AeoPbO++h/fsCEeLzuv0iraMVvdBb
	 DEaQ4iAmeL4DHiJDfjlY1nMyJlH+L0pX0tzFkDGjLFtv059xqHgHQ473lGffgg9sxUAuC
	 KlEiXs/aKP6UwGAyDZPONqkapcChkpPdvesZSGI3QhrXldVM2rhKDNbmgdyrp30Zhz682
	 MokiDl21mmvMXranRY5bEkwzrEP9FIEcDIaQrITwsYFh8gh4R7ImVKIKPTyFzOlV+6rXM
	 am6Z7PCjRTHcfiXb37vOZN2fdBBKZ4/gzods9VMcZv0Ea2pMzu5JgE/sYreJ20k8Qvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=Ii1A+Iic;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oeaAoeMd;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 28AEC606A329
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 13:20:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 28AEC606A329
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=Ii1A+Iic;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=oeaAoeMd
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 7D5701D00153
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:20:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 02 Dec 2026 08:20:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796217600;
	 x=1796304000; bh=ltr3g0ku6i+2qNMMbMHsO61JFjVYOXnxRCMdVErkDeI=; b=
	Ii1A+Iicp7amX1g0SN1/9gGcaF9T4OmlN+pXUUxS8rALe2mtPorSKJsLd+enXD/o
	nYmzNeXZT8PF29ROFlHvvI6Ut9up6lyUaRbs8s1Gmjo6qWV+/QIjtz6R6+jlwgrg
	5wRyeNtV0R+TqZW4XczzX8h/yprtNE0jlLp9mTZogIixLWBGtksblhnklJlTSRQx
	LiDS39ebVVdumfAoLzw1bY8JGtuTimZS1AQ+8ql43OfhT+YqtoDZpG1o/VaU28ii
	CND5ncRL0i9K1HhA3h2ml4V5MoTuBntvVCGGnXLcbuIt/FbHYiQgylMuQCcFXfa2
	KaQF/FCFCPKBFMJO9LLwkQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796217600; x=
	1796304000; bh=ltr3g0ku6i+2qNMMbMHsO61JFjVYOXnxRCMdVErkDeI=; b=o
	eaAoeMdgKwKN0nfA57fA5eCFBzRoxkkr7xkMeKS+/7S2CmI0B6BL3tOtoWlJBnNI
	ogk6isBUVozTqvyBNg3I5W9dihBXcN3jJkPJLc4doz93m0rZsyH3Fv1v4bKzghGk
	lSo4Wzvib67Wr5+lg0/COPbzlcVKoTxPfma8emZI80Bnqgs23taIw448N3Idouxm
	XynXibiSXxJuESxz/Qpi8vMM+dDM+cohGp0q+1/usB4+l/QleLeUQWCWd3Ny+6yp
	REWtuA/92gNlXoJPCtolM6cdq50g/AyzUPpCPKW2UcaHkdCPRZvH5ZUuUaiWad4T
	ubm/pY50Ht5Y+pEnMBKzg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796217600; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:HgUm4iz7+0g0rOP1tLEb5imDBehuQtrVWH6tbJQf+sczdbE
	UsKGMF9woOs11W87w47o75d5jGvoG2f4iDfDCIXhAKTZfUVh+dcJ4F5i5qXG9slb
	iKYtpx075Px2Gmqq2cisAMFK+sk6fQdWQssEWfLZeV6GiQD3coA6KiuNukqz8xSq
	U5lEMAZn5w1shMTJ+sCD6nnLiDPB9R1SxFjpWd+wRCHuORa9S6P7HOFajNf/HOrp
	mFmgZeEZncJGJPXZrzXvJW8qPkRJoSixl0pjQDAz3wubEls6kWTijRoTBO3Btcb7
	MLVI1Hvylw8db34bmiwp1/Iooj5RpBV7QKv8IVQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:z0Wd1azxBkrvF8cQg59NkdJAg9imi+lZYw8A32VyZsw=:iQpE9p7bofXxyDDJYvuJhIxi1WSLjTms9oBj04THRyA=;
X-ME-Sender: <xms:ABsQayO6BHJlMyH3RzfWJl8x142hMeeMAXS6RPmCwI7zPy4McyomKA>
    <xme:ABsQa39zsSD0yrM6iN9diZW60fS6YwIWntyqY5P2V2S4CLCWwpX-K732bygj1a6Z_
    bd7O8DS5MJ2LObzAcBsWGm0BfZNV3FnE3Du-Q6D-Mj9P8YbzXqdKMY>
X-ME-Received: <xmr:ABsQa-RUUGIBMvPzokg8Uq4PLZDMgYsHkQcuLD9VNbRDdGG9KqtSng>
X-ME-Proxy-Cause: dmFkZTFk20EDMwO+LWyt9wB117u8+IEPMcbwz4V5yjPKZkfNbDONfz5BIjSuj2VIBN/9Cm
    Hilvjf1NHjriqObwsUSFv2KYEhYeC1y6hJt4dd0IE0wuioHqJh2oCTxWn8J8ZINHvBJEla
    nxI/TLirJ/6+V5C/LoDlCzo4QPFoWVrvrpw5uhavk+88gMQeBpU6sHQI9AznT2rpjgGpZJ
    iiIoamdItW+edgMxak22BIX8Bn8iYz/iEL1ldeIwL/GIbS/a9NsKIIZySF2VpgSBJ7lOKR
    ADYWtk7UNe6b133YzzkHEik+xLOUS3Q1w9lcfcK/19DJpRtOt6P7F7mYwNvSzqWPZOzhQg
    1yo3953qE0VBNg26Ot8MEjRGILpP32DhATjFWPGkHVdQT+CeEbmthCKR6z4Q2BNgIgLUfh
    izO+PL86HBJ7euV0wktzZ0W9yJLjzbLTQH2o5gu/hXgRk2ubQor4hluL8Dw5m2N1mf44iQ
    uR3b+B88v29N6itlIqKslylONMfBL7nTKcJcbSroxqcdBISn+KpXSdekX+biLQSX/WoMtL
    XPjsOM1KrGfx//yeLpIl35nyAgaBvwUuCGLf/PdjBxZz95Zf/GwSyiTMm3Db8PzUg9NKNY
    IxFSqYsVtmVIZR+6/M3LwC7Kd1Nj0r2+67Iv51Y0Yim/mL2cXyGO9StPwbBQ
X-ME-Proxy: <xmx:ABsQaxkLyds51iR8WMWKj3P00VI0Ase2ReBCpelGf5p26f9gEOlMTw>
    <xmx:ABsQa2Rl38q_U8qxS7YpIflmHyxWE3rW01bnF8b2CXV8weKp2BGAFQ>
    <xmx:ABsQa3NR_JS_K8mwuxzj5uh8JE-uiyWqbdeX4se6R1JQoIFhfqzoeQ>
    <xmx:ABsQa3UTi3hu10r0PAZrCjci4ZGd95C2RcHZMvH_hHaRWt5-xiQauQ>
    <xmx:ABsQayjKAjgXgbK2YEVo8y8_uvzZLWeHlQRaf4ApJ7z0mOIKN-qah_-p>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 08:19:59 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 3895ade7 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 13:19:57 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 14:19:36 +0100
Subject: [PATCH v2 1/7] builtin/fast-import: stop reporting packfile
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
Message-Id: <20261202-pks-packfile-global-statistics-v2-1-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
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
2.98.0.rc0.245.g55e557da3a.dirty

