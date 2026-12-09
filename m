Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.153
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796810381;
	b=uvImCVKCHOGXdF2v/J/C0A0USOabfhADDMjF0iZZTIEISxXDbsvsi6wiHdy0r8XO2QBV
	 wf72J0PjZgQIa1JMIlBi0Hdb12jQxBu9lImecZpkaYXJ7BhTa1NPSI+MIqs0JC8F1/dh2
	 /wrWZ9s+an3pF5Y7ZJ/238wODPtIsmwpQKzshEPnzFunSZM/92+TMt9gkLtMz9oqcsgAU
	 V04i++uiT9S3COaodegZbNG9iLjkG18Del5I58z968bWeZLHrzTZznKarDpTogPJoS/QW
	 mTFcV0lUNI1yEufAbTuML9MFamhXEj8L1xTTzODWzl4i9X63UjxdJMr0elOewRX/oYA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796810381;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ZPtbwcQJygSFQ3XBrFbU9wmuAaaSTGZeX5N5BImUT1g=;
	b=0mpu37TSnVLNtMQkgc9o/ovwzmVYAIZlY2N5jTAFc8KP6SI++5GUzRuGkxQtvA4z6b0/
	 5u0UptI7VsXNTd5myMTqGQ/rX18G7+EfJKAWPeN93ee6SkOoDzbmwKC/vpLHsy03qqAU+
	 L5O7ThOs6wnfTtG1m6z3gmgBy7EFBHncGsQCLFSN7Yat7rLlReamFQLLSeUiIOmO8cP6G
	 DKjs+BBQdFAbTPmesNW2EZmC3NGgDciwjJsW3eWUuGn8G4k+gCMxv1v9y4FKHvZUn/auZ
	 aou02mP9HDN4XosBq31NqNMSL3Rc+Z+pIA888l40avNF6yrSoFppH4Wm2yXCE4jZLzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="Jit/PHHF";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a2AjBtch;
	arc=none smtp.remote-ip=202.12.124.153
Received: from fhigh-b2-smtp.messagingengine.com (fhigh-b2-smtp.messagingengine.com [202.12.124.153])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 11A7C606A31D
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 09:59:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 11A7C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Jit/PHHF;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=a2AjBtch
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 687C67A0078
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 04:59:40 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-04.internal (MEProxy); Wed, 09 Dec 2026 04:59:40 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1796810380;
	 x=1796896780; bh=ZPtbwcQJygSFQ3XBrFbU9wmuAaaSTGZeX5N5BImUT1g=; b=
	Jit/PHHF4W50VLZd7vt2vupjsZJ245CRLxJIbAA7w92dvARGGZHaBOFIU/M0rTu/
	vKI3cVsQ93TGAYKHMHw9WoPuI9qSRi51FTu6yHUshXudpZ9R4w5PeY91496e40wv
	N8AnxNzpDLF3IO0ReKdUziuDfbE/ckZA6KaCRSNnGdfs5FMrjMDdzYdlRr4xnrRf
	y+HrVl9awbNAFL8TweFDe/Yrc4CwYT3QMgQUfDiT2d+a0qE2Y0Q6VtSRaWqte83L
	BmphmgdeJiThZ51F6VDsinVGYRlPeqUDuDV1AM1bkfteIn59FQ60wDGljS27GE0Z
	RYHCDw0TSKVNF3ijIq0PZw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1796810380; x=
	1796896780; bh=ZPtbwcQJygSFQ3XBrFbU9wmuAaaSTGZeX5N5BImUT1g=; b=a
	2AjBtchThx4Hhf32TJwqX1BenBQnEe8RLnNRrxRHEvFK4dMnK9t6r94Dq/meAAd5
	iEdAnLSgM6ui2Fq9O4wzWZcP55qY7dbKVl8Y2N+hZxC3OGWeR/UUr+uH7fq+uVTc
	PCvF/ByVirOYpSr3Nx8wDHfSdeOAcBHZXzsPoxUaMx9lGHEXl3m1DRPBFUV/tZp1
	tnDRy1qsoa1YNKy3MgtOlXS7KwAAWzHO9G3BhlKrYW5QqeJMdp60lEI/OTzgrYPk
	0r3Uvw83T6HN7vCUKSyawgNvqwlkb9mj+02uddGxqiA1dMYn6dtimNNrJiSAqtEP
	vqnmBff9g84Q6PPAOZUXQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796810380; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:bN3nNC96fCbUfbXpZUqWAzhYU3tET2qnGhgFZykt7X0meiR
	lCsjp8dNSHR/daIzHh3xjoFL7Qx+XBTid2Xi30UpBmu9eeDCaO4iPoudv3ZE9XNS
	7D+mxJyawZFNzuykDMZqL9MWeKzPlllbAJPkI5laZBqYyLnZtprXKcG+BS0suuoP
	vMwlzksWrgZ5zDSxJ8A7BMRhBy2xUByIkTlAcmyQHJNwS/d7u3kNQx7UwRGIMaPj
	pO1CoPQdi7XLacLwY/KC7nXOEsFZkJc4KTc2REYek3wiVn3RD6U1jnqmIDNSkp3O
	y8kFmjKQk7R7IQ+YtpgYWjjPg+VcUxZxxB5vUvQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:p59C/UcJwxYUjdTNzmKEWVwB8lF4XVUE8/F0J28jLgY=:HQZz8a/kSwrdjoeAjX7TO7MGmXIwfQSTB5LmaK7lXlk=;
