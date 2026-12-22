Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922704;
	b=W9fYLRe3UMXZ36I3+Vpbf3BPCY+AbImoj4HuYQm43J3+NGAIkzXFPhm7/VeiNrNSmWNH
	 DYT/bayGotyRIa2wGa6e03627kTHQ8iBP77fOtE9K2UJ11JwIOKABADJ0b3AQDKsJLFOE
	 cOWQizkHsF6PyTXSAgj5b2XZWR+z2ztUo6ApWlpHOgi8HPT8suavk2l70hy5Hzq6JzSuO
	 GSKQMuqgOi/mSnFMqgxIcMF0GKAJ8g4U5amapu9kqRQmnfXEUf0XyQAivO7wVz6songaf
	 sdfVs3KNI8l8MgMrtnnjT+op4hPzNXADeSzeINWfkwH37+HH2E/rijzdiFGGCgypufQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922704;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=ykechkw71wJK+hSNVhq0+7VgU8ZZDROXK4v8I2v6Q8E=;
	b=JK5yUlWrAf/PO26z9eXOD1sgMf7PdKceqwIxYe+oQNErW6ME/jLbmdv3PlLz6CVbSoc7
	 4AMt8GaJyZp6Y1WgO6SqbXCzwiPfWTOBEc7pLdvmSWTaXZX8QNmy/WVYEEEjcJYifpNLu
	 ru7HKdTLrtQkw/IQKKd4xZXIWEYDA3E9oN/nA86tAZuLAkH9BJyKyP0jr4ggEt9f4+8YL
	 9D4p2Fd5HV/4l1aoqlBsOTXcbHHdWbsoeek3eQwCGAVG10J0yC1+N412W/EmN76YBqma8
	 bvExE3XJSjpUaL/5Wc9hNdkL1Y0hjP8G1d0JJJ8K/EKeyCOHr8koYf1tfeX+vT0i6AA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=F7rrF6oC;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="vN/e7TxX";
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2D947606A69A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2D947606A69A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=F7rrF6oC;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=vN/e7TxX
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfout.phl.internal (Postfix) with ESMTP id 508ABEC016E
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 01:58:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-02.internal (MEProxy); Tue, 22 Dec 2026 01:58:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797922701; x=1798009101; bh=ykechkw71w
	JK+hSNVhq0+7VgU8ZZDROXK4v8I2v6Q8E=; b=F7rrF6oC+wJ9tCb2/b+vsd5L8A
	Y/4joqShecQEkgZsbCHsJxtwtxRM6zLii2RM9zb2Gw3ARTuELOW/RNWHF9U6Os/z
	SKrxFv37bP0TFbkeexN19vGnAdVJMlQTNd13JKwwxv8y38Z+v0ZE3QBvGxk3EYRj
	RmdX5z225eXeVElr/Y8wFAxJVwjJ5ED1J8zmwWps7YqYB8HXf6ijCAMaxNYB7KGt
	3kW/mKOssRNHAIcsyMj92Idrg8RlRFJKBlXrr4pTJEMF+ZOSCPIk8S2sRleFkWg1
	BXS2rQMsfUHrCzGsM35wsk7pX5o1wcAE4iM3b8KnbGSw7zmLcDT3FogHBV5A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797922701; x=1798009101; bh=ykechkw71wJK+hSNVhq0+7VgU8ZZDROXK4v
	8I2v6Q8E=; b=vN/e7TxXjJmGfDUxGv/AYXlIFTro2sSRTVxLVj6mGfqKD6XcvWX
	/f89Jgv3IFN0KrrsTWft9l31SoqI+PeBxf9RTbCKe8SoQyJJnOEVwH+TZwrNWkbn
	CCcMetLtuKowVt4H9JYteX1dOAWPeBpAYfriDvZ1XRt810pBKwUUjA27h+kF4EXa
	dnyM9xFOgjPUwmnszJX9QStGQVF2C68S+OA2DJGv70U3/8tQ+pqQU9PqLb+nTfi1
	Y7kJdMMdvBUpCb/3Ujv5lBPJ4F1aIAFDdmFeQ91FOcyirsnv709Gq6ffge68o0ks
	eMJo0QhZWyW72sIR22hZssRIZ+MJe/l0qyQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797922701; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:mXPnntD9Ef7W/P8ENFOcLHS7ktFAxYpmWpX+vDUdKHFq9ic
	sqUTpj7sqJNwkoBhwQ0pAppGxo7NXei0h8FTn9weOG5T/rWUGsj0Mx5M5WmHGRj/
	HB51G30TYqbw6XKndrp5npsZi2HS3NQpR6Wdy86mzGmWtmBq5flbyJ+hJ6Y29/MO
	8BId3QfBDRjSAv6kHgHjvx1u0yMlb4dA4QzbeZbBtQklPdi2lXVwebFIanD+faAd
	ZtBVAoSYg+dfWtUi3xhEgV+jM4e0VusjaaXp2VvbgHzXmexkWjmBL5SnkhOdNrfi
	QuMntXLNqfMJ1BkwUylxFKofzP4Cyka5EcFV4rg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:kGbyXjHb8CqATCOGorcuCPMKLaJezOdpY5Rli93rEEE=:FnYfw4Ods2CAL8O0R6BdbITbyGOPZquoPiwytGwWlPg=;
