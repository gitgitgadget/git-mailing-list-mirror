Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.147
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798374861;
	b=ve8mCo+lGip3Lc3RrhDpL3ymSd9rpVtjT03b061sG5oquLOiKcMcO/gkDQsbVI4/5/Z2
	 PS+hVtnj5RvOvBgzxN9dtL+w0b9lH1T10tts/0zyFuTiL5kCKiQClOasRF+/gIqiQinRE
	 vIyQ30UsR1k6VhvL1Vjjf8mPpA/eVU6c/Jr8fR1ZbuNF0L3B1QTnS2+vlpRP+0zcb3aSf
	 dhcJUol23p0/Q2eI54RVIDWozTdvpNJUMWIy/rjJOvMS7Vk+YgVKmMy5Uh0MveoiKReoe
	 Aa1Zu8nPcyDUxYsVLxgrpodC0HWjVTCdxj689eUHSW+Ekop7ApCZB2VKyrgL594uFjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798374861;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=vVCReRnODDOaI+gzcq74VMsAttKa5LTxTbTvNaLiWU8=;
	b=y3ZGqgYqNuFy6aBoSdf32E24CV46HxhSs5Hx1I/5JdFHW806zNNZ9Soq6pTrd5fTLrQy
	 qey8jsDMuJiSAfXV8JcKlGnXEAyW9694Vs4//QdM+zoQ2KU/3BYaJButkfrg9/CNlbm8i
	 mWskeyCjnPmcQ3LhRQvdisqytdnRJlxlKqxsPce86Q6MmoNT5Sp23m3BwG1Ih3w8OrZPm
	 I3lqAMtJVdanIQlXKYr7F5KsuWtLedX1IQOEx9h8yJixp+VQrKEDAMlQusVzhbM/TUO4w
	 rny8Nx4wmwHSze+UQcNJNUlXdY1C0S1lH8mLTrvlulAzL8ITL5/4K8ddiRSD93U1mnw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=oWgMYA7t;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3dcBykAj;
	arc=none smtp.remote-ip=103.168.172.147
Received: from fout-a4-smtp.messagingengine.com (fout-a4-smtp.messagingengine.com [103.168.172.147])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9BCBF606A31A
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 12:34:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9BCBF606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=oWgMYA7t;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=3dcBykAj
Received: from phl-compute-11.internal (phl-compute-11.internal [10.202.2.51])
	by mailfout.phl.internal (Postfix) with ESMTP id B912BEC018B
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 07:34:19 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-11.internal (MEProxy); Sun, 27 Dec 2026 07:34:19 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1798374859;
	 x=1798461259; bh=vVCReRnODDOaI+gzcq74VMsAttKa5LTxTbTvNaLiWU8=; b=
	oWgMYA7tdpMNbfM9S1FjLbT9nexDSkS2VgVAPhEpae22ez58e7Ao5sK12/VYG4Sh
	ejjaZKvSLwIdaCVPhenufKNKfdh3A9ZBe1vYzK9JqRO7ZcJVgXKrrsOjvSGqp1Jj
	eRosBcKAFZU/L3YTf3/Q7kRHFNSHbWV6Tjw6n+1q3zywZVSXwyGg3jkkKdSzyjqw
	bj/UjE6mdcI1mncXhSjijSUEdksyCnXrpbACnfZaCPS5FCyO/eVXV1RkhUX5W3vE
	CTe/UN8S64Q3jJpGdly40SnU4wKFDXwdd3yTF16XhZrHvkFjhZdT0+bs0CVpfGBF
	iMXPuay4fbqe14826v5ODA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1798374859; x=
	1798461259; bh=vVCReRnODDOaI+gzcq74VMsAttKa5LTxTbTvNaLiWU8=; b=3
	dcBykAjz3gr+BUgz6ZyEq/kb9gL9EPNRm3CU7+KULaDUsiyapZbqdtuI4jxftZS/
	BLDf++00p3g3AJheSYABeixhhwsZq9fbF4lXnCqWMsNXc+13C+XePb4NMb0tqpFq
	QjS9rcvcq6XWtHPJ725v9YjgczUNcj51O6Iih9qhMNaNqNDVm3+QCo2QZKZ3qFxR
	rhigDN5zLpLL8DXGswJIpLDilfSAnyXHLTSpFhZMz41fVMa5y8YDJSYDpHwq+7vH
	8dVVvnwKsDzqhDGv7SkzI6qah40g5+X8J6srKatCllrLIc0N1rc4kuOxXGho/WA9
	c11JRrR00ngKiE5PXOS5g==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798374859; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:eGZ4aVGcrCX2aBFlkzwRTdYYSG3jDYA/AMIHPKteqku98YD
	Xe2xmTjJp5W4fzg1q//ByiVtyOdg/9lEQNSskiGAH30FkejXljOu0sItola10s/o
	xR6O9h8PAgl548uDInGNxOXc3DYae3uUgGk4z9Kl54TSx9c+N2cdd0gRMwWu/MAf
	EJW0DMxTFiLtHtr7jxUkiOWDXyKBT9oKpUNdv1RJrYmYGa4JaYWBqLShyg2cReFH
	/QU+65HPi2cp+6+c7bOA/Xf0o9CWPtEtc77OevLj3lX9vAdwkBT+BPL2v8SzEMgZ
	QMX9ti5YJwwKB7wndY4DiRgRbi1JAbLssYuvyDA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:koJWNyJWmEt9joRky2jBj7H7lYDV0ReMNAss5E7JHc8=:HFsOG8ZFHluMAkqLmHnlBCrp3mEaO4HVtB2wFncJaQM=;
