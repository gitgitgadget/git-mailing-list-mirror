Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796217606;
	b=E44AeIclIXdpWzRs8AhrXq6t/KZX4owr8AZgIXEzILpqaMTKxYwNHZ/hjAddLKG0nbNg
	 6INwKlMIvAqhdSEk/eD9UxfDu9H2OTC0X6Xx7rOjt1fNldB+wSFmRquluKec8Vn2D3VEN
	 X+ZRbJQZWGGyeE+ku6HUAY0DQ8ON+5+wLjnEIWG23MPJHCRzwCSy7I1ruaWxXnFDejLf/
	 lsIZbrAXhxU4aNOyS3fpFD40XNy2eLsIx+dXgkT0Fe4gWqZbLMnlHpefxrKWvmHITaM9n
	 Qo00/twCrYO5TPxBQnsMRNeLjqxEKhfRyJDmgQSKdFb4BwJYDY4l2QxyfD0m+UFLrmQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796217606;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=YuZFHoxMDZeenLGmCrtiPaEkijHSTbl+OUHhIeVAjYM=;
	b=Qxe19Nz/QPU2O74LFsD9EnAlhNU5Hw4vgm4NDqirwv6iWU7G7/tarLn7UrZo3DIPJo+g
	 MWuJqYT/3U1e+i+zWBjLVUoA9DewEgzNUGGdhypa3II2XmVjTF9Klz0hNgYGoT5lqGG7C
	 4dtvI16wF5V9HKCZ10YbR5cBmpZdwKeJyRH/3O0VYI6YjDMejLPyBtLOaYzC1ILHdxHj0
	 X7ZcyvoxWmDHGR9d3njecQkLavm3M2pL78saqoUhVI05d2erqtwmzftNu/iss4rfPy+3Z
	 lm6CvmUUiPpodft2Zs4B/JHZQTlGGMCiMdGDJVW0yDXpTXTNVLeqoqi3rF3u/5xX2ag==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=dhzNU5Df;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FCRCctsU;
	arc=none smtp.remote-ip=202.12.124.151