X-ME-Sender: <xms:jCYZayKZtQTDZZiZ5r5_QY6Hf0odPQQOAxLatYWgJbBAaBiB2Y4l-Q>
    <xme:jCYZaxHU3nYxScWwE68KV92qRZDQgeCBUcuDxwcFS_uTSeWp178n-bM81UHHLvrNo
    pdfqxqasOGyE9sSpBnqV06lF-gPwveGd-bPEtoVepApECnieekUQmI>
X-ME-Received: <xmr:jCYZa4X8NYlNAIMyLdwnuJ5nB-wWQkfBvVdFuLrT_XV6VrdBfxobYPNl4kt-ccAnl2Ib9w>
X-ME-Proxy-Cause: dmFkZTEc5BWUDeN2Cs3gGAmvJh/9KVkcvsnP+f5zBW33mVOewTubm2lpcIk7RsAJdtb98Y
    3x9CBB558mBer4kugL13DDEq6InFI56ROH1L1suCANvwhEyeCbf4AjuLCdpCIBBpwQ3SoW
    7+XfOF49Z8oOO1LvXWxUGyHBOPHxMH4ohAw60/9k/G9cSlt+HnU0NwazBkTIFeO4MBg9T+
    TjCkfFz/l5pR/jtCyUh2TtY9c9zR8OTY85l4a4VoC/zk01t1yazC5Z6zzqhoWWLsG5hlVt
    3ZU3B9r4XhgS9j/gOWOgJ3UspOoV3w0KDJF/vPUEsbK28hcr5FO7ISOLFqTbq/io2kLDAr
    peQjKuGLrLrqF0MLy+RZiQ21QhXQgNbqHq2IVixvmJYoMkm51wA73ylkpzA7UrlSUvdxhc
    kM1dRdUdg3UVWfS7U9uwR934tC8M8BAw67PB7hPf88v0pbAbKtnyzxbu/+MhGju+yzQ1Hr
    jx0P0nndjYqg4uQANGxAfOf5Tixg7/Uhl7sq33b+xXq+DjQ7KodgQnliOEGMXDXlEM4fRB
    StlH1UvVVov7HLOuM5oQ/UYo/6MJYx42RnAT0Ph/RS5wNQlTvdh0jNKF+qiGXPZ5xkHKnl
    61FNXYs+xFxbWPLv3/Tl4PtjXlTeWc+4/e1ER7DUmHXc8hCCoEdxkCx+MRNQ
X-ME-Proxy: <xmx:jCYZa8iD7XVzAOyhJh-ESbzix4j181MrJvZh0ACHZHTwZk5b90d8rw>
    <xmx:jCYZa5TBCyibbyCLDuv8skWXYvJIZ1dFoJrh1IKZUyA9b-Jhpjk0GA>
    <xmx:jCYZa_FQBysB1WWtceFif99a1d0TztF3ISSZu1p3lVXImnFvxsFC2A>
    <xmx:jCYZaxkGAZBnanr4PzFAmlS1A11XTkvXWs2Aica8cuEMEAqfTFOLqQ>
    <xmx:jCYZazpV6uQJNxQrJvKkdhKTgtAOWsRZrUZwfBye9dug9FFyhVi9gR6T>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA for
 <git@vger.kernel.org>; Wed, 9 Dec 2026 04:59:39 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 67b98a36 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO)
	for <git@vger.kernel.org>;
	Wed, 9 Dec 2026 09:59:38 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Wed, 09 Dec 2026 10:59:30 +0100
