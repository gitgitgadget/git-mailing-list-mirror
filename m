Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796818835;
	b=XrY3YW+fDa6v83o+38kC0cPnOL24nnQoQBCkmcNP8lFhW3WxBcC7Z8GOFEy+AIq5cEQo
	 Z1YJjqrdk53BH+bUPO/Q66tvybCnKdqOXlxv469WsMwQXKlsjwBXZdqkNuhtIQuySUK3U
	 Xld1jRkEbF8XCGEGEO3ldqtNmpEs4hVvL6j6pvMMty67lF+l77u8bVm0bmZOXaPhjA9NB
	 AoEJWn3CqWI5QwVhO/HiG/h4PVOLr57aJAlbDnUE2kmCeBKgOCUVEtjcJ7PLNOfENxFxg
	 AeEqJUL7N2OnxlYxzSRNofxyAa491f4unegrCXGGZITYvbRD2KvSKqP8R1UzNY7V1gA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796818835;
	h=DMARC-Filter:DKIM-Signature:Received:From:To:Cc:Subject:Date:
	 Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=TZB47u6cujNiKxc1xGcYAAJY5x3c+AC3nxUkfABmECY=;
	b=4RHdKVIsMiukYGfNhFqzGKtDSZtG0Rb0WSRZcmpHllD0ee32imFGcZu7vj3HZqZdj4wf
	 BsuwcIRCla1x82mQmKXr5DkmU6WCsHoh41SSGd1sy5nlaEdmm7n2YRzKbteaSAT1twlcK
	 igVtpmYfsNgwZDTM0FOPUmgbCSXmhsRvSyX+GdnsAIhCHMWwpzx+WROJSpbS/IQDCWgCr
	 zec1jNxbJ9pULhXZ5/lx1wLlNdc/ZmITBwWPrtm9TtzcF95K/YZTcd1RES3ezYK9HPzcR
	 oAHRzX85Moi/e1gH+/dAJ7NXPhlpqUZVYWk2b8QgU40u7swKvvcxXdW/zQoBsyzRLJQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=collabora.com;
	spf=pass smtp.mailfrom=collabora.com;
	dkim=pass header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=MqMq3ICe;
	arc=pass header.oldest-pass=0 smtp.remote-ip=165.173.182.119
Received: from sender5-pp-f119.zoho.com (sender5-pp-f119.zoho.com [165.173.182.119])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 40AEA606A686
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 12:20:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 40AEA606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=collabora.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=collabora.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=collabora.com header.i=@collabora.com header.a=rsa-sha256 header.s=zohomail header.b=MqMq3ICe
ARC-Seal: i=1; a=rsa-sha256; t=1796818823; cv=none; 
	d=zohomail.com; s=zohoarc; 
	b=BnBsHW8QGZkyX+O2p8gJNC0f5KvlZmERVNxuUZAGkj8fQZB4MsYtLlFJwLMk8/h6eSuWb8QnRB+My32pAlfZpqYKhoLjrXp4z/h4cm5Ok4x/htSeO24AjJKK6FBzWhQTvjRAP9+zDZO56hSb6lVi3pyN6E+/PCNWmiQYi0F9IMQ=
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=zohomail.com; s=zohoarc; 
	t=1796818823; h=Content-Transfer-Encoding:Cc:Cc:Date:Date:From:From:In-Reply-To:MIME-Version:Message-ID:Subject:Subject:To:To:Message-Id:Reply-To; 
	bh=TZB47u6cujNiKxc1xGcYAAJY5x3c+AC3nxUkfABmECY=; 
	b=XedHpyxWmwEl30AN4TbSoTkjJ8/ErXIkQalLJSLft8LtysOR4H8eDNglfzSjVi3iSFt15YuqkU9zu0CnxxVv+3k9ZOhltKJvtiLAKHF2+s6+16FwHGIm0opk0Ad4GPFp8ibsgttXckOUKfQf9KzFZZhebyBIfIPW0I3cbUoX7pY=
ARC-Authentication-Results: i=1; mx.zohomail.com;
	dkim=pass  header.i=collabora.com;
	spf=pass  smtp.mailfrom=adrian.ratiu@collabora.com;
	dmarc=pass header.from=<adrian.ratiu@collabora.com>