Received: from fout-b8-smtp.messagingengine.com (fout-b8-smtp.messagingengine.com [202.12.124.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C4408606A32C
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 13:20:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C4408606A32C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm3 header.b=dhzNU5Df;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=FCRCctsU
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.stl.internal (Postfix) with ESMTP id 531CF1D00143
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 08:20:05 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-05.internal (MEProxy); Wed, 02 Dec 2026 08:20:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796217605;
	 x=1796304005; bh=YuZFHoxMDZeenLGmCrtiPaEkijHSTbl+OUHhIeVAjYM=; b=
	dhzNU5DfbUyuvb9NhhE312ohW9UGnfUTaHPlSAlvA0VtTpn+Bi+aKwXoWAVbvrr/
	FXFV1eNu4L4uA6+ki6U6mcfVKwM6HtG59Y585MLZKrnSKWXwNDjhkfkPVVWIARul
	li6xbKeqlXebKu6WIPbzvj6dbuOLCN4fQm7FxZ3JYpARVdBJeJz3sB0iS5cfxAqs
	Qm3m1CYDOSvEr/Y50I6VemX3M6jYwBuT72RQ/d7a4Biohrn/mlGqTuReonFU671R
	bQNrPTdO8nhL5kwgpCpZp0jSwaKjXCAAb62YjfL+FQrQI6XhrIutGOjPIuJaoHS5
	p5oUS0U8A+x8JspF5EeIDQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796217605; x=
	1796304005; bh=YuZFHoxMDZeenLGmCrtiPaEkijHSTbl+OUHhIeVAjYM=; b=F
	CRCctsUTtVsgjiRUg79zlXFcMFqjXHJxB8niT/I8iYo2jUur9vaCbjewkSnamM+9
	M+IQr7CdnPcV2FYwUktPySo9kmkQe5RXfiVQ5TJcXCs3GgTEP1cFdYV7EadyK/fp
	tNnJkr/87dOOWjX5Qscs1zDFcVTLXe+FG75lvVUe5RJUka9bCsR39zEA+s7Smn4E
	DuUerq+SXROdq18Utyyj2zcu7DXo8PQjyZ6EaWOTTWdxrZ53BJ/KyhS54yUZz+dH
	1NZNV1meD6JPPGcGd84pQmdNIcVrBu6CK6gC+df7XMt0wXd32aVDA8S7c8M+5s/y
	bdSW+1217oTxvAW9rVnsg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796217605; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:U/qGOkW1inkPvqqbySvp3eCMIaR6IbvTJ3qD4tIW/8f18OI
	Naq1CR4yJhMEfHCPeF2QoGD7t7F8FG34b6nM23c3f1x2NG9rp+S1nc/hG8lc9Kl5
	elkqpHxN4Vz8PQLhDaCZIZV62WY2OYG3EyvylvA6Ze0eO2J41w/zC33vfVkpuOQ4
	emYkWyr899on6Ll5OArlUqzqiSGhc3MKXioApWSSvKA4c9Rb73FFvAd2X5L7T2Ne
	LeaBxIepBAC5npDBmJzFAummQfgguVB9kQG/tVQm1qEMn7cDhe1nhvk+L8JQ7R6C
	6FMaxG8rzzkGwmcJNmvzfLxYt2Gx1i/RTiWW6cg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:9n+2uJE+zhF1gNSYTVqF0d9Kd+PAoTCayRrivbosMM4=:4eOnwWjzSWCWNP6/3wGZ7ItceXHFIYyLDTWiYqeIPUw=;
X-ME-Sender: <xms:BBsQazyMrEDf94_7KYWWI5yNzqu__EhR1tG5Ta2KTQib1vB_heaRxA>
    <xme:BBsQayRe9EHkCeZTeYAh3KZHFFwHdz8X10aJ6y26J1IvhJdU1ON9KCNm-xCraJCIS
    OlOszLxIJXOEhz_1NNYynQLdNRvIJ52ZN4hBOH1gLIPq5OkHv8sQl4>
X-ME-Received: <xmr:BBsQayV7uhAWFg6Ik9yu1KOHigUv1zR-yzCZeFLFTOSwoyynSUy40w>
X-ME-Proxy-Cause: dmFkZTFk20EDMwO+LWyt9wB117u8+IEPMcbwz4V5yjPKZkfNbDONfz5BIjSuj2VIBN/9Cm
    Hilvjf1NHjriqObwsUSFv2KYEhYeC1y6hJt4dd0IE0wuioHqJh2oCTxWn8J8ZINHvBJEla
    nxI/TLirJ/6+V5C/LoDlCzo4QPFoWVrvrpw5uhavk+88gMQeBpU6sHQI9AznT2rpjgGpZJ
    iiIoamdItW+edgMxak22BIX8Bn8iYz/iEL1ldeIwL/GIbS/a9NsKIIZySF2VpgSBJ7lOKR
    ADYWtk7UNe6b133YzzkHEik+xLOUS3Q1w9lcfcK/19DJpRtOt6P7F7mYwNvSzqWPZOzhPE
    /0qkeCccMDt6HlxJoWmmdYf3cD0fmqN4hQGB0OG6HD3XR+BaqDyZI1vFyWf3RiG8IlnmuQ
    7sHd+qLc9zYz5qP1UCF/azpKMtTxAz9EqRqtUg+9amuT+k8buqLbgysWxgS2fOnXecfKSR
    xWCf3VRFb7lyVyhaA5IyUUvQrGBrhoHTrdIX+8oj7wWuMHXlrFPWv67465NIIJkT6JiYWP
    DcuBmu7TaQSKrls3wTRNzkURig4yD6pWhdZFsjqxJEae5IRAVXSp2llWQfJGh90JN6IvAW
    GOeipwgtCZbFF+YmgvA+JW8HVh0sCPjQ5h0F6QlEeiZbeY4/UZ5JfFOoevww
X-ME-Proxy: <xmx:BBsQa8a6RR_1sa36xUVsB3qSpDmuhHESykoET2uQ2CBfxyZewD_ECg>
    <xmx:BBsQaw2gR4Z-DAoBErYb1dOz0ypmC4MDeYYHtJIjkkOEHAderYdFJw>
    <xmx:BBsQa2gh3aaKw1uRnBPxAf9LC-AqGBEuK8Wv0GbBKzzPNB_pu-9CWQ>
    <xmx:BBsQa8a89TtK9EGegD2ZEznW_WCuxHH1xAeMF4_1a6oX6UYzfTEzhQ>
    <xmx:BRsQa5GpnYbg2ds83_8HCZOiR_QW0PlhH-SmQwTdkuVx0Z6axLq99Wis>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 08:20:03 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id ca7247fe (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Wed, 2 Dec 2026 13:20:03 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 02 Dec 2026 14:19:38 +0100
Subject: [PATCH v2 3/7] packfile: inline `open_packed_git_1()`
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
Message-Id: <20261202-pks-packfile-global-statistics-v2-3-bb8be4aa552d@pks.im>
References: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
In-Reply-To: <20261202-pks-packfile-global-statistics-v2-0-bb8be4aa552d@pks.im>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Toon Claes <toon@iotcl.com>, 
 "brian m. carlson" <sandals@crustytoothpaste.net>
X-Mailer: b4 0.15.2

The function `open_packed_git()` is responsible for opening a packfile.
The majority of work is not performed by it though, but instead by its
`_1()` sibling. But this sibling really only exists because we thought
it too hard to handle errors properly and close the packfile's file
descriptor on an error path. So `_1()` doesn't handle those, and instead
defers to its only caller to close the file descriptor in the error path
again.

Fix this design smell by introducing a common exit path that knows to
close the file descriptor on error. This allows us to merge the `_1()`
function into `open_packed_git()`.

While at it, rename the function to `packfile_open_pack()` to match
modern best practices. Besides that, it also gives the caller a better
idea of _what_ is being opened, as we also have functions that open
other files that belong to a packfile.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 packfile.c | 115 +++++++++++++++++++++++++++++++++++++------------------------
 1 file changed, 70 insertions(+), 45 deletions(-)

diff --git a/packfile.c b/packfile.c
index 95a97c302c7..9b03258311f 100644
--- a/packfile.c
+++ b/packfile.c
@@ -480,11 +480,7 @@ const char *pack_basename(struct packed_git *p)
 	return ret;
 }
 
-/*
- * Do not call this directly as this leaks p->pack_fd on error return;
- * call open_packed_git() instead.
- */
-static int open_packed_git_1(struct packed_git *p)
+static int packfile_open_pack(struct packed_git *p)
 {
 	struct stat st;
 	struct pack_header hdr;
@@ -492,9 +488,12 @@ static int open_packed_git_1(struct packed_git *p)
 	unsigned char *idx_hash;
 	ssize_t read_result;
 	const unsigned hashsz = p->repo->hash_algo->rawsz;
+	int ret;
 
-	if (packfile_open_index(p))
-		return error("packfile %s index unavailable", p->pack_name);
+	if (packfile_open_index(p)) {
+		ret = error("packfile %s index unavailable", p->pack_name);
+		goto out;
+	}
 
 	if (!pack_max_fds) {
 		unsigned int max_fds = get_max_fd_limit();
@@ -510,55 +509,81 @@ static int open_packed_git_1(struct packed_git *p)
 		; /* nothing */
 
 	p->pack_fd = git_open(p->pack_name);
-	if (p->pack_fd < 0 || fstat(p->pack_fd, &st))
-		return -1;
+	if (p->pack_fd < 0 || fstat(p->pack_fd, &st)) {
+		ret = -1;
+		goto out;
+	}
 	pack_open_fds++;
 
 	/* If we created the struct before we had the pack we lack size. */
 	if (!p->pack_size) {
-		if (!S_ISREG(st.st_mode))
-			return error("packfile %s not a regular file", p->pack_name);
+		if (!S_ISREG(st.st_mode)) {
+			ret = error("packfile %s not a regular file", p->pack_name);
+			goto out;
+		}
+
 		p->pack_size = st.st_size;
-	} else if (p->pack_size != st.st_size)
-		return error("packfile %s size changed", p->pack_name);
+	} else if (p->pack_size != st.st_size) {
+		ret = error("packfile %s size changed", p->pack_name);
+		goto out;
+	}
 
 	/* Verify we recognize this pack file format. */
 	read_result = read_in_full(p->pack_fd, &hdr, sizeof(hdr));
-	if (read_result < 0)
-		return error_errno("error reading from %s", p->pack_name);
-	if (read_result != sizeof(hdr))
-		return error("file %s is far too short to be a packfile", p->pack_name);
-	if (hdr.hdr_signature != htonl(PACK_SIGNATURE))
-		return error("file %s is not a GIT packfile", p->pack_name);
-	if (!pack_version_ok(hdr.hdr_version))
-		return error("packfile %s is version %"PRIu32" and not"
-			" supported (try upgrading GIT to a newer version)",
-			p->pack_name, ntohl(hdr.hdr_version));
+	if (read_result < 0) {
+		ret = error_errno("error reading from %s", p->pack_name);
+		goto out;
+	}
+
+	if (read_result != sizeof(hdr)) {
+		ret = error("file %s is far too short to be a packfile", p->pack_name);
+		goto out;
+	}
+
+	if (hdr.hdr_signature != htonl(PACK_SIGNATURE)) {
+		ret = error("file %s is not a GIT packfile", p->pack_name);
+		goto out;
+	}
+
+	if (!pack_version_ok(hdr.hdr_version)) {
+		ret = error("packfile %s is version %"PRIu32" and not"
+			    " supported (try upgrading GIT to a newer version)",
+			    p->pack_name, ntohl(hdr.hdr_version));
+		goto out;
+	}
 
 	/* Verify the pack matches its index. */
-	if (p->num_objects != ntohl(hdr.hdr_entries))
-		return error("packfile %s claims to have %"PRIu32" objects"
-			     " while index indicates %"PRIu32" objects",
-			     p->pack_name, ntohl(hdr.hdr_entries),
-			     p->num_objects);
+	if (p->num_objects != ntohl(hdr.hdr_entries)) {
+		ret = error("packfile %s claims to have %"PRIu32" objects"
+			    " while index indicates %"PRIu32" objects",
+			    p->pack_name, ntohl(hdr.hdr_entries),
+			    p->num_objects);
+		goto out;
+	}
+
 	read_result = pread_in_full(p->pack_fd, hash, hashsz,
 					p->pack_size - hashsz);
-	if (read_result < 0)
-		return error_errno("error reading from %s", p->pack_name);
-	if (read_result != hashsz)
-		return error("packfile %s signature is unavailable", p->pack_name);
+	if (read_result < 0) {
+		ret = error_errno("error reading from %s", p->pack_name);
+		goto out;
+	}
+	if (read_result != hashsz) {
+		ret = error("packfile %s signature is unavailable", p->pack_name);
+		goto out;
+	}
+
 	idx_hash = ((unsigned char *)p->index_data) + p->index_size - hashsz * 2;
-	if (!hasheq(hash, idx_hash, p->repo->hash_algo))
-		return error("packfile %s does not match index", p->pack_name);
-	return 0;
-}
+	if (!hasheq(hash, idx_hash, p->repo->hash_algo)) {
+		ret = error("packfile %s does not match index", p->pack_name);
+		goto out;
+	}
 
-static int open_packed_git(struct packed_git *p)
-{
-	if (!open_packed_git_1(p))
-		return 0;
-	packfile_close_fd(p);
-	return -1;
+	ret = 0;
+
+out:
+	if (ret < 0)
+		packfile_close_fd(p);
+	return ret;
 }
 
 static int in_window(struct repository *r, struct pack_window *win,
@@ -587,7 +612,7 @@ unsigned char *use_pack(struct packed_git *p,
 	 * hash, and the in_window function above wouldn't match
 	 * don't allow an offset too close to the end of the file.
 	 */
-	if (!p->pack_size && p->pack_fd == -1 && open_packed_git(p))
+	if (!p->pack_size && p->pack_fd == -1 && packfile_open_pack(p))
 		die("packfile %s cannot be accessed", p->pack_name);
 	if (offset > (p->pack_size - p->repo->hash_algo->rawsz))
 		die("offset beyond end of packfile (truncated pack?)");
@@ -612,7 +637,7 @@ unsigned char *use_pack(struct packed_git *p,
 
 			window_align = settings->packed_git_window_size / 2;
 
-			if (p->pack_fd == -1 && open_packed_git(p))
+			if (p->pack_fd == -1 && packfile_open_pack(p))
 				die("packfile %s cannot be accessed", p->pack_name);
 
 			CALLOC_ARRAY(win, 1);
@@ -1810,7 +1835,7 @@ int is_pack_valid(struct packed_git *p)
 	}
 
 	/* Force the pack to open to prove its valid. */
-	return !open_packed_git(p);
+	return !packfile_open_pack(p);
 }
 
 int packfile_fill_entry(struct packed_git *p,

-- 
2.98.0.rc0.245.g55e557da3a.dirty