X-ME-Sender: <xms:jR8qa50U5crqvP3dhLPaDohz-w5rid3qYaIkrntBxzS1FyHaZRNAwA>
    <xme:jR8qa3GV-b2BgYi7HeApk4MaoCSPLVnuNzjawI2T3AjbGVWp8Fg4vlZflYQqGxB2w
    hnVj10WTzML28TfuP0Rn4czxkuHgYsjWFo7yRO-G2ZMVoLZyRRDYzY>
X-ME-Received: <xmr:jR8qa-40nk8GV_nRe2m_jVvbLI3pnwo1rxP7-Uhpld1wEJPYyl5VZWlDye0yiXGHvr2MM9YN4ofIq33B01xGZxM9mzskWjolhw>
X-ME-Proxy-Cause: dmFkZTGkD4H6XO75Crc0W5YlORhfFz/gh5CwxShERYAMM7PJjCSimwZzKYFeIQV/GWhiQE
    FobSxmzAuAFbhuh6lRXIPbz4TMiIeHrnWXncIzDQiab0oZw00AcRfSUEYSmAY/EYvqiecG
    BFmReTi0pba6fkbSYOrbV54S9/AXuFniNcvEZDRY6/YuVqkeBD1aP/lXmow8pZy87acHt4
    Hs52GJaWCXcYnbxh2HyhdnJ+74HvF0/ZNmWVjHV4MPSkY6AdoAqN1/dryKRfe1J0YDYdwf
    tSTV7puPq8D1TNBKqVcF0alC+Qyc8cryTO2F2WZUe/5PZK1faddPUJNQ0CT1Iu2AYD5yAj
    YQVhHD43wW1M28I1LsZSE7UsyqmpvYcQQv+YUGfOPr1O14GrpvoytKFWQN3fPRYAfExt5/
    tikaFKUBErSY8VVUmPCPNER9UIDcA2AYxc4Yr8ZnuNvYhIWZwglwHASkHKbDcZK1iW/pCj
    ziyO/xVHMWT+YUzyyT8+gkB7ydSHfNGnRG7u3AtrXvf5TFqS/z0N73F53PV6HdA4XUKabv
    qKNYkryyLAO4zvQML1Ml45J9IK0E1pYE8bGmreuL2QOMUjxA1rYa8jOEKC384zzXz7My1v
    QUOyYIMCxvOBoPND6WHubRYDyp6yvJvHLCNZEwrYD3nAyj+ZyqXxQOxZpH1w