X-ME-Sender: <xms:ywUxawSj16sNe-EdFDta3kdqMY--MVdhKX1FYPH_oOGrOeouS03w6w>
    <xme:ywUxaxdCZ57w-sqJ1SpARpIOsaAwX2Vf25bbj4lc4yknL-rCi8zSD_UCEcD6MZuJa
    hG2kGRH0lzuZzQhoeen6ThGHCAxqVEB_Pv9LGfYpnPtrEJ4c8ubZUc>
X-ME-Received: <xmr:ywUxa3ooT195GPImgl4GvN_1Y5GeHZ6NT2cjZ_d_mWxSrdu6gFolNNc3MCygFsdMq1sDpSDA0bUZQCAGuD-U8BT3Xx2K9onJnA>
X-ME-Proxy-Cause: dmFkZTFSReJDHsaIpDFyAXoMdfzxu5vR/fvcbTYlad0WtQWt+vHROso4T8PQiDbi+JSoF0
    THTIBF1aDpDhBt5Ll6/dClmwBHK71l5ZYqDvF6DcFANKZ7zQ7MmXS50SMKNKwxhXqGSOxz
    yqRRQVRZGHXPZoL/94sGT4cdMXBM8u1yDEraybxurZFfkn8n+4dlfjY0FIrmIle5A6Kpyn
    IY+uncJPHgg1x8elLiMpJ3bBRb7Bu/SpdybFBOWuymRsrUpcGoAWQGwdu5Ihqhb7DDQ+bp
    oBZyn4E1cr68otKdrDn2JuHdJdieE6HHzslIou2lPe/SdTQMO2IWrtct42UGnCzCZ5AGDy
    bHmsj62A+dy/08o3iSVj5fDashtfcj6tPTq8pHwq0ognknp9gqsgoapalEqu/cJW9/kcfq
    78iGewlLENdTRhyl2BO8Q6xF2x1hkVH8dyPYhW8QR86fsLHMKwRNwfi75KXn98gisxMPLI
    bXb9SnH8Ls2YFhAvCYbRTVLXxWAaSfNnTS2BPQQx+7jdOlhxedI2pQdqh4QKrIMIyu8Whh
    FTyqcvNVQqaPgJKmhvvGIIeQkCTe1y+5OL5SbUbQcGSim0u+m/9eURTtVkjVxwPu+15W06
    AjBSKrRF03z3dA+Ee42p6zkxjIFsqJzAp9e9e8A6l8U+90SsWDLagXdVGifg
X-ME-Proxy: <xmx:ywUxa69Hd7PZMrbGKqQ94sUzGcDx0s4S7Xa5R5MQQVXQ3h-J4y0twA>
    <xmx:ywUxa7eO-tHa4vHNXpspU3ICKr6ixThmYgJOSPKY_GCrQ-RoaNVmXQ>
    <xmx:ywUxa8JMy1XxNyFCzQDrGTT8bl1qYhXaJ9BEuJzPhvAKLatJh32rTQ>
    <xmx:ywUxazhxZjvZJylev_TLxOgIvxcPzXQspRmwvjAgc0YqESNE0GWYUg>
    <xmx:ywUxazjfuxf09F1hQ_5iDb5OjM_OLoqs3HbcD6W8ja3a-xn1V_b7sJXe>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 27 Dec 2026 07:34:18 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: =?utf-8?Q?Ren=C3=A9?= Scharfe <l.s.r@web.de>
