Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796249684;
	b=Tdr8uGP6dvLLI2GyuFEUa93ux5Fa7R4shPEB2cnQo/nqZH+th26kaAAEGjCWW68udqWo
	 QIDaV0yycmbn8V5x95+FS/pgDJkimVQB1M1DaMqKOl1V21UUeo0qFXyxJvDufJ+RX4K5D
	 MDEmsl2xfCTkxheaBue3//5i79WgbhJJ2WGCVFvQ19dO56NrAl/A3pJT/oRFF9+yxDVDu
	 gEhHLV9SCMJaBBNYnK9G780WUzZz/j3H29oIfnLJminG4sA789gONWzazauDWcHH2dH/Z
	 x9Yoy75AhP4ttLbqbZZKg0yNSHBh8loOF/BEXqAYWeamHwTo0rWaavxV8awqfzXe3/w==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796249684;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=UGYe54vKW2pFNlPL6QTqfJG5B+1xD0yvxakSjqWvuRc=;
	b=MRs4gNTwNOkRECSNMs1VFe5btgOvGDnvcS3jQv09ns+Uf52hZcNxWbqKYaPFYGP8rfni
	 9cNtyHjGkV9/GS5haGgkWwMpNvoE//iNyA7ik8pxbNmM4e+dqCiogwOpsMSi8PBls/wM2
	 8dxxpueAkPRaSHMbc6cAJhWzaGI0ew6XnRuC6ntxgc/Tk3GQcjc0wTWoa5hQTvDWpEJzp
	 vl/rVLeXXIyI0QU3J5HHr78+f/Gv6TlqCNTR2nlguEqmVL6t7WlSMc6nurFGYzeIXTyCX
	 H4kXReGeE4xAhAi0DRSP5LCIPJXrXW4BVVifCjIFk83Cmc05Fth3yOSXZwrN8Bm5eCA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=fastmail.com;
	spf=pass smtp.mailfrom=fastmail.com;
	dkim=pass header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=lDut7PeS;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0XlCSZtQ;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C81F4606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 22:14:43 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C81F4606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=fastmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=fastmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=fastmail.com header.i=@fastmail.com header.a=rsa-sha256 header.s=fm3 header.b=lDut7PeS;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=0XlCSZtQ
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id DC54CEC00CE
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 17:14:42 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Wed, 02 Dec 2026 17:14:42 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=fastmail.com; h=
	cc:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1796249682;
	 x=1796336082; bh=UGYe54vKW2pFNlPL6QTqfJG5B+1xD0yvxakSjqWvuRc=; b=
	lDut7PeS2exCO5sEpCElPYw/HgkQchVYqFxraRUk8n8+EE/USPtBjpun8Sll3elZ
	Tlykr5hKd8Us04yDDyKlh3YOweO9EOJzxQ6KcWsoLRNVgCq2cSpbFPKikCv7aIOD
	CRQMMN+lR8pM46szCZeyTX35J+IJJspWCEgE2/SZMbvrwIoGACK5Zwh1agzw1KbS
	e+r8irI8JT6uzV5kHsoO3sfc8SSku4Uk/tdpDt8R4KpQeIMYk6PGG9hRpJq+FwdV
	O7salK99GgiL20OIv5gIz4lyaMnDDOxd4WSsmeB8/cvEXJH46jkFyrVd42Q+tl9b
	dz/RUucnOzVHl3OL0+zHEA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=1796249682; x=
	1796336082; bh=UGYe54vKW2pFNlPL6QTqfJG5B+1xD0yvxakSjqWvuRc=; b=0
	XlCSZtQpSReDdJaIwD1K0jL1/yKMomZvtYW9ai1JFA6n1dtVQ15SJwDVMpe4WR4Y
	uI57af9aTpF9syHGeRBm6PEzye/7j2zedf7rjGNN5UqngKws7ZYkQ6Y11Ut3glvK
	FCuPW8P5eYEN6TEVofFeCsj+k6O1I3bJLZyW/KqWbzuK9CNy3la/7Z6ikWN2mASP
	SZtAMWa+hO0Pe8fmiYq1y1RkUwNbvDZTCEv44ymTpXCNuXuPOvsHmmlgd92E34lF
	jgk8U9Npx/F86UznGksyNv3tdGjTa9bJ+vS4qfBNvV1C3sRAYEbwBvq3n5fV+DRl
	u/dvM9pZxamd3T9+gYx5Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=fastmail.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796249682; d=fastmail.com;
	mf=PGtyaXN0b2ZmZXJoYXVnc2Jha2tAZmFzdG1haWwuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:F0psfTkLFL7QQuuIZ0Y9gdaJPIgvujJabR/9ezM7hgkSJ/Z
	RZgFfCFR+9nUVYzZoCi3P04UTsVjZoLldmwZSQNUZ5dOlOukOdDgvE+2QvymEVtd
	4K+6fRmFWTX74N/jR0EPZLFuhM2f8CS5oZRPXIvcBidQftNPThh4h6feD4iYq4Ma
	A3eHyxoL3N/RPhXodaK1djawmdBg2dAkwBOKKHHyLy5caKSLqTsFY20qBk083YN6
	hWBYaKFwA/0NrNU5S2QVqWTDBN1xjRTlr1XkL25IO24pSd1pOInYYJA/4lgFLNyk
	ZlAujX8TiQcH+sAXwKT5D/BuP5zlTcXLveFWWGQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:YFSQ5bFdswL44BZITuUB4IyIMp6HeN60Cz03/0SzMPU=:3D9oE4mIxmaNR+Hj1h2vZRovK51Kr61zDw2c4vF9RDk=;
