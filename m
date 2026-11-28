Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.3
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795891672;
	b=JKcWDgQmmokCjmPALRicTPQMml1EUocxoxwmz7Rv3usLpmjunSAbBpD2U+dfv1qQ93CL
	 ZPDbChcqCR8W5yhdzZOQ2cWwMVeAkaYTZHKmc51O/cjKsjDqkjRI/d1IZOsTijZq/g5Tq
	 reGpky6vk4Y5WNeaKHke005c0Hj2/e7DHZAH2HnvWMzEcQg/fPRaZUCVZZvJB7QKtcpnN
	 xCTHK32XpQQ5arZYCJuVPutMU9hh2Ag3kuqeCnSzTZVQor/DfqBQLL4Dc33J9tEDfljkU
	 AUaZ1B8WbhwrNBtVG+pofg6jPrQtvkMPTptJQO1Hy2KQQjzCgr76aHX4gO/91bFt6pg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795891672;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:To:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=mYk6tG1gvIRgmKvLehOv7kmRb+2bAYs3S2thGj1k6p8=;
	b=ktj7ZDbdzVnhLehXpvK15ZWjCNzxObQ9aj3oQhAtpCcDpJ5WmsLq0ChDyP67yt5TFYvr
	 BjvkiNsggnOdXPSXWUDQZOKIm1KAuyvdUCY+BOVxq0eHVa4RraQqYuZn23izzXsY3DrRV
	 OmBAq+RnVlPBjAMN4MnuBBUiqdIKjQxW4WmegNZ8SBaGgwuYP6touiWKWDcPAi1hhEfoH
	 ecPjfRi41MZate+yZEhCCiIi7mGTEWCTnbLC+zLOE2C608K1NQ+925qC06j7umYux7D5R
	 dOqw+oqN7le+8OCWFFv5QBjHAFALHMplapLn04PaGf8hjmIHZ2llTAZI5QCTkJMQvvw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=jAMKJvXE;
	arc=none smtp.remote-ip=212.227.15.3
Received: from mout.web.de (mout.web.de [212.227.15.3])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4783606A31C
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 18:47:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4783606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=web.de header.i=l.s.r@web.de header.a=rsa-sha256 header.s=s29768273 header.b=jAMKJvXE
DKIM2-Signature:  i=1; m=1; t=1795891669;
 mf=PGwucy5yQHdlYi5kZT4=;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:I5FglOTbfxplQIYt5xhOKOOFOI69
   LQmxcvuO2msJZB/ILmQGTcEBP6mRkl8VbMSjtLk0suzi4ZLKxX55SZC/1FUu1/E39APE4brHphC
   UlMhcIrIN+04E7UurH57wNVbwUtC9cXt4pahSSLdhWq79hVAnPw3KUvXhA938sNPPcDuspGzELq
   CEyCPoAe93neG+MqKnGxKhmlnqJ32C+IKt9p3uerw4gW0qayJPzosXdJKgiKIwlxyYXZJYfH+km
   t4Wo6QGJR92FYLz2OexiS6oWIAs2PO9LbWgqCppHlrGm9c+K/mhfLyU7QsUvAQP93Gm3sfqeHIc
   SwWK6pYfFDH3aw==;
Message-Instance:  m=1;
 h=sha256:
   WIvS++qh3063i6xDG41NGBiGLyLK7j/wFhADgyHu/zc=:
   QBA9gaD40n9wLiKRUfjkiEBH4BmbZRC/YKz8p97xsUE=,
  sha512:
   oCUMzS3KTDoQ8zfMxr0+V9bRKCGL242sBxH9RfJm8BOzxiGdoXTW8b3YRTgHpevmAxXlY3zPGJKSepH0cxzXHw==:
   Sj+P+XXv2b7RUuOyuVyGd6P6RylbFj9kXFinadm72JUrJNmfjWnAgCPABzzkCO6HBwbFOgBRgTdps7o2Qht/dg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1795891669; x=1796496469; i=l.s.r@web.de;
	bh=mYk6tG1gvIRgmKvLehOv7kmRb+2bAYs3S2thGj1k6p8=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:To:From:Subject:
	 Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=jAMKJvXEipa9WeYmR1y7cdt1X+WH7lvr4HtxitpU6ZNeeceH6kJ3lgY/cXCeQelJ
	 UdMyOjYt0xEFmSS0uMONpzbfWS1wPH4Jyx0H2lrumrVH8rfJXXmqEhB75bRo0LkIZ
	 h9liEhZ7/Z9RaAHZw5rsiiIrUhoZgY9vgQUJdO+ppG/5WR0zfSTIa/vTkpiAynkGj
	 atc2xG79xpOPKdsfo/Fy5PoK1iV6249P+oTdFvdBBLchfd2ZXavxMbIPtztwdeRQW
	 qnKAIRajDyscAXDjIgL+uyPYGmjifjt6I4euYAgRLPat4UtgCqi72zz+Lp3QSstxz
	 5tYu8vMPQt/JIgDapg==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb005
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1MEUSE-1xhovX2tcw-00Eqn4 for
 <git@vger.kernel.org>; Sat, 28 Nov 2026 19:47:49 +0100
