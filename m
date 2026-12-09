Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818836;
	b=Ij2qjoZJdukIgFj/h6mTYpTUNW6HXIFazidm5EdTVDuCuEsv14lmXRVn1Dpia7Dzm3zf
	 p+KHxUppXRt0krnNQpobLOPKUR1i32mk/+8P+E51j1I7P/rIHmO/a9HmAJTZGuGjQW2ZZ
	 jqBGrQ66R/Kil+SSFK6zb80/5MSPVMscVi/KhaBhbhenKsPwfNrpnIa+w0HdhEBBZw5/b
	 SWQ5oNekstvu6yOBvJ1oCUFDlodVtMfz5+MdWA7XCnVKbZhgC5Uww8giyNhbZo+9ElyCg
	 EkNlLNJVd2ZgiMcj+lAA46ml1cf6zBqOEL6gFfYxSEFYhWtxnA0F2bbupCC+r9T2c0A==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818836;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=fHXV47+WX1CUSDMmmN5v01n02lp4nQAy4fDAR9dkSOU=;
	b=Mm1uFLfJNmaJPy6HgfUraZDsa4Tj+S8T3+RzTalwTaeYj3/XsT4a23yFiv84uIaPHjsN
	 gbfyLcUOUGvuJG5nuIqtt4E3P4XvEumPzPXbaJbrQhInNnZ717A5nfZSZ3vwearQKJxJR
	 FVaFadNDtHDKWCpjOhWXJKbCA8nQ4cQxyJTykDQZYSvEVVHyDyD0rjIK3PvUd8g1Sjwj/
	 E1mQoYKspqXRAOwcaYYOUMKmFsbTRoV4gPdUrwHfYvvgt++0DTkHJ9RIKaX1y8X9gJ60g
	 Pp3eq1iOntwOJO7V1/Y+u4VUbPbta3oKZCxynJj+wIWU5YUOgh9QbewpQyE9vJNLJtA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Xp6XhDPf;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.12
Received: from sender5-op-o12.zoho.com (sender5-op-o12.zoho.com [165.173.182.12])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B576D606A33F
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B576D606A33F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=Xp6XhDPf
ARC-Seal: i=1; a=rsa-sha256; t=1796818825; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=A0kV9u1nwoJpTlm0DTdfUSft6fH+/SeQc6//xAFjYehQIMsFQZhzTfwCB/D9o4iLLa5Dbc63Niu4FhPTnL9oa6XELl/fDgefMPyclj/uGYd2UBvPB2/97RRprCEmahm6DbgFQZAG36LYHFwvU5QK+oW5C7WLey/iCAWfRRzpUw4=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796818825; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=fHXV47+WX1CUSDMmmN5v01n02lp4nQAy4fDAR9dkSOU=; 
	b=X5CVrF7mXbJqfzXRm3WUa/j/nOjOuuJ78eBjVjeyQg4J6l18tQzB4hFpjfCbRThhpPEJPK/HdToCX/ItvO0xT1ma1YONfs8AqMX+fyt9hviI8BHAO2J7v4wf6K4/h9RjUxjk6w7FtaNcan29/W/6qEBMU4TYdIJvAbNT1hldvYo=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=Xp6XhDPfMHmPfsy6hyO+LIAMqsGgA94z+ntgDV0SO40F2GQy3pw29ew5OVJxAfqs8pHrKVvkDGNlMKobprzrbaUG9k9KFxT1B7R0wDOD0RhV5SFm3ZQ9xYhLjGEd1fscWbHRChR0llHMrDwuvtHVOzCFHH74aBpnRrUwsB3LmKo=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=fHXV47+WX1CUSDMmmN5v01n02lp4nQAy4fDAR9dkSOU=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796818823812199.04864338784876;
	Wed, 9 Dec 2026 04:20:23 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org,
	"Eric W . Biederman" <ebiederm@xmission.com>
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v4 3/5] object-file-convert: reject continuation lines after tree and parent
Date: Wed,  9 Dec 2026 14:16:42 +0200
Message-ID: <20261209121644.277992-4-adrian.ratiu@collabora.com>
X-Mailer: git-send-email 2.56.1
In-Reply-To: <cover.1795455594.git.adrian.ratiu@collabora.com>
References: <cover.1795455594.git.adrian.ratiu@collabora.com>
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

