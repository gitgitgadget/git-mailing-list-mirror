Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798005502;
	b=h22dDHyxqbcFcXOUmVtnbKlNaMclLLaCITykbMhV2gL6cSz1bmiOfVLiBjtV8Kg8X+Uh
	 MPHTOXVTxsRL7Edb51No7xqhyCH6wSSobQ7SQFnJORuWdPqU2zgJH2tZWJJuJ8uilhhX/
	 bHiP8WkUpO+EeMRba5eNee6ZTeXjCmh5rTMABpLmv8+2YSifNFJd6DyNYpNE/F1n2uzT3
	 F8tjuF+xsqnIAlDqtuLn6NxxcAw/FOnFgjT1jF0MFDw2lWaB6WwD3MJ8TJRubcY2+X5hp
	 4W4dZRgcRGtCDBw02ufNSY2HhTGWS3VW11NDggDjGEbp4qEIQhQSiNBngaxSS4/FkqA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798005502;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=tXwVPPpPSMquom+aOYQllb9lLrSqJ/UL+UsUg3//J88=;
	b=rbehGF/NMMy2kCW+BsRsgZkqsXuMcv1U6+ZNdOXU930/yoHKGI6N44Ujlillm3eCUsXe
	 yAeCd7PomlOCpEFkFE+9lN7/EekcvuKIePCLE0SeW+hpzwC9SWrh9vMQ49miiCwJh1uR3
	 4tmeL8W8AHGRKubOTM3IbA4pw/q4ItdCkjYXC0qCSj/tVqdUkmu1XdW52gNj8hEvWbLq6
	 ZJel6/QaQWT16UCLAEDDj1F5GgTBd6Hk3tLcN/EzEJawDAddvUZhXSz17BYSuM4Tl5Ttx
	 7drJQ6WPeMrCVfpsbhuWJO27lUpyCugddIysQzJKo3w6axLmb2Q8R9TE22OKUXZPJQg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=joALcZn6;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Yv62rBLm;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0BBCE606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 05:58:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0BBCE606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=joALcZn6;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Yv62rBLm
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 3B3EEEC02EB
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 00:58:21 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-05.internal (MEProxy); Wed, 23 Dec 2026 00:58:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1798005501; x=1798091901; bh=tXwVPPpPSM
	quom+aOYQllb9lLrSqJ/UL+UsUg3//J88=; b=joALcZn6HrxQdr04dWxASouiSU
	f+0EwVumD8+DNAPvjvZ6B1HymSI8aVnnd8bpr/M7PuktBTFr4ACsgslnNY9htBHC
	QAdJKGaYr/nHnw2/ezec3mGZEAPHV0npcP9qiBdzX6+G//PSkl7iLDYfp/93ut0q
	43ll6oDQ/5LgMTS/lpksq3Kjnz23rWgwICYmAKxwv8SDx9XrY7RjqeKvYHjtjG6m
	jynyTOsgJmoblXdYA3+dI4efWzYZXaW1muaqplbqmEYPuX1tW/nEqiCe19ejsgdp
	Hd9bvH8Y9vJfkIjMlJ7xeeuav/LPEafQFtHNm9KjC1J9FsrhU7mrFMLg99nQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798005501; x=1798091901; bh=tXwVPPpPSMquom+aOYQllb9lLrSqJ/UL+Us
	Ug3//J88=; b=Yv62rBLmBogoUiPJ0wRaq/zHhNDGtjFSXl3NUDIXbcqG4c9H9Ff
	HAjf6xbLCvxHNVNJbmi244G8aBdzuwAdq+zz4GRr5BuWqMo9k907ySNLVkGqHFzU
	lS1TXIw2j7tRtM3LH0oMerqHBEh59w5QobboIiVTEP1FxOl7Frj6JgGwDnVHd7BZ
	PbDjg9/AX9G4VGUw0ZjKUIqof3khZ7loHd19aGT+Fh4+dJQofCT3q0l6sW7HBUlR
	IX3j5xLxR47/9/tV1KSUogXprtVv+Ll7EQjLKO4q+YNWbJ2AedZrH1DZCVns00aK
	3qDAL3aNsOgykfmAQ7w3PaQLFPxRjV4iXRQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798005501; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:S63Yvnp5pkM9wdgg3o2HUnwK4zJyPtwF9JXQRxwZYhnSF17
	ZVFVgEJ85lAQd8UTNXGdKBuTRCxAs0tSJvNHjj6LcYcMP1bq1cCG/MKHoGw6OUYb
	HIwLDnJg+SdXngzI3FY1zDi6UQJkZgDOq+sPib52kCXCGWMvW3OAGP60gKsGn66Y
	dum150Wal0STFKByvvfGUeZBcICzcRse3AqO6uAnb3i6X1D3QYRHladAVMONyBSY
	WUY98roPA9DXW8vVodHUC2SnJ+ll9QIR/03TCCuT55G8o/2fr3r/7UhtJJb5OL4I
	/3f3LlX+ENubSD6wfPHjaRVtkAcNP9i97sEvXxA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:F9J3JhARvOHxSFRXLpDMKxBAsQezO6+YURHgrx+2z90=:EXTt9nFobo/3680QFUknGhk679YJWaxZqqkUSqj3gYA=;
