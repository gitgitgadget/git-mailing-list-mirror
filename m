Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257674;
	b=O9ksecMhjBfJgqsQMgC9b1BpQpJIsdrrm2FAa4uNGV6Ct7vOwgciMMaURi6FE3MWwIQb
	 9bLZE6UwxJsWZ2nwWNbSaXOSdxHdF1F7QCq5XlyoTAEORGM3hnFS7WCnUxpmi7B7f/9JQ
	 6YnaBLXhZENee3AlP1RDIxdIK3lGti9DToTuQttDyzI4jyJHzvO86JGFLwm29XJnMiE8Z
	 P4Dy68kmUZHFA/Kgr1CQdQQvNJ2WmAdCoANPBn9foTfOJTn7lYIZ8xCcQlODPSjux2ZZV
	 Afcp6Z2XiSgHqIN66POi8lC4WuMoKhXEPeY9RDRBl1W/z1VKSfdBQfQiDUnC/NA/hrw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257674;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Date:Subject:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:Message-Id:References:In-Reply-To:To:Cc:
	 X-Mailer;
	bh=ppc4Xe9DhK0Yk5dk7nIa56/syP8D9OSbcpIzSs7gdhk=;
	b=fBMJABoODuJsMprfCbwQ3ajpy3cNR0TsueMhiJ/Zt8+CdIQuG//DO4u7IcfnbJ3J9+zI
	 ra0JBt0imuznmrJhboZtPNpvfInVFOoOZzkH8yt4/jpE54XgaEwzfQJoP9vH0Lwqa0oTB
	 x1Sk3pl2W9xuDiDIotjCsYIKbdYguzUkNXDYJnsRh1GRovwkEVd8KPhxwXQaevHfFeWHw
	 kmwPyDOARD8vytDTSYmU3arvghBbu+YHiCz2cYOSkElz42eCrGfy5FjFNXARQbXWJ2w6Q
	 vnNnNZpudmxcFHgddsNz0t6L0vzcfHvTRKC5Q5pilVjffAUWsyktP9MpegSRQya9m5g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="MWrH/P8A";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c7GGmPGO;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id CCB95606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:14:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org CCB95606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MWrH/P8A;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c7GGmPGO
Received: from phl-compute-08.internal (phl-compute-08.internal [10.202.2.48])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 0F3F5140026E
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:14:33 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-08.internal (MEProxy); Mon, 14 Dec 2026 09:14:33 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257673;
	 x=1797344073; bh=ppc4Xe9DhK0Yk5dk7nIa56/syP8D9OSbcpIzSs7gdhk=; b=
	MWrH/P8ASB+AN/XSUYlHbUPYDYM4p+QxLgCaT342ABFSMyG3k+L+BnQeXouOJSdv
	iDjOo9skQ6Q9jSJ7znkGpHA75Q4uaJ5DqxpgFl/5tZYM+ioV3qAahyjOFBuEJ9Mx
	646epVSTyWEqzmZzZHqSJtvT0UQ5drvXDeQbuQFqY+LHjsIKLajoqmtntD0ucFrT
	diWbmMdoMqAANvn1YKkxti8/iIiw6/kiPo3LStFGfEI/VOt3gSBZ5dZjB+u6XNjZ
	3JToMa5wcs7MWeX6/M1199oc9maPvkV2XeOB0Aqw44+Ciy2NlKpVvsDkVjCpvNAA
	FYIu3cPTZ5k5bOaSGsx3jQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257673; x=
	1797344073; bh=ppc4Xe9DhK0Yk5dk7nIa56/syP8D9OSbcpIzSs7gdhk=; b=c
	7GGmPGOL3ILuPLgsTSyR2XV75h/NfttZXWKXIwgOkDmQG2SWqVsu/rCitkKYAqwN
	1cwzVQpjIEvW8B9/Nr3NHqCyMjFusiy65wV95axtfO4F4Guo3BRMBehS/GUka1PX
	JC42Qlm+N1ldFFluCoLtlb/8E7sfUb8XOlbr5SCyMmlnm0UJyhjSkN9UX+tDYfFR
	TF9VjOvZrrFXxZx8+xA7HZeNcYsAv7nVzgpRpPWVhcntzlPP13jKr/RLBEgd484E
	BPA/W5o5nsmhIicAP4hBip85PbnP9QeXK9LjudR6iy32lsliDqdE5TuIb47AF2AD
	RYf4Y/qQTqwjkPFDrQnag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257673; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:jB4jRHaUTfNURcYSaL0GAS+9Obr5PTIZbJfHz7IW16AI3gK
	+IJ3DIn1Hfj9xlD12D6oLbuU4l/aipbN0UuTfy+NHPopx4JY+lDTGup7a713KSCF
	e4Zu0PYmks5CRbEp4c7cRfgMq22j5FzsueypY28B1gAr+DQuYGZ/3wSlV0s37XV4
	cRZw2nb9VFZ3sOQY99UOWFS0EzrCXQXo3gv7gFQ+8O86VnFGFBXbWDKHCPsMsCdT
	bOOSYwdueB2cEFZOnN0n51mi0cwluKNLo0U/Y240BgjOP+L7xbxCymrVHOaAxQS3
	kUIhTCY27Aw9Mg0Sz/tgOKwOZA5zIEl16rDDk+A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:KuiM3Os6SLAJhNfQEvljgqTi+M2rMDgrmLsc1AOVScA=:a2uDpXLABVXox9n8AK1KH1RrkwBbFTrxUwvlyq4r2TY=;