DKIM-Signature: a=rsa-sha256; b=MqMq3ICekVnUHqshpe8L3WKhB2Pskt7LkkKG2ObEh+w08OS2IWhKABSlCBQxOBP7UnohuIssk+2Nm9I1fN4J1lYFxEmioxA9ktM4k25h0ja3IdnGMHj9PJX0Hi4yNBZ0bSOUD5ZXEQkzrkn8WB+ia4Y7MGG9Mltv+dA174V0+fs=; c=relaxed/relaxed; s=zohomail; d=collabora.com; v=1; bh=TZB47u6cujNiKxc1xGcYAAJY5x3c+AC3nxUkfABmECY=; h=Content-Description:Content-ID:Content-Type:Content-Transfer-Encoding:Cc:Date:From:In-Reply-To:List-Subscribe:List-Post:List-Owner:List-Id:List-Archive:List-Help:List-Unsubscribe:MIME-Version:Message-ID:Resent-Sender:Resent-Cc:Resent-Date:Resent-To:Reply-To:Resent-Message-ID:Resent-From:Sender:Subject:To:Date:From:Message-Id:Reply-To:Subject:To:Cc;
Received: by smtp.zohomail.com with SMTPS id 1796818821456353.301355811333;
	Wed, 9 Dec 2026 04:20:21 -0800 (PST)
From: Adrian Ratiu <adrian.ratiu@collabora.com>
To: git@vger.kernel.org,
	"Eric W . Biederman" <ebiederm@xmission.com>
Cc: Adrian Ratiu <adrian.ratiu@collabora.com>,
	Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	"brian m . carlson" <sandals@crustytoothpaste.net>
Subject: [PATCH v4 2/5] rev-parse: die when --output-object-format cannot map an object
Date: Wed,  9 Dec 2026 14:16:41 +0200
Message-ID: <20261209121644.277992-3-adrian.ratiu@collabora.com>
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

"git rev-parse --output-object-format=<compat-format>" should print
the compat ID of an object when extensions.compatObjectFormat is
enabled.

Git however doesn't record a compat ID for every object, e.g. for
objects received by a fetch that goes through index-pack.
For such objects, rev-parse silently prints the wrong ID: it prints
the storage ID where the compat ID is expected and exits with 0.

This happens because rev-parse ignores the repo_oid_to_algop() return
value. When no mapping is found, that function fails and leaves the
ID unchanged, so the storage ID is what gets printed.

Fix it to die with the same message as pack-objects. The other callers
of repo_oid_to_algop() already check its result.

Note that this only covers the "rev" and "^rev" arguments, e.g.
"git rev-parse --output-object-format=sha1 main ^next". The other
ways rev-parse prints object IDs ignore the output format, so they
still print storage IDs:

 - the "A..B" and "A...B" ranges,
 - the "rev^!", "rev^@" and "rev^-" shorthands,
 - the object named by --default,
 - the refs listed by --all, --branches, --tags, --remotes, --glob
   and --bisect, and the objects listed by --disambiguate.

Fixing these would be a bigger change, so it is left for a future
series.

Signed-off-by: Adrian Ratiu <adrian.ratiu@collabora.com>
---
 builtin/rev-parse.c  |  8 +++++---
 t/t1500-rev-parse.sh | 14 ++++++++++++++
 2 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/builtin/rev-parse.c b/builtin/rev-parse.c
index d2154eac8d..f4b5a31aff 100644
--- a/builtin/rev-parse.c
+++ b/builtin/rev-parse.c
@@ -1171,9 +1171,11 @@ int cmd_rev_parse(int argc,
 		}
 		if (!repo_get_oid_with_flags(the_repository, name, &oid,
 					     flags)) {
-			if (output_algo)
-				repo_oid_to_algop(the_repository, &oid,
-						  output_algo, &oid);
+			if (output_algo &&
+			    repo_oid_to_algop(the_repository, &oid,
+					      output_algo, &oid) < 0)
+				die(_("cannot map object %s to %s"),
+				    oid_to_hex(&oid), output_algo->name);
 			if (verify)
 				revs_count++;
 			else
diff --git a/t/t1500-rev-parse.sh b/t/t1500-rev-parse.sh
index 30bf8a4d0a..a945f421da 100755
--- a/t/t1500-rev-parse.sh
+++ b/t/t1500-rev-parse.sh
@@ -241,6 +241,20 @@ test_expect_success RUST 'rev-parse --show-object-format in repo with compat mod
 	)
 '
 
+test_expect_success RUST 'rev-parse --output-object-format with unmapped object' '
+	test_when_finished "rm -rf unmapped" &&
+	git init --object-format=sha256 unmapped &&
+	# write the object before enabling compat, so it gets no compat mapping
+	oid=$(echo unmapped | git -C unmapped hash-object -w --stdin) &&
+	git -C unmapped config set extensions.compatObjectFormat sha1 &&
+	echo $oid >expect &&
+	git -C unmapped rev-parse --output-object-format=sha256 $oid >actual &&
+	test_cmp expect actual &&
+	test_must_fail git -C unmapped rev-parse --output-object-format=sha1 $oid >actual 2>err &&
+	test_must_be_empty actual &&
+	test_grep "cannot map object $oid to sha1" err
+'
+
 test_expect_success 'rev-parse --show-ref-storage-format' '
 	test_detect_ref_format >expect &&
 	git rev-parse --show-ref-storage-format >actual &&
-- 
2.56.1