convert_commit_object(), which converts commits to the compat object
format, copies continuation lines after any header, including after
tree and parent.

Git never writes continuation lines after these two headers and fsck
rejects them, which is the correct behavior, so make the conversion
logic match it.

For example, git-fetch(1) doesn't run fsck by default, so a fetched
commit can have the continuations, e.g. with an object ID:

    tree <SHA-1 ID>
    parent <SHA-1 ID>
     <SHA-1 ID>

In a SHA-1 repo with SHA-256 compat IDs, that ID is then copied into
the compat object without being converted:

    tree <SHA-256 ID>
    parent <SHA-256 ID>
     <SHA-1 ID>

So reject continuation lines after tree and parent, matching fsck.

Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
---
 object-file-convert.c         |  6 ++++--
 t/t1016-compatObjectFormat.sh | 21 +++++++++++++++++++++
 2 files changed, 25 insertions(+), 2 deletions(-)

diff --git a/object-file-convert.c b/object-file-convert.c
index 63ee18630b..2987c8bbac 100644
--- a/object-file-convert.c
+++ b/object-file-convert.c
@@ -171,7 +171,8 @@ static int convert_commit_object(struct repository *repo,
 		{
 			if (((bufptr + tree_entry_len) != eol) ||
 			    parse_oid_hex_algop(bufptr + 5, &oid, &p, from) ||
-			    (p != eol))
+			    (p != eol) ||
+			    ((eol + 1 < tail) && (eol[1] == ' ')))
 				return error(_("bad %s in commit"), "tree");
 
 			if (repo_oid_to_algop(repo, &oid, to, &mapped_oid))
@@ -183,7 +184,8 @@ static int convert_commit_object(struct repository *repo,
 		{
 			if (((bufptr + parent_entry_len) != eol) ||
 			    parse_oid_hex_algop(bufptr + 7, &oid, &p, from) ||
-			    (p != eol))
+			    (p != eol) ||
+			    ((eol + 1 < tail) && (eol[1] == ' ')))
 				return error(_("bad %s in commit"), "parent");
 
 			if (repo_oid_to_algop(repo, &oid, to, &mapped_oid))
diff --git a/t/t1016-compatObjectFormat.sh b/t/t1016-compatObjectFormat.sh
index 9cafcee509..115cb47b7f 100755
--- a/t/t1016-compatObjectFormat.sh
+++ b/t/t1016-compatObjectFormat.sh
@@ -188,6 +188,27 @@ do
 		eval signedtag4_${hash}_oid=$(git hash-object -t tag -w ../${hash}_signedtag4)
 	'
 
+	test_expect_success "reject fetching a $hash commit with a continuation line after tree or parent" '
+		test_when_finished "rm -rf ../${hash}_plain" &&
+		git clone --no-local . ../${hash}_plain &&
+		oid=$(commit2_oid $hash) &&
+		git cat-file commit $oid >../${hash}_commit2 &&
+		for header in tree parent
+		do
+			awk "{ print } /^$header / { print \" $oid\" }" \
+				<../${hash}_commit2 >../${hash}_continuation &&
+			bad=$(git -C ../${hash}_plain hash-object --literally \
+				-t commit -w ../${hash}_continuation) &&
+			git -C ../${hash}_plain branch -f continuation $bad &&
+
+			# unpack-objects converts the objects it receives,
+			# unlike index-pack
+			test_must_fail git -c fetch.unpackLimit=100 \
+				fetch ../${hash}_plain continuation 2>err &&
+			test_grep "bad $header in commit" err || return 1
+		done
+	'
+
 	test_expect_success 'rev-parse maps oid of object borrowed from alternate' '
 		for repo in alt borrow
 		do
-- 
2.56.1

