Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797976408;
	b=ykid/Bea8U622YcqF7j/yiMT+BfT62blJj+Vz8ImrdaL6UeT8jnHurLnquOisdFsmnuI
	 0jM/D5LIewCVaMxxlK3nkX+o3dsezqxKXaZaCW/3SvehrSe5QLMPAWCQxcFo+WCOY4Nvs
	 YPlqsb1Fyu7uB+Shm5q04k+2axI1YkK4dlbiAFq/qeNMGqSh72Tq583cCHllGG0cD23m/
	 NIgRjYC1MPZN3FGWjd/J4p3rVEVG8AvOuFmL6AbFcQIrKtc7zOsThg+kxpADOpVHoxPh/
	 Y7qzwcR+zlG/fyfmK1I9aLJWYzXy/QUYmrH9IAcD3DIQ3TcPz3/gVJjoAnVKZTlSgGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797976408;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 In-Reply-To:References:From:Date:Subject:To:Cc:Message-Id;
	bh=GnZMt4mIaXaqg/Sd/H0sKZsm2EF8o5r/cR+rTIfTb48=;
	b=f7THI9sU+3qaOOm1554Jo1B0NK/OGcsyxAc0/aYRWAag+lc1HMcNODkSyohvchCFk83w
	 65JlGDSRI1Q8+Uo8mlM33mjV4ceLt8UsFCEBxHKJBfohu21zs9oFDDCDrjwDssJRCnaz0
	 MRimzVFPFtn90NORX7WSWTBFrK1RDB7dh6MzHmOBz5S0JB8X7cP1hcCz6T24S1gkZNuMK
	 YIaRI2W+SV6O9C2dps3louTxPyidUWNA9qwvnlYUvk82qqTmMZKbrwHzxiYNSo4m3MYZT
	 7ilgcf8LAvTUI3i7sSFWYf4SXQO0Lp9C5VA4I4ADrELYsy6fNrHdkwZ/XHexFrL1Hbw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Y3iemU5c;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="dzIJ/mOF";
	arc=none smtp.remote-ip=202.12.124.147