Subject: [PATCH 1/2] fetch-pack: respect fsck config when checking only
 objects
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
Message-Id: <20261209-pks-fetch-pack-honor-fsck-v1-1-9d88085ccf7a@pks.im>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
In-Reply-To: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
To: git@vger.kernel.org
Cc: 
X-Mailer: b4 0.15.2

When fetching a packfile we know to also optionally check received
objects for consistency depending on whether or not "fetch.fsckObjects"
is set. But there are two different cases here for how we perform those
checks:

  - When processing a "normal" fetch of a packfile we pass "--strict" to
    git-index-pack(1). This has the effect that we check objects, but we
    also check whether all objects are fully connected.

  - When processing a partial fetch or a fetch that includes packfile
    URIs we pass "--fsck-objects" instead. In contrast to the first
    case, this only checks objects for consistency without verifying
    connectivity.

This restriction exists because we don't necessarily have all objects
available to us in a partial clone or when processing packfile URIs, and
hence we simply skip those checks altogether.

This distinction was introduced via 98a2ea46c2d (fetch-pack: do not
check links for partial fetch, 2018-03-14). At that point we did not yet
have the ability to turn off individual consistency checks, which was
only introduced later with 1362df0d413 (fetch: implement fetch.fsck.*,
2018-07-27). But we only started to honor this config for the first code
path, and consequently we ignore "fetch.fsck.*" for both partial fetches
and fetches with packfile URIs.

It's unclear whether this restriction was already known at the time the
logic was introduced. In any case though, "--fsck-objects" did not yet
have the ability to configure checks as it did not accept any arguments
back then. This was later implemented via 0f8edf7317c (index-pack:
--fsck-objects to take an optional argument for fsck msgs, 2024-02-01)
though, so it's easy to fix this now.

Do so by forwarding the fsck configuration to "--fsck-objects".

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 fetch-pack.c                    |  3 ++-
 t/t5504-fetch-receive-strict.sh | 21 +++++++++++++++++++++
 2 files changed, 23 insertions(+), 1 deletion(-)

diff --git a/fetch-pack.c b/fetch-pack.c
index 55d311c0c32..a91fafb85c7 100644
--- a/fetch-pack.c
+++ b/fetch-pack.c
@@ -1058,7 +1058,8 @@ static int get_pack(struct fetch_pack_args *args,
 			 * checks both broken objects and links, but we only
 			 * want to check for broken objects.
 			 */
-			strvec_push(&cmd.args, "--fsck-objects");
+			strvec_pushf(&cmd.args, "--fsck-objects%s",
+				     fsck_msg_types.buf);
 		else
 			strvec_pushf(&cmd.args, "--strict%s",
 				     fsck_msg_types.buf);
diff --git a/t/t5504-fetch-receive-strict.sh b/t/t5504-fetch-receive-strict.sh
index 75b2b87999a..ec236e43c71 100755
--- a/t/t5504-fetch-receive-strict.sh
+++ b/t/t5504-fetch-receive-strict.sh
@@ -337,6 +337,27 @@ test_expect_success 'fetch with fetch.fsck.missingEmail=warn' '
 	test_grep ! "missingEmail" act
 '
 
+test_expect_success 'partial clone with fetch.fsck.missingEmail' '
+	test_when_finished "rm -rf dst" &&
+	git push . $commit:refs/heads/bogus &&
+	test_config uploadpack.allowFilter true &&
+
+	rm -rf dst &&
+	test_must_fail git -c fetch.fsckObjects=true \
+		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
+	test_grep "missingEmail" err &&
+
+	rm -rf dst &&
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=warn \
+		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
+	test_grep "missingEmail" err &&
+
+	rm -rf dst &&
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=ignore \
+		clone --filter=blob:none "file://$(pwd)" dst 2>err &&
+	test_grep ! "missingEmail" err
+'
+
 test_expect_success \
 	'receive.fsck.unterminatedHeader=warn triggers error' '
 	rm -rf dst &&

-- 
2.98.0.rc0.336.g4424ad2c13.dirty