X-ME-Proxy: <xmx:jR8qa1trchLx9a3SjUWxLNcFE4ZpSQyOou9UQ7x3e3z2Uh-EzFihig>
    <xmx:jR8qa36tUDZx8nGyVjqxkNir3zGVOsComuL8-MhCQaTk9yvIknQbhw>
    <xmx:jR8qa4Vg9x5mVGVfrfC1ifzPV5eCxwEk2hHlWfnr_CjgoS4_HTKFHw>
    <xmx:jR8qax-qkki-7RJW1siBvgllmYgipfn5Y2GT8MgJw1cuJskWCj3Ttg>
    <xmx:jR8qa8KhpW6-V5jN8uS24DYtuhXVRYnovA53dfsTkQlc-L2xjPpIzbA2>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 01:58:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: git@vger.kernel.org
Cc: "Matt Hunter" <m@lfurio.us>,  "Windl, Ulrich" <u.windl@ukr.de>
Subject: [PATCH v4] gitignore: rewrite wildcard description
In-Reply-To: <xmqqcxrowzjn.fsf_-_@gitster.g> (Junio C. Hamano's message of
	"Sat, 28 Nov 2026 11:01:32 -0800")
References: <07b3498d83424cac87221724b371839a@ukr.de>
	<xmqq5wyjxgyn.fsf@gitster.g> <xmqqh5hx4jz3.fsf_-_@gitster.g>
	<xmqqcxrowzjn.fsf_-_@gitster.g>
Date: Tue, 22 Dec 2026 15:58:19 +0900
Message-ID: <xmqqy09hztro.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain

The documentation for '.gitignore' makes reference to fnmatch(3) and
FNM_PATHNAME to describe how an asterisk "*" and a question mark "?"
behave.  Even though it spells out that these wildcard characters do
not match a slash, it does not say if an asterisk matches an empty
string (it does).

Rewrite the section so that the readers would get a more complete
picture without requiring them to know what fnmatch(3) and glob(7)
say.

Helped-by: Matt Hunter <m@lfurio.us>
Signed-off-by: Junio C Hamano <gitster@pobox.com>
---
 * Sorry for a late reroll.  As discussed in an earlier discussion, the
   paragraph on [bracket pair enclosing class] is split into three, (1)
   bracket forms character class, (2) leading ^/! in bracket negates,
   and (3) slash matches only with slash itself.

 Documentation/gitignore.adoc | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/Documentation/gitignore.adoc b/Documentation/gitignore.adoc
index 7979e50f18..0cfbeb4ac6 100644
--- a/Documentation/gitignore.adoc
+++ b/Documentation/gitignore.adoc
@@ -107,22 +107,35 @@ PATTERN FORMAT
 
  - For example, a pattern `doc/frotz/` matches `doc/frotz` directory,
    but not `a/doc/frotz` directory; however `frotz/` matches `frotz`
    and `a/frotz` that is a directory (all paths are relative from
    the `.gitignore` file).
 
- - An asterisk "`*`" matches anything except a slash.
-   The character "`?`" matches any one character except "`/`".
-   The range notation, e.g. `[a-zA-Z]`, can be used to match
-   one of the characters in a range. See fnmatch(3) and the
-   FNM_PATHNAME flag for a more detailed description.
-
- - A backslash ("`\`") can be used to escape any character. E.g., "`\*`"
-   matches a literal asterisk (and "`\a`" matches "`a`", even though
-   there is no need for escaping there). As with fnmatch(3), a backslash
-   at the end of a pattern is an invalid pattern that never matches.
+ - An asterisk "`*`" matches any string (including the empty string)
+   except for a slash "`/`".  A question mark "`?`" matches any single
+   character except for a slash.
+
+ - A pair of brackets that enclose characters matches any single
+   character from the listed characters, and a range notation inside
+   them, e.g., "`[a-zA-Z]`", behaves as if all the characters in the
+   range were listed there instead.  Wildcard characters "`*`" and
+   "`?`" lose their special meaning inside a pair of brackets.  E.g.,
+   "`[*]`" matches an asterisk and nothing else.
+
+ - A bracketed list can be negated by having "`!`" or "`^`" as the
+   first character in the brackets.  E.g., "`[^0-9]`" matches
+   characters that are not ASCII digits.
+
+ - Neither bracket construct (negated or not) nor a wildcard matches
+   the slash "`/`" character, which is matched only by itself (e.g.,
+   the pattern "`a/b*`" matches `a/bc` but not `a/b/c`).
+
+ - A backslash ("`\`") can be used to escape any character.  E.g.,
+   "`\*`" matches a literal asterisk (and "`\a`" matches "`a`", even
+   though there is no need for escaping there). A backslash at the end
+   of a pattern is an invalid pattern that never matches.
 
 Two consecutive asterisks ("`**`") in patterns matched against
 full pathname may have special meaning:
 
  - A leading "`**`" followed by a slash means match in all
    directories. For example, "`**/foo`" matches file or directory