Received: from fout-b4-smtp.messagingengine.com (fout-b4-smtp.messagingengine.com [202.12.124.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9709F606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 21:53:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9709F606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Y3iemU5c;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=dzIJ/mOF
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfout.stl.internal (Postfix) with ESMTP id 102B71D00161
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 16:53:27 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Tue, 22 Dec 2026 16:53:27 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:cc:content-type:date:date:from:from
	:in-reply-to:in-reply-to:message-id:references:reply-to:subject
	:subject:to:to; s=fm1; t=1797976407; x=1798062807; bh=GnZMt4mIaX
	aqg/Sd/H0sKZsm2EF8o5r/cR+rTIfTb48=; b=Y3iemU5cx64H+q6Nik3SxUoYmX
	+Z5OjzmNU5DlUQ4AaZiId+F9CP8FuYv6iTyC+cOcmyiNyNwteeHWGIkI+L+2xE6w
	lvQv9yf+VBx9KZ8sStD3aDh1Kva+diU0jyaDOc65SPhm4NKe1P753zN0lq6uKJ+1
	zDfNu2KLU90gIr5PzxA3nxSlXhrNzgT1j9M3g1zpz6uWKm2fUK4eYMmmThIQNH9h
	NCOLXUHyZ1XtWO2xB59OsUMMdRgXUxkFq+JPhY52VOwWxKJAVr8J9nOsQ/6D/wK3
	OO+qQ38eYGQY37FLD4UgKVD7iVLVHDIkIM/H7L00oABHtOAOSMIdUzQonwWw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:date:date:feedback-id
	:feedback-id:from:from:in-reply-to:in-reply-to:message-id
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797976407; x=
	1798062807; bh=GnZMt4mIaXaqg/Sd/H0sKZsm2EF8o5r/cR+rTIfTb48=; b=d
	zIJ/mOF8ULXskhF4pVxbytjBkY3a2aM9N4ED4ONNtfp5So1NqXG/woM9FQSAfzeB
	+BPqR/jBnO0QyIUbpEQX2BgLNP0cRcbhxH4kAgOAbXswqz9nRQxv0oy00WkJTq5/
	/z57342nSAnVWFMt6tgqbZjHh7rLdMCY+mTJG4/ibvGoDEhGANTeqfkC7AcVbqYk
	ghBJgNFpVTHBq5vHjOKk0Js7gvMqNdCCR4ZlH1t+xMDrPiJ4ZbRvdj8gpBPE0017
	/iXhcY/DZvP+KFv1BBdL3Ttw9utGs8BjF3oe+NTObsSxPmnYM/LJK/hwpQEZfEIv
	t9IimhZtRVKUoKsQtHQ9w==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797976407; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:nZ/L45EkhCBvzLLxunkG5eVU4XBjdNRKYEBq1WCw8+pk/Wd
	CXc0Ers9PIUKjLwpm9CiWmrJVeLYoX/jhR6AWL3ccNLz72z+UaHSVzz4aVs6Arnp
	tbDcp168SRvSE1kMKocAMjwVQ5XdqZtthxbRuOjAJoprbWrnOJLpSnglVY4qvXvw
	GYZYUAcPHa6h14FHGp8kmodTFAzOdbW7GnyQiksEemTbVeBvfFZrvXh8D37OThTl
	ix2Sf6ICdtcNCuCVqV8QZyXO5nwOsO8rfr3XZwx2Lk0+JLD576worMtgKmJdutBd
	kVfWGoDBEHcGas41LAuyZxzpfVIYR5eIaKf5F7Q==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=cc,date,feedback-id,from,in-reply-to,message-id,references,
	subject,to;
Message-Instance: m=1; h=sha256:1SjNVhPwag2x12bFjDqPCKKYV2o+ll4ZwTkLQKTYXSE=:jQPI97Trym8bw6Jq+wexFrQUZ0l3gEqcmst7RixVq9g=;
X-ME-Sender: <xms:VvEqa6ikaLoF98w31jC9P3XCpRq_s3MJ-ZlrACxBrQgZ2wR4yO6qEA>
    <xme:VvEqa13f67iNGfS-SIqOpISmkFJPXgWnn8lVf5NqRGa0P5z9OpETq2pOq-8McvN28
    rr4MBEb6uEwp9E7r-wogy25xYqsw-yA641r5bHOAQG9xWzyxOWBrOo>
X-ME-Proxy-Cause: dmFkZTGJPT+6Mt4W/XPxM1ZnNfcJ/3Sa9WyQ/WL5DLka7YXJwdEQ+D7Df3He7QvIy3BSj4
    Dj4dLYa84j7DrvtD39zkA3h5CUbhNuxezebJl0wVI3GqmhBhoMeFrKrS3mwAkvRk49GMrs
    4qrIV3VlFik8mLw0yw+KNB0y+btOzGVo7sP3iqke/vMP6LAQCc4KBaJByX6AcDvzBK5vLK
    vjfWpDVgt051XY4ya5A8XXVyOkTqk7A4Y2ctXoGZIlcGf4GJKjEh8gru6P3trYFBkFNFkU
    zJBxI9iVrs+XmKSrcup6Ta9LqGhBeuIIeYci/rXMYGCXsyuqjwcvhX9sGIoheBhgx/zGI7
    rI89K6cSq9tsgwQYzPxDQ303vzLnqjJ6QSZ5k0BZWc7hGj/wzt9OqXg55aI1Iol2X5cB8x
    2Z0vFV0In15VpS3puAsqnV2gbjw082OEYDUJxpoNxFLl1a1FOddfL9Pxe/vTYIeN2/I3kT
    AUmhVC/xwaClMbTAzKkv1VnYVwV7l2tInfdNkJcmwaE8tr8chEOvuTRvbdmW5wCIn8mXT0
    z6b2We3zHdEMFdg8ZF1N+4/ZhJID+0KQ4VKDhK83S1mT7BnmOMU0FXC/7VnYwDU2nrosgK
    Nn8wgBNdtZiEsj7ypbSEMqr00Yc7ifye9XZ/ISzZ3G0YAVX1vSplJ3srTItA
X-ME-Proxy: <xmx:V_Eqa00HQS78S4OJXHGuVM7OjT9rKAsUkDuqBdWrWqhGg073k6n--A>
    <xmx:V_Eqa5FnJBSI11t3KN7_Xk44sIqj-_GGmH5wGeHk9653BmgsD-4xiQ>
    <xmx:V_EqazjtdqjGiRJKFjSie9CXtEhieqlLuejqUzHi3fnGVFR8_QzEUA>
    <xmx:V_Eqa8BOG7TFO3QjCcorcTt5d12WuOa3Z1EIewL399EyNNgJtnVzEA>
    <xmx:V_Eqa01d5bwmP2p05D1b9DcijfofwkVbQhf0fOTA054mirAGd6A9WMmI>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id B2A2D1FC0092; Tue, 22 Dec 2026 16:53:26 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
In-Reply-To: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
References: <091e68fa-428d-48b0-bf7d-42b01660d6eb@app.fastmail.com>
From: Wolfgang Faust <contrib-git@wolfgangfaust.com>
Date: Fri, 11 Dec 2026 01:49:32 -0800
Subject: [PATCH v3 3/3] doc: document gui.GCWarning behavior change
To: git@vger.kernel.org
Cc: Johannes Sixt <j6t@kdbg.org>,
    Junio C Hamano <gitster@pobox.com>,
    Birger Skogeng Pedersen <birger.sp@gmail.com>,
    Pratyush Yadav <me@yadavpratyush.com>,
    Marc Branchaud <marcnarc@xiplink.com>,
    Patrick Steinhardt <ps@pks.im>,
    Derrick Stolee <stolee@gmail.com>
Message-Id: <20261222215326.B2A2D1FC0092@mailuser.stl.internal>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list

git-gui no longer has this prompt; the option now exists only for legacy
reasons.

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
 Documentation/config/gui.adoc | 11 ++++++++---
 1 file changed, 8 insertions(+), 3 deletions(-)

diff --git a/Documentation/config/gui.adoc b/Documentation/config/gui.adoc
index 1565c0af19..799656fbaf 100644
--- a/Documentation/config/gui.adoc
+++ b/Documentation/config/gui.adoc
@@ -57,6 +57,11 @@ gui.blamehistoryctx::
 	variable is set to zero, the whole history is shown.
 
 gui.GCWarning::
-	Determines whether linkgit:git-gui[1] should prompt for garbage
-	collection when git detects a large number of loose objects in
-	the repository. The default value is "true".
+	Despite its name, this no longer controls a warning. The setting is
+	kept for compatibility with older behavior, where it suppressed a
+	message box prompting the user to compress the database.
++
+If false, linkgit:git-gui[1] does not run automatic maintenance after
+creating a commit. Otherwise, creating a commit in git-gui follows the
+usual rules for automatic maintenance (see linkgit:git-maintenance[1]).
+This setting does not affect maintenance triggered by other git-gui actions.
-- 
2.43.0

