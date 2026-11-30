Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796046336;
	b=j7vYrOXxMQbHIhG+UMScren1LxSRksAuA5FMBuspYpfDVC+p/qIL2uYNLY7T3Hr9hctY
	 EaGDDFdwfJtgb5Y2ecRS4g03yk5CVx5XDnDE9Bh2jYOa4OKntStbClrvydEnelSgdqElA
	 PDexVTgN3kbULKh1Qc2ezYV7obp3tpOuj7pM9wpQHtWvwXUWM9ZlZu4PF6Z3iX0FEI0kc
	 UH7ohh1DKWtJiveDqFByaf2OjjLDPiGpHi66Rmu89hJqja7bnedtBiBj1KjOsBsRQ3K2b
	 nBWpCiMe5ogICcd1lJ0/0WHzJ/i9lHwO7FFqAwCHStQ5Nh4exPj3/Q7OcNx5/Q6U9ng==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796046336;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GpaV5ZW/VObtDhgVqxkY3FnLDTGkb3JYDc3jCqwP1wQ=;
	b=OIPUcOtPL3AFMGyxRWm2RMlJXP1iclHOwxioFkJzLddNksyWO/Hb+TI0rvYuzuZr+TmD
	 CA4UZ0Vp0saI/G9E0hEB7iXCQk9GIX2URcGJ4WtLETZID4FYW+PMBpu7j5hxnrTamFgAu
	 YMBHXC617MhtqeI1598IMpn3EodxxWQ5o6BR0QnXa6eaO8fxxibavqJioBHvtwiFLgnY2
	 qEAa8fOJU7hWwvaQL8PXsQWlk/heD6qWtwG0mnmSObRv7bfPxaJwAdgEBklTYm8gjcza9
	 1g4dwRSUeJ2lRhbjrAipuIcmg0holto2gU4zf2jM05FWFSC7T3hFBhiVNJVMdzPx6Ag==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=j8+qh3Pc;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.180.12
Received: from sender6-op-o12.zoho.com (sender6-op-o12.zoho.com [165.173.180.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E4F62606A332
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 13:45:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E4F62606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=j8+qh3Pc
ARC-Seal: i=1; a=rsa-sha256; t=1796046322; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=E1p+5BioczPgb+QvB/DFWXv8gAvOlzPAxTFBXEKtNbpINqls1oGQjfqpwkxu2n7expoGocD5i5wJgwNNhNqATDe1nTG/vlUtMpyU+0eAb4PatEJ4Xsz4Ei8n8vNxu+v17MlAhdG/9BQ1iLW37TA/AFuk9MS+Bp5Qg2VTTwCNi7w=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796046322; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=GpaV5ZW/VObtDhgVqxkY3FnLDTGkb3JYDc3jCqwP1wQ=; 
	b=HBGqzIVmI2v/CbFgNdJkWemviPnebQYyQbeAHHIYzDhG4GI3Iuln2PZwtKm6Nm73okoV/2g/In1AQ/EacTvSk9iqgeobGJAb8P24evdIZpc/8gueKTsT9tnUxY1fPJGvRYRMpWyxMACoGE1b2v3ZbaI9Zw1H5N/21xXqrR5ZF1I=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=j8+qh3Pc8zDPyJ3rTI87D2gSpLq6iSAp1M+77CFDRzFfsmI1zVxB1cn4TkVyso69Gr6ku3bnhK9ItN/wDdttIj2xnHS1Y02zYgIVzSwO3QV+XET/DPbe3rHkfnsi84vnf12K8WyI//SjnwVYsLahRFr4o8rjX334guHSA3zIcQc=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=GpaV5ZW/VObtDhgVqxkY3FnLDTGkb3JYDc3jCqwP1wQ=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 179604632117337.25952397339961;
	Mon, 30 Nov 2026 05:45:21 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"Eric W . Biederman" <ebiederm@xmission.com>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v3 3/4] object-file-convert: match tree, parent and mergetag headers by key
Date: Mon, 30 Nov 2026 15:43:24 +0200
Message-ID: <ed6dcdd93dde4294ad940e501b52f44b43d41be9.1795455594.git.adrian.ratiu@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795455594.git.adrian.ratiu@collabora.com>
References: <cover.1794932695.git.adrian.ratiu@collabora.com> <cover.1795455594.git.adrian.ratiu@collabora.com>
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

convert_commit_object() only enters the "tree ", "parent " and
"mergetag " cases when something follows the space.

A line like "parent \n" falls through to the final "else", which
rejects any line it does not know.

The next commit makes that "else" copy unknown lines unchanged. Then
"parent \n" would be copied into the compat object instead of being
rejected. Worse, a "mergetag " line whose tag starts on the next line
would be copied together with the unconverted object ID in that tag.

Use "<=" instead of "<", so that these lines enter their own case and
are rejected there.

An empty "tree " or "parent " fails the length check before
parse_oid_hex_algop() is reached. An empty "mergetag " leaves a tag
that doesn't start with "object ", which convert_tag_object() rejects.

This doesn't change behaviour: these lines are rejected as before,
only now with an error saying why, e.g. "bad parent in commit".

Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
---
 object-file-convert.c | 6 +++---
 1 file changed, 3 insertions(+), 3 deletions(-)

diff --git a/object-file-convert.c b/object-file-convert.c
index 63ee18630b..af14cf8300 100644
--- a/object-file-convert.c
+++ b/object-file-convert.c
@@ -167,7 +167,7 @@ static int convert_commit_object(struct repository *repo,
 		if (!eol)
 			return error(_("bad %s in commit"), "line");
 
-		if (((bufptr + 5) < eol) && !memcmp(bufptr, "tree ", 5))
+		if (((bufptr + 5) <= eol) && !memcmp(bufptr, "tree ", 5))
 		{
 			if (((bufptr + tree_entry_len) != eol) ||
 			    parse_oid_hex_algop(bufptr + 5, &oid, &p, from) ||
@@ -179,7 +179,7 @@ static int convert_commit_object(struct repository *repo,
 					     "tree", oid_to_hex(&oid));
 			strbuf_addf(out, "tree %s\n", oid_to_hex(&mapped_oid));
 		}
-		else if (((bufptr + 7) < eol) && !memcmp(bufptr, "parent ", 7))
+		else if (((bufptr + 7) <= eol) && !memcmp(bufptr, "parent ", 7))
 		{
 			if (((bufptr + parent_entry_len) != eol) ||
 			    parse_oid_hex_algop(bufptr + 7, &oid, &p, from) ||
@@ -192,7 +192,7 @@ static int convert_commit_object(struct repository *repo,
 
 			strbuf_addf(out, "parent %s\n", oid_to_hex(&mapped_oid));
 		}
-		else if (((bufptr + 9) < eol) && !memcmp(bufptr, "mergetag ", 9))
+		else if (((bufptr + 9) <= eol) && !memcmp(bufptr, "mergetag ", 9))
 		{
 			struct strbuf tag = STRBUF_INIT, new_tag = STRBUF_INIT;
 
-- 
2.56.1