X-ME-Sender: <xms:yPkfawwF0gqnwL8dRfn6-w7_EG7waSnZlyhzjgaylBARNC3w5kyqIg>
    <xme:yPkfa7vl1gwHh_-bRUv8t9YrcYLWwYc5m6h7C4plJbz7nnzTea-dqaa1HBt68yEs_
    4aQUmi73MgWF2Ngiye1G2dXatIfGwTD7_YGMYuy340_Eh0wWFmxyWQ>
X-ME-Received: <xmr:yPkfa_vax7BdannzWaiCTh2R1r-dIZYcGSrsrFJXOPzdgIp9uBUmgQ>
X-ME-Proxy-Cause: dmFkZTEAYSWvaZuXCJXcDw2sqjNF2vpOd5t+BeHYjmjbDqvSTJumjxZwFPXnCO25lly7sg
    7c5EDmM8ZQSXeqyYPLU6OwjkvKyi0SoLbXDRnKMhEMUlHXk6Jwyd3qLnFbQNxWMqYKKh1E
    jLdGArGY1KvnK4SCtRIAS/zc5lPoXMTzHihBlmmk6eNs59gFe2UV6ssWa2IgzFg6lMwC0a
    4L0XnriCM88sQgaK/hg2Ts7KyDpC9YDog7HJWau8z3QL7iFr1DdAaiZ0O+8tI8hyxm+rDH
    /0sOfEyPDjCMhGlhVa1o1N12PpaRD8qnDQtR+QGSMHELW6ha3yIOtEKjY3d6hE0SYk7FZ0
    +dVt1nnWS45JS/C3pab0pStnkx2iTxYRHTSwxyEW74IGX+D5wnAv7rlcarA6//O4SfhjLC
    Lw714bqUAK3tr5SCNj8+mBGRG3d0fiK0nbaNqCNfp8Y2h5e+koq5Xkt0nbmtkHc/O9dysj
    tzCnZXWaUizDuCURu7nH1uQTNDj26pH5j1EmVh4dvqIBiLk8dRKHFJp5acTnlT8VT5hE1T
    cGdQEQ3jj4uD15bPtTOZeCfWFLfUj3YeYIoXGSuilgz50Owg3YAkN6HbAzB3ml6uIB3BRN
    /crDAAxKeiv5/SBcOZCEOa2Acw9GW53p2GlUd5LiJswJjHL56QLGJ2J4ABwg