Message-ID: <6c09fc91-b461-451d-90d6-512a4f785d8a@web.de>
Date: Sat, 28 Nov 2026 19:47:49 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
To: Git List <git@vger.kernel.org>
From: =?UTF-8?Q?Ren=C3=A9_Scharfe?= <l.s.r@web.de>
Subject: [PATCH] archive: pass export-subst attribute value as parameter
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:9/M02k2IZvpRex1J65pacszn4JJqWHKHdWmrHbt08IL1y6lAYT4
 fdasL77TNwc7qkTavaYgr9C97h7sLmyKbxbOKSOXOxrv5vRg84KFQlKZL/owdh9PZZPXo+F
 mwjl+pl0pql3NggkvunGbffg4IJ0aN2GdqXmBgcqCX4y4ldahjpzx4y6yngtGRh52UdbGA2
 vLN0j1iokBMM7SOeTaZRQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:vD1yw/exWvY=;f5hb3x6ja05rvwMBwddsASmlvqv
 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

The member "convert" of struct archiver_args is used to pass the value
of blob attribute export-subst to object_file_to_archive().  That's an
unusual place and a misleading name.  Add and use an appropriately named
parameter to that function instead.

Signed-off-by: Ren=C3=A9 Scharfe <l.s.r@web.de>
=2D--
 archive.c | 12 +++++++-----
 archive.h |  1 -
 2 files changed, 7 insertions(+), 6 deletions(-)

diff --git a/archive.c b/archive.c
index 59790be986..0aa610b5c5 100644
=2D-- a/archive.c
+++ b/archive.c
@@ -86,11 +86,12 @@ static void *object_file_to_archive(const struct archi=
ver_args *args,
 				    const char *path,
 				    const struct object_id *oid,
 				    unsigned int mode,
+				    bool export_subst,
 				    enum object_type *type,
 				    size_t *sizep)
 {
 	void *buffer;
-	const struct commit *commit =3D args->convert ? args->commit : NULL;
+	const struct commit *commit =3D export_subst ? args->commit : NULL;
 	struct checkout_metadata meta;
=20
 	init_checkout_metadata(&meta, args->refname,
@@ -161,8 +162,8 @@ static int write_archive_entry(const struct object_id =
*oid, const char *base,
 	size_t size;
 	void *buffer;
 	enum object_type type;
+	bool export_subst =3D 0;
=20
-	args->convert =3D 0;
 	strbuf_reset(&path);
 	strbuf_grow(&path, PATH_MAX);
 	strbuf_add(&path, args->base, args->baselen);
@@ -177,7 +178,7 @@ static int write_archive_entry(const struct object_id =
*oid, const char *base,
 		check =3D get_archive_attrs(args->repo->index, path_without_prefix);
 		if (check_attr_export_ignore(check))
 			return 0;
-		args->convert =3D check_attr_export_subst(check);
+		export_subst =3D check_attr_export_subst(check);
 	}
=20
 	if (args->prefix) {
@@ -214,12 +215,13 @@ static int write_archive_entry(const struct object_i=
d *oid, const char *base,
 	}
=20
 	/* Stream it? */
-	if (S_ISREG(mode) && !args->convert &&
+	if (S_ISREG(mode) && !export_subst &&
 	    odb_read_object_info(args->repo->objects, oid, &size) =3D=3D OBJ_BLO=
B &&
 	    size > repo_settings_get_big_file_threshold(the_repository))
 		return write_entry(args, oid, path.buf, path.len, mode, NULL, size);
=20
-	buffer =3D object_file_to_archive(args, path.buf, oid, mode, &type, &siz=
e);
+	buffer =3D object_file_to_archive(args, path.buf, oid, mode, export_subs=
t,
+					&type, &size);
 	if (!buffer)
 		return error(_("cannot read '%s'"), oid_to_hex(oid));
 	err =3D write_entry(args, oid, path.buf, path.len, mode, buffer, size);
diff --git a/archive.h b/archive.h
index bbe65ba0f9..e5ed3283c5 100644
=2D-- a/archive.h
+++ b/archive.h
@@ -21,7 +21,6 @@ struct archiver_args {
 	struct pathspec pathspec;
 	unsigned int verbose : 1;
 	unsigned int worktree_attributes : 1;
-	unsigned int convert : 1;
 	int compression_level;
 	struct string_list extra_files;
 	struct pretty_print_context *pretty_ctx;
=2D-=20
2.56.1