Interdiff against v3:
  diff --git a/Documentation/gitignore.adoc b/Documentation/gitignore.adoc
  index de010aa5db..0cfbeb4ac6 100644
  --- a/Documentation/gitignore.adoc
  +++ b/Documentation/gitignore.adoc
  @@ -107,30 +107,35 @@ PATTERN FORMAT
   
    - For example, a pattern `doc/frotz/` matches `doc/frotz` directory,
      but not `a/doc/frotz` directory; however `frotz/` matches `frotz`
      and `a/frotz` that is a directory (all paths are relative from
      the `.gitignore` file).
   
  - - An asterisk "`*`" matches any string (including the empty string),
  -   and a question mark "`?`" matches any single character, but these
  -   wildcard characters do not match a slash "`/`".
  + - An asterisk "`*`" matches any string (including the empty string)
  +   except for a slash "`/`".  A question mark "`?`" matches any single
  +   character except for a slash.
   
    - A pair of brackets that enclose characters matches any single
  -   character from the listed characters, other than a slash "`/`".  A
  -   range notation inside them, e.g., "`[a-zA-Z]`", behaves as if all
  -   the characters in the range were listed there instead, and a
  -   leading "`!`" or "`^`" negates the match (still excluding "`/`").
  -   Note that even a range that apparently includes a slash, like
  -   "`[.-0]`" or "`[/]`", does not match a slash "`/`".  Wildcard
  -   characters "`*`" and "`?`" lose their special meaning inside a pair
  -   of brackets, e.g., "`[*]`" matches an asterisk and nothing else.
  -
  - - A backslash ("`\`") can be used to escape any character. E.g., "`\*`"
  -   matches a literal asterisk (and "`\a`" matches "`a`", even though
  -   there is no need for escaping there). As with fnmatch(3), a backslash
  -   at the end of a pattern is an invalid pattern that never matches.
  +   character from the listed characters, and a range notation inside
  +   them, e.g., "`[a-zA-Z]`", behaves as if all the characters in the
  +   range were listed there instead.  Wildcard characters "`*`" and
  +   "`?`" lose their special meaning inside a pair of brackets.  E.g.,
  +   "`[*]`" matches an asterisk and nothing else.
  +
  + - A bracketed list can be negated by having "`!`" or "`^`" as the
  +   first character in the brackets.  E.g., "`[^0-9]`" matches
  +   characters that are not ASCII digits.
  +
  + - Neither bracket construct (negated or not) nor a wildcard matches
  +   the slash "`/`" character, which is matched only by itself (e.g.,
  +   the pattern "`a/b*`" matches `a/bc` but not `a/b/c`).
  +
  + - A backslash ("`\`") can be used to escape any character.  E.g.,
  +   "`\*`" matches a literal asterisk (and "`\a`" matches "`a`", even
  +   though there is no need for escaping there). A backslash at the end
  +   of a pattern is an invalid pattern that never matches.
   
   Two consecutive asterisks ("`**`") in patterns matched against
   full pathname may have special meaning:
   
    - A leading "`**`" followed by a slash means match in all
      directories. For example, "`**/foo`" matches file or directory
-- 
2.98.0-133-gaacd456fc3