Cc: Git List <git@vger.kernel.org>,  Jeff King <peff@peff.net>,  Johannes
 Schindelin <johannes.schindelin@gmx.de>,  Olly Betts <olly@survex.com>
Subject: Re: [PATCH] grep: fix matching of ^$ at end of file
In-Reply-To: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de> (=?utf-8?Q?=22R?=
 =?utf-8?Q?en=C3=A9?= Scharfe"'s
	message of "Sat, 26 Dec 2026 21:23:52 +0100")
References: <9c4b9d44-193c-465f-8bb2-608737ba0631@web.de>
Date: Sun, 27 Dec 2026 21:34:17 +0900
Message-ID: <xmqqfqvinbqu.fsf@gitster.g>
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
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

René Scharfe <l.s.r@web.de> writes:

>  grep.c          |  2 ++
>  t/t7810-grep.sh | 18 ++++++++++++++++++
>  2 files changed, 20 insertions(+)
>
> diff --git a/grep.c b/grep.c
> index f9a26e30b69..56b419c80e0 100644
> --- a/grep.c
> +++ b/grep.c
> @@ -1649,6 +1649,8 @@ static int grep_source_1(struct grep_opt *opt, struct grep_source *gs, int colle
>  
>  	bol = gs->buf;
>  	left = gs->size;
> +	if (left > 1 && bol[left - 1] == '\n' && bol[left - 2] != '\n')
> +		left--;
>  	while (left) {
>  		const char *eol;
>  		int hit;

Decrementing 'left' here hides the final '\n' from the rest of
grep_source_1().

Wouldn't that break the expectation of the show_function peeking loop
for "git grep -W", though?  Later in grep_source_1(), when show_function
is set, we run

	if (show_function && (!peek_bol || peek_bol < bol)) {
		unsigned long peek_left = left;
		const char *peek_eol = eol;

		/*
		 * Trailing empty lines are not interesting.
		 * Peek past them to see if they belong to the
		 * body of the current function.
		 */
		peek_bol = bol;
		while (is_empty_line(peek_bol, peek_eol)) {
			peek_bol = peek_eol + 1;
			peek_eol = end_of_line(peek_bol, &peek_left);
		}

		if (peek_bol >= gs->buf + gs->size ||
		    match_funcname(opt, gs, peek_bol, peek_eol))
			show_function = 0;
	}

Let's imagine that we are running "git grep -W" on a file containing
"match\n \n" (gs->size is 8).  Because the buffer ends with a space
followed by a single '\n', the patch decrements 'left' to 7.  Line 1
("match") hits and sets show_function to 1.  On line 2 (" "),
end_of_line() now stops at the trimmed end and returns with 'left' == 0
instead of 1.  match_line() returns 0, so we enter the peeking loop
above with peek_left == 0.

In the first iteration, is_empty_line() returns 1 for " ", so peek_bol
advances to peek_eol + 1 (gs->buf + 8), and end_of_line() with
peek_left == 0 returns peek_eol equal to peek_bol.  From the next
iteration on, is_empty_line() sees bol == eol and keeps returning 1
forever, hanging "git grep -W", no?

A quick addition to the tail of t/t7810-grep.sh should be sufficient to
see if I am misreading the loop.

 t/t7810-grep.sh | 8 ++++++++
 1 file changed, 8 insertions(+)

diff --git c/t/t7810-grep.sh w/t/t7810-grep.sh
index 465efd5aab..ba3a1a1ae1 100755
--- c/t/t7810-grep.sh
+++ w/t/t7810-grep.sh
@@ -2011,4 +2011,12 @@ test_expect_success PCRE 'grep -P finds empty lines' '
 	test_cmp expect actual
 '
 
+test_expect_success 'grep -W skips trailing whitespace with final newline' '
+	test_when_finished "rm -f trailing" &&
+	echo match >expect &&
+	printf "match\n \n" >trailing &&
+	git grep --no-index -h -W match -- trailing >actual &&
+	test_cmp expect actual
+'
+
 test_done