X-ME-Sender: <xms:_WIra0qoOKy7JUkTxZUcuQ3kxMIfqNNujgcwRPlS_aw7IkCXK_UBng>
    <xme:_WIraxrkuO5mHgZmZnufeAWfD6ET3_oaI6apoyBU85KFhylhN9h_UNvq6e6NgL2Eo
    L5kWwStLjljc46Kdi-w1s5pSJA0t4ouu_rIWyOXD48fPr7wW-Vt81c>
X-ME-Received: <xmr:_WIra-OIigPII9rtnI3nHDBsjorSiDRIVIebg6ZvQTuln0A6e9s7PH2z3Zt4r257yfN9p8Y0B2JkSwzU8bqPgJHd1MQRYBnSxA>
X-ME-Proxy-Cause: dmFkZTFdJCKunNmxbHhkto1J4VlqEisGm3jaRoIbFn044T3FItli9hHQtYaS6pQ0wAW5wJ
    ewRQzqn4uxSfd9isGSdpBQ6+FZQG64hYoKl0uvlHzXoaQd963g2JGDOZFPkfnZbxQHEoGb
    eVidBnvNr3DPAFPWtcMJrPAjaTo9maEVhdN1JnlYmU1v1GYYsQqSC+g7a7zrS4jrOsrU8F
    fqkYrPR3o2UpCcpGfmcyEfOwntNUJWCcDTXWO0HtHePpEgTBhfH2hlzyfw7ZHxxpF3wr96
    StjGt/lhOl7uKvvPtJ6gsdAhLAH6UcF7DN4BefEnVqPRVKPG6bHT2xYGc0DAw9s1pSHTID
    8VrmMeN/bRHCTdsTc0BCsuhWrwKTUvcY/vXSakcgjlaIwE7mY/XsneH0KaRn9l/RXhyROs
    co+0upxhw2+kRsF6kOBWDHCJdBJOf9DNE2t0JPU0fPQBJnvtGDWa02YA9fbNwtevIWYNmJ
    i14IOAKWzg7Sbjnz00OtkJxf31dhYX85ekeEOSZ+owZrwttFr1SeQDyu5IsYyEmeFyNSXG
    Odd4cJBwLdo+QEb8dJF2HytshE8cwezJU+N6RiGp/AnrUvNCAmm0ubiX1di6JZZPDAnVOU
    PfryWzDygA8xCGy6eaX+jg0Wzwvf4hMWqrhHAg7vMnOBDyjGbN6qqMQADORg
X-ME-Proxy: <xmx:_WIra6xIXN054AAGc8Mkn5eg6aZJVAwJcnCY3WukxdTwzAN9jcvJ9Q>
    <xmx:_WIra_uuZv2JFxtGqgF6fxt3cjdtccxs6kmrDBjeYk7JrjjOkTVtaw>
    <xmx:_WIra75Q6G3njnKgLPCKJdw_n5r5L8Yg5JMFKmlK4EOpZ9ILuHezOg>
    <xmx:_WIra2QoiD9ZaOf2muEaDYhg0G3tGSAc_66Fpls6YVq4LlNYxq0D4g>
    <xmx:_WIra_8eoEC38nhylvz-HgqGOye1b6Ki-4ZoG15uxbNxV3N0ySvhCwVd>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 23 Dec 2026 00:58:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: git@vger.kernel.org
Cc: "Matt Hunter" <m@lfurio.us>,  "Windl, Ulrich" <u.windl@ukr.de>
Subject: [PATCH v5] gitignore: rewrite wildcard description
In-Reply-To: <xmqqy09hztro.fsf@gitster.g> (Junio C. Hamano's message of "Tue,
	22 Dec 2026 15:58:19 +0900")
References: <07b3498d83424cac87221724b371839a@ukr.de>
	<xmqq5wyjxgyn.fsf@gitster.g> <xmqqh5hx4jz3.fsf_-_@gitster.g>
	<xmqqcxrowzjn.fsf_-_@gitster.g> <xmqqy09hztro.fsf@gitster.g>
Date: Wed, 23 Dec 2026 14:58:19 +0900
Message-ID: <xmqqfqvoh72c.fsf@gitster.g>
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
 * The only change is the one we discussed during v4 review thread, to
   clarify that '*' does not match string with '/' in it, not just a
   string with a single '/' character in it.

 Documentation/gitignore.adoc | 33 +++++++++++++++++++++++----------
 1 file changed, 23 insertions(+), 10 deletions(-)

diff --git a/Documentation/gitignore.adoc b/Documentation/gitignore.adoc
index 7979e50f18..2c738a2569 100644
--- a/Documentation/gitignore.adoc
+++ b/Documentation/gitignore.adoc
@@ -110,16 +110,29 @@ PATTERN FORMAT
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
+   except those containing a slash "`/`".  A question mark "`?`" matches
+   any single character except for a slash.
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

Interdiff against v4:
  diff --git a/Documentation/gitignore.adoc b/Documentation/gitignore.adoc
  index 0cfbeb4ac6..2c738a2569 100644
  --- a/Documentation/gitignore.adoc
  +++ b/Documentation/gitignore.adoc
  @@ -111,8 +111,8 @@ PATTERN FORMAT
      the `.gitignore` file).
   
    - An asterisk "`*`" matches any string (including the empty string)
  -   except for a slash "`/`".  A question mark "`?`" matches any single
  -   character except for a slash.
  +   except those containing a slash "`/`".  A question mark "`?`" matches
  +   any single character except for a slash.
   
    - A pair of brackets that enclose characters matches any single
      character from the listed characters, and a range notation inside
-- 
2.98.0-196-gaf14816ded