X-ME-Proxy: <xmx:yPkfa4NCBEaz8Z_3zojgzUjhwB1PgDMDkY9RsdDS2rlrZKSiAVaq9Q>
    <xmx:yPkfa11_t_hAa4a2_qSixolJouVF11CO5xEvOMp1RDlrRUz8-LVAdA>
    <xmx:yPkfa8NJ3Nx1OxZ3JwdCdkVtila-CUEaZZRyq9dcWOtkzoe_FpLZJQ>
    <xmx:yPkfa92jp3u94xu1uXDV-VbeqEaacYN5aTjq5oWoKSTMVf3pVmMiAQ>
    <xmx:yfkfa7vn26mSwOSrj3tdoA1UfynjWVJJghBdt2M3hdDv4kMpvdSXvZRK>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:14:32 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id da3d9ebf (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:14:31 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Date: Mon, 14 Dec 2026 15:13:57 +0100
Subject: [PATCH v3 7/7] bundle-uri: respect fsck config when unbundling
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
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-7-dc9578082a01@pks.im>
References: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
In-Reply-To: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

When fetching bundles via bundle URIs we optionally check the contained
objects for consistency, depending on whether "fetch.fsckObjects" or
"transfer.fsckObjects" is set. But similar to preceding commits, we
don't honor "fetch.fsck.*" when unbundling.

Fix the bug by propagating the configured fsck message types into the
options that we pass to `unbundle()`.

Signed-off-by: Patrick Steinhardt <ps@pks.im>
---
 bundle-uri.c                |  5 +++--
 t/t5558-clone-bundle-uri.sh | 27 +++++++++++++++++++++++++++
 2 files changed, 30 insertions(+), 2 deletions(-)

diff --git a/bundle-uri.c b/bundle-uri.c
index c8476f8f32b..287e851be49 100644
--- a/bundle-uri.c
+++ b/bundle-uri.c
@@ -421,9 +421,10 @@ static int unbundle_from_file(struct repository *r, const char *file)
 		.flags = VERIFY_BUNDLE_QUIET,
 	};
 
-	/* NEEDSWORK: we currently ignore configured `fsck_msg_types`. */
-	if (fetch_pack_fsck_objects(r, &fsck_msg_types))
+	if (fetch_pack_fsck_objects(r, &fsck_msg_types)) {
 		opts.flags |= VERIFY_BUNDLE_FSCK;
+		opts.fsck_msg_types = fsck_msg_types.buf;
+	}
 
 	bundle_fd = read_bundle_header(file, &header);
 	if (bundle_fd < 0) {
diff --git a/t/t5558-clone-bundle-uri.sh b/t/t5558-clone-bundle-uri.sh
index e86ed7d30ca..8664cf18900 100755
--- a/t/t5558-clone-bundle-uri.sh
+++ b/t/t5558-clone-bundle-uri.sh
@@ -90,6 +90,33 @@ test_expect_success 'clone with bundle that has bad object' '
 	test_grep ! "refs/bundles/heads/" refs
 '
 
+test_expect_success 'clone with bundle that has bad object honors fetch.fsck.<msg-id>' '
+	# Unbundle succeeds when the offending message is ignored.
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=ignore \
+		clone --bundle-uri="clone-from/bad-object.bundle" \
+		clone-from clone-bad-object-fsck-ignore 2>err &&
+	test_grep ! "missingEmail" err &&
+	git -C clone-bad-object-fsck-ignore for-each-ref --format="%(refname)" >refs &&
+	test_grep refs/bundles/heads/bad refs &&
+
+	# Unbundle succeeds when downgraded to a warning, but still reports it.
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=warn \
+		clone --bundle-uri="clone-from/bad-object.bundle" \
+		clone-from clone-bad-object-fsck-warn 2>err &&
+	test_grep "missingEmail" err &&
+	git -C clone-bad-object-fsck-warn for-each-ref --format="%(refname)" >refs &&
+	test_grep refs/bundles/heads/bad refs &&
+
+	# Unbundle fails when explicitly configured as an error, but clone
+	# can still proceed.
+	git -c fetch.fsckObjects=true -c fetch.fsck.missingEmail=error \
+		clone --bundle-uri="clone-from/bad-object.bundle" \
+		clone-from clone-bad-object-fsck-error 2>err &&
+	test_grep "missingEmail" err &&
+	git -C clone-bad-object-fsck-error for-each-ref --format="%(refname)" >refs &&
+	test_grep ! "refs/bundles/heads/" refs
+'
+
 test_expect_success 'clone with path bundle and non-default hash' '
 	test_when_finished "rm -rf clone-path-non-default-hash" &&
 	GIT_DEFAULT_HASH=sha256 git clone --bundle-uri="clone-from/B.bundle" \

-- 
2.98.0.rc1.299.g237ac43ce3.dirty

