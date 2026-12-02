Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249701;
	b=iV2XAcb61QIGwhvtJ6a5hVDbqi7RtQuWk+270zclVr9xPK0jo5gcnaMtReO6aamYx4+M
	 xsvRjlqqsK6nbBfn56A98mGU5SFxOJBA/3lhBuwNiBSJvo6BaxO63OgqwCNeSHMmBS8UT
	 tiihBN92sdORfQpBg3Ur1U5QdlqAzJHAeBjmLLGjXyB5OKu32rwIphKgd14qwLDbKlrxt
	 nCOMNi6qQnIGw4am6o09ELqpVoOk/vZZbZIVHI6uBq5zAV6GMaUaas72NZ9+KsmkymaBL
	 6ftnMiGzB3Y2fcX3MlCzAw2NYfHSv/vE1oFObsC5b8/a8yOSlf8jVD8w3up0k06p99g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249701;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=chRF7KNx2w/sc7SkaT+O+rTmqLBr4VDs1X97ZHXjYMw=;
	b=Q90LFcXBwYCCPalacdbRK6quamykuM438eIo5PHN9Eg6oQ694+ar5zXxvYNILizmOTiM
	 a4PoKaa7ga4hRFEEJwBA1VPNS7APx02n78wggun2iizejNyEY7Jz5BGKDgK7gifRyY/EH
	 yuPypFhJMChQIHDWOIkZlDfvoGYUi1wKStMGzU3K3Gx6C7hKgvhI7TZIUlLy+ZXVO0Wsy
	 vAbhGuaa0Fdx5CKuM0vK9ZvSK4RGDEOZA5YxqvjupLN/yxTZ/1Rneas1o5xoasxmXTXen
	 uIZazBSfKzk0l3HocRfIa1ekqoy/FAWZH/BvOPI6FIJqqGtRtsXZ37APxsAs2W811Cg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=j9tGEeEJ;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=VBel425k;
	arc=none smtp.remote-ip=103.168.172.154