X-ME-Sender: <xms:UpgQa0S9jvU2md_YT7m2i7R_eJRxnYA41txwgtuWWoCtRm8CRdC7kMY>
    <xme:UpgQa3xNFRcbCi3iMmewVaMPojD-N4nxTdI5ItGUxAQBp1IMk92PGnUL8-iuZH_uz
    gnKkcc9E3f5xRufepxKvGr7rFIOLbVOC1LDfULTfbDaotNY7YJvmBo>
X-ME-Received: <xmr:UpgQa_dbSCLjbTv3pMwbpzkeE6otsMPDAUfPr_w-Q8LO7HS6eyu7vZIgQ5-rZ3N6eRzA_9foW8d9WgjAGTL0809hnYahL2DW9X_6XGSfJVqu95CF5iySwds>
X-ME-Proxy-Cause: dmFkZTG27Ml/YuSbYnCd5JfQbPXRQsveRIRnRksGK3W/LMKAsg7tBv5xwlO8/KksamYNW/
    iaaKP3oAF70H25kF13D9XP9asC4mTz66qiN2ekbjQni/1V5SKngH7OykbafzvIp2k1txrV
    iU2Qlk79MVlt+UQ40uFaD+dCjKdzm8vWS7hBPA8UKTNOHj3RAEHslasbvU5RgbvhkgQLon
    2fsSERldBhZsD1m3LtSz8q4M0mwlkdxCA2aPR53P7NphBgvwxbeWt1QfUWXhL5S8eJlG0z
    0aeceOPhfOEXVtZ3+b7l6rUjx5k2E3z8PEH7ivaFghW5xw/Qlr2Sizzk3XlIm8tlPD6CiP
    TFwseYAVJSmxT3cBy9dLcBotBCBPQIS6xpoQToo9tD8uCPjNkMUPI3lHVOE5GhsQ00I88F
    W6+peYx+Unfa4ok75ZbrAZ9/xxGy+6K7SIHKyFghcJ6KsAxdKcr3zgQ9TVlT/+qS5x654g
    b8FvusyIdRG11OHPgTFhNSnU8QHu9aa6U6zSfJfRZrRxO0G/MxJm49RYhbj5m68O88Fbps
    E6f5pWztZkHbtou0qIH5aso81foicjgkz2fZnXhTTYl6vmlC6Lyyn77hi2leN+CJEsAF0a
    qW0p8ajshAk5ZxWo9yMXp0rvXI6wV7qoTBWzx01vUXCHZiHLR3+f+Us/suqQ
X-ME-Proxy: <xmx:UpgQazJb_bwhGHtO9_Wkz6rZvE2mWLZx2Xw_ilNutU_JBcUk7BS6Xw>
    <xmx:UpgQawE-rW-OuoKh8dYcAo6kcepe-tITaIaFT2crNMo4D5Di1CrqYQ>
    <xmx:UpgQa9o3_NbXTOSVauRodxLAY7hLK3-mj5IZ0Y4BgNMzGoAznPEPSA>
    <xmx:UpgQa5RWHoik6EwDGHaUEIieBrJmxTrjZXgDukA9Qu06AT8K4ZDN6w>
    <xmx:UpgQa3q9_2k47V9WZGYZQIlVx9riLeesRQuGqkQiLrAz0hzN2Wlem-7q>
Feedback-ID: i8b11424c:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 2 Dec 2026 17:14:42 -0500 (EST)
From: kristofferhaugsbakk@fastmail.com
To: git@vger.kernel.org
Cc: Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: [PATCH 01/12] t4205: use correct 'setup' keyword
Date: Wed,  2 Dec 2026 23:14:09 +0100
Message-ID: <setup_keyword.df0@m5gid.xyz>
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

The first test sets up the repository. But it uses 'set up' and not
the 'setup' keyword, which means that it won’t be run under
'--run=setup,...'.

Signed-off-by: Kristoffer Haugsbakk <code@khaugsbakk.name>
---
 t/t4205-log-pretty-formats.sh | 2 +-
 1 file changed, 1 insertion(+), 1 deletion(-)

diff --git a/t/t4205-log-pretty-formats.sh b/t/t4205-log-pretty-formats.sh
index 01b97c88888..3ef184d7879 100755
--- a/t/t4205-log-pretty-formats.sh
+++ b/t/t4205-log-pretty-formats.sh
@@ -31,7 +31,7 @@ commit_msg () {
 	fi
 }
 
-test_expect_success 'set up basic repos' '
+test_expect_success 'setup basic repos' '
 	>foo &&
 	>bar &&
 	git add foo &&
-- 
2.56.1.5.g155936fbb2a