Received: from fhigh-a3-smtp.messagingengine.com (fhigh-a3-smtp.messagingengine.com [103.168.172.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D2BA9606A332
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 22:15:00 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D2BA9606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=j9tGEeEJ;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=VBel425k
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 188661400130
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 17:15:00 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 17:15:00 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796249700;
	 x=1796336100; bh=chRF7KNx2w/sc7SkaT+O+rTmqLBr4VDs1X97ZHXjYMw=; b=
	j9tGEeEJ/V6wG3kQB6ACCze+ZwRXSk+ILCGj94Nq1kPvJajXp+SrZ6vi162DSxRe
	+bJSrbGVzJ0x7VPdA2OHBvyGpgiElPXifTQc+VKu1aRhNfTse6T/jGVlPKbKNall
	aL5mdvFZzDUPdKrr3zLgvU44bGjaWJDOVQAin5g2Ee4e5Qq553AUHxJ7R04hCRcG
	Tk4krtkszn2tFmok+oZfqXzcw/86Od57TFFUU9pUv3fLDgDKHQ05jf0cLUita59V
	dBAlT/hDMEUFS0gKpcfZGqJ/g2n2OrG5+GP9cHxjJExb88gcNXX4ADnnyHK7T5G1
	P2uDSkVPdo4XRgTCI3gflQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796249700; x=
	1796336100; bh=chRF7KNx2w/sc7SkaT+O+rTmqLBr4VDs1X97ZHXjYMw=; b=V
	Bel425kuvBmJwlucBEhK/m/zPxoZ8Gqv4rlSGhVAGrwKz4n59GthGSVmXDSCsEdQ
	ozT/CT06eQloDkjSs5Z9DbZuO5mGBCccVBr5LWNOW2Ba9N9GPrRaRcNp5y5kRC1u
	7UhoNPNGtX1VX2Fk3+gvzOL9lw/jwpyWzkZZZqYgpO+7qo8DIyECFshCz5aEabDm
	2qatVVADF9dzBTuOWQWkP1sWF/vYnTXchF3SPrLobpwq+OxkYf1qH6+CjsRU3GPz
	NRZszxxZXXataaz/AG2zo8DiiBHLlK0wyQm/Ed3enWU0wkB0NxMcMZEca0j+yx1z
	RkEgYlSGFNNIPIGNrwJbw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796249700; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:VeSmF6SQelPmxh4ur16o0fEzJ8+9nfqh5FD0M0mxCY9PboA
	c2sjpGxPEkf9yD1PpW0Kft62ArgkLzDFtol72dp2yQ8Yo6j+i0VwkKypfApPqtjD
	cg3fyT+0YxyVrdA2/01M+T4r2dWvZ8OmyEfpK1bfCUxvJqZH746qoeamWnP2KgAK
	8IZsfqZwKSQnhnnjeT/8wyD8Ev91ktnKyIKWSW7SLc/BjOF1VN3MBkwIlqAM9eFL
	wo+t2tpYMibnfGFFgrI8FAHRJLhH/l2iy5kXy7oL4CgFXcUUFCzw3PwaLPMOkcRE
	12N2Im/vbjpxu+hQMGpuLrxXDPQFgL/1KmcG/iA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:OFa+9Rg58J9mUX8VDVDV2QWyavYSF3eZjZy2bZG2ZcA=:sCvx0w2Bn0ZKuG5OUPhHWDDWAOsZmgVye2+i9rpB+dw=;
X-ME-Sender: <xms:ZJgQa-Nl3f4M0obpaGqxbg-G9vZ1Cf3gc86K4rjrr6izbq3qkPDQrhw>
    <xme:ZJgQay_zpQ3BALlbTadjecmpJetfwL6NiJ0lwvwBcOX5s02iHaJB_F7WvufmT_z0H
    M2ugBoAQUE40zfpErmuER81naEuuyyA0utkkwSfchKw7XO-yOE3t94>
X-ME-Received: <xmr:ZJgQay67wQ1-_JAdkIr_xEI0ap_k20oodcCABJlnU2vSnyz5IQSP2XkEXF-yLx0Rc8NiIwzooXZEtxIu-WAv0Y4DlxfYLJR84Fdr8v4ZR3z34nA6WBFdfT8>
X-ME-Proxy-Cause: dmFkZTFyI8AEwt2uTvm4hakUQpwCpSQkdsWDMpX6Tqn89jqWeEsriG+LSBmao9eqvvuOWB
    1hpDhBxm2gNJVVuVu85drDDF4LSHwIdAGkGUpLoDCy2AbJRUzJy2okfv6yi00AxG/atZD7
    5BoIUubY4iUyDiiqsjDy+1zCcIhK1EZmPOmCs/+6d5WoZbx5YBrEaflyngmY1fM+7k1oPI
    Bz7vYeidn8/j6IL8KTUZA+BTe/Db02nLMfRfdsLrS7pRceWCPptWcofPdph/LnJgK9e/J+
    ONgU9nN3iLb4iXhN5IM+pta+FqPeQj6uge47udsKb4XezHTzlocizNC1uSd4mhzQVnlrmw
    gq2nfIbzwfPeeRPmy5WePVMh8lt7w8TFQmFfbcaEllS/wJa42J+run984NNCc8EFnuz2BL
    GqnGiWX7i+0k1qVxrTku3w2C2q5zNWUx6kaQnhwiCmTv+KjsIlYQblzriESTNz9a/ZrC/d
    5B0lsjK+BhVPIUqqR9lddqcZ/KOPkQ+JGuW+t8M6QZ7TsYrcuLU8m98SsafjZEL4alZQmt
    QqYvKzF+hBkYGgqNfxbhVx2UgPddC5Un5EJaZ/4fFv/O+wkNBrBT+P2hkQP+KTzFCjIISw
    CBksLPdSstKAoEtPjvSNP3rhOkL6XF+W/PtoFRz8+VzT/VK++khU6vmoIZcg
X-ME-Proxy: <xmx:ZJgQa51P6oNI73bnsMisknuw9xnbPbZD85truEKx1GyFFpehbifFhQ>
    <xmx:ZJgQa5BxzSLPmzIum75JYOjRDDkBtvAf0HJt4GpUgXgcroqKehwp8A>
    <xmx:ZJgQa72l2JMaVGNRLgHPFhlnKykRtfJc4IMuYOdVy7fHEgnAM3a1hA>
    <xmx:ZJgQazsS9yNnP5bHQyhrKvtmAoTdIYzCxbNJlnOs-G4lJD7jkZmiAg>
    <xmx:ZJgQa5khAtGQlzmx4x9vca-acr-OgmNaBveENfrliL7apG7UdoLsQdxy>
Feedback-ID: i8b11424c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 17:14:59 -0500 (EST)
From: kristofferhaugsbakk@fastmail.com
To: git@vger.kernel.org
Cc: Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: [PATCH 02/12] t4205: add test coverage for NUL separator and --patch
Date: Wed,  2 Dec 2026 23:14:10 +0100
Message-ID: <NUL_sep._and_--patch.df1@m5gid.xyz>
X-Mailer: git-send-email 2.56.1.5.g155936fbb2a
In-Reply-To: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
References: <CV_diff-tree_NUL_termination.def@m5gid.xyz>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

From: Kristoffer Haugsbakk <code@khaugsbakk.name>

There is no test coverage for option -z combined with the default commit
format (medium) and user-defined pretty formats using separator.

This is relevant since we are about to change how -z, --patch, and
NUL *termination* works in an upcoming commit.[1]

† 1: commit “log-tree: terminate cmt+diff when -z --patch”

Signed-off-by: Kristoffer Haugsbakk <code@khaugsbakk.name>
---
 t/t4205-log-pretty-formats.sh | 16 ++++++++++++++++
 1 file changed, 16 insertions(+)

diff --git a/t/t4205-log-pretty-formats.sh b/t/t4205-log-pretty-formats.sh
index 3ef184d7879..5048c3b4c39 100755
--- a/t/t4205-log-pretty-formats.sh
+++ b/t/t4205-log-pretty-formats.sh
@@ -138,6 +138,22 @@ test_expect_success 'NUL separation with --stat' '
 	test_cmp expected actual
 '
 
+test_expect_success 'NUL separation with --patch' '
+	diff0_part=$(git diff HEAD^ HEAD) &&
+	diff1_part=$(git diff-tree --no-commit-id --patch --root HEAD^) &&
+	printf "add bar\n${diff0_part}\n\0$(commit_msg)\n${diff1_part}\n" >expected &&
+	git log -z --patch --pretty="format:%s" >actual &&
+	test_cmp_bin expected actual
+'
+
+test_expect_success 'NUL separation with --format=medium --patch' '
+	git show HEAD >expected &&
+	printf "\0" >>expected &&
+	git show HEAD^ >>expected &&
+	git log -z --patch >actual &&
+	test_cmp_bin expected actual
+'
+
 test_expect_failure 'NUL termination with --stat' '
 	stat0_part=$(git diff --stat HEAD^ HEAD) &&
 	stat1_part=$(git diff-tree --no-commit-id --stat --root HEAD^) &&
-- 
2.56.1.5.g155936fbb2a

