Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797826687;
	b=N1vd7TSo/HA/8LjLxFYA7bDQ3anMK7eVkV/damiodGtdsCrGIakcFPizQnygq40NdhR3
	 rxPs8mH7lBFp5A9KnllMoZAkgA/BOfg4+N5rbfi9Top7WPx96mz9aa57+wwLYcIOSNC22
	 STYGYfmwXfUEgBQdZKAYuRBMvmWYHur+10l/dyyHqq5r8DhrSEdOiAR3AjAeYVY/Ownj3
	 tPmY4tHdneAdc1w/+rt96F9s7+3mvlg2fVei0LKdpNN/Z/TDyqO40jLiyVsm25uFfleBU
	 JLYnUSOU1Dn3Jcdu0KRW5aUGF+zF7K/KmOypfZK+yo3JGPZtPDBXaamCir7A74OZXkg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797826687;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=MoWnDyb6kx7gHiM2yBhuWPzKHZXUmFHLwTa+y852RIE=;
	b=zpEMJLeuMhgVfV9aV8djxYH906X1Ru6XASB+GAFacLQ0qKgBZKiO3frkqjsMRj9viXYZ
	 2h7m7HNwQ8HpD74yPuiuE4QzKVdZ0mRczsecg+9LeFfQ9kq5VWkcwudB6s66dPlghrtME
	 mdxx3F8zYMyr2+SJ4jnxn+xSTaUA8xC+JoGjVbzn3zammjHv1c7oWSW1LcFe3wn5+L+UD
	 sp+gPn8Y9Vga5F0EStkA7lnQcR/8aBb+sIUnvREtdR7j8Xpav93DvdzoO6g2SUAcJZXS5
	 G+rKXj3KcsOexTtfV1KfsUbxelYnHOTPp8y8SaQsLmjvap1/hF9tS9AeslSucmcw+Aw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QFRVE8u3;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c7myCU6r;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 918F5606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:18:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 918F5606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=QFRVE8u3;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=c7myCU6r
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.stl.internal (Postfix) with ESMTP id C51C37A014F
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 23:18:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-03.internal (MEProxy); Sun, 20 Dec 2026 23:18:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797826685; x=1797913085; bh=MoWnDyb6kx
	7gHiM2yBhuWPzKHZXUmFHLwTa+y852RIE=; b=QFRVE8u3krH5cMjOf1VPC+HwU3
	8oY7I5hFRVBh0qB93sXI1sVeBClrh8Qtjt5GrCV9tgCQOA3yZRM1lSbSspO0ces5
	87CFw/O9Cqq1OVH+q6YmkKGAhi9xrkuwTxoFBUycvMjiA5bS6ce1LW+zePLq+XRv
	c5uK57K42WweD+181Q6M/ocm8jcWB3hbLT8vdpm5DmSjxlN3I+ZKIaT8Q+h9T73a
	8aQ3USVSK/gE+xaCF4vqrmZ2Xx6NXnu0WmHzmQmj+IKNUI5ZONj372V0gLTvnc5V
	VgwLLO0CF8C0ttskRfE/dqgKpPwU3ageUHCPTSL3k2uqpRVWEemKaMP7NjjA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797826685; x=1797913085; bh=MoWnDyb6kx7gHiM2yBhuWPzKHZXUmFHLwTa
	+y852RIE=; b=c7myCU6rcFMR0io07FgP6cnj7wfC10vcaP/sDqWMikufrz2moCv
	6ZHm8XovbBg5XSep4n6oPj0YqDe+ceWia9qiRbTPC5txTOQc7s/7pkjIbYAjDkGj
	SYEm3xGSLCvJSUQ/Raj9rb4HA8TIBoDMbkSJleGncSNI9Dhu8FU+AkUMBas8MSnH
	IpbSU6+FWMB10nUBq9QyShDaHzRE/njIsBvtke8DRsrll39rytEQJmf2xLuf1AcQ
	pA2OMNcgo5GXWTG5Omxar8O5brVjCSdVZBj7C32ns9mEGUyVF2sP2PbT8bzc6Zgx
	7qaeEY2xaSNGbnnVPw547ko6ZcGs0TahOdQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797826685; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Q7Ygq/qONsZWYkm0M2wXPtiV35pwFstGCAwS/XizWwer6a3
	e1lBPz1RTmlXIF44JT8yV833b/Dovl1EpWQ1LArIlh6K3iltwaPhUsY76GIX2KmG
	6wALx6+0GjcfxyJfm7ZJyUMp/PDZmzR43EpH/GFvxCn/14zJYo2rqzS0RCbmHXVE
	/jvYgmrUdJ2i2lkC4rtrNQeitlzz67HPNfUHKsdB7YQLss6wQRPDb3Kwl6vyiaGf
	0maz9RQNBP25U/kq8u2kPEeyqfZ7sZVXMlekurYHZCww9f8yx6L4X7IURvHTjlan
	wcv2MfZ79wonB6BKvAYsVlaIO8XzjJ6563wUMPw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:8oYJ6qz8NYuPm+k1By6atNlzHb69FzO2AUr/3rZ6wjs=:MRzybdvES9Gcx1bML4nEa/5uD+Z6zDDDlYeKuZM03FI=;
X-ME-Sender: <xms:fagoa-p8eYWnPUQEAXZX5CE9G0jAyQetowAZj7rWZAn9zvCycqKy-A>
    <xme:fagoazos23EJtYXzhnuQXKoBT9kDLYmjnLy1xb6gspSjSCd4oQAKwr52YLwq5tjbx
    M7-vRBZBwde_lZEsxJy9UlD5mRVNL6V3NTXfXJtpcb5IG0-_a5o2j0>
X-ME-Received: <xmr:fagoa4P-b-PnxnyTwVxNaJO5UnFIi_KtDziOkGoexq4bCJ6xJsMmVKAFOxdQ0UR2B1CgDv-J3lDa0wq_stze3aJXC9HHhGCG7g>
X-ME-Proxy-Cause: dmFkZTFHGEeFr0YsgVOypM6UQkhsheIlSKIBDXULM5TvmnB/3TLem7wMd4/gmE3VIsXNeE
    gf9Vy4q6FExt+IIBE1iYzGPDDgKXRXtzdVr5QdWMKSaxasO7eCvCKAZjIpStdxcqe0K3Ap
    S3WsDa9mV/1jEGOCpfMOuYEyDHhm7b8fHJPQi2W6fNByUMGRPmTmfek/MpAgaFnwC9ZlyY
    Cv4UMxMgwa3fPkEGKEwOZyJyAjzZfMaExT6IXcPup30330upm2hpKFtxUyuvFE4DVp17YZ
    qUpMYF1fumnUm+uGJSr/yqRi3NymJYSF2HTpmgPmlyJAsZyW2qBL0aRQpow463V89EN5Hl
    V1XOH2EgdQPbCSlwlFT/Thm8Iu3PSq9x88oSOFKyihHVXxOtY0deLSCLLayo0bCibzmHcO
    ffe0S9H8XedHJZd4La4FjZ3qgBcTXAnlB1kZ3i2yyuQgDCNIqOXFCZQhpCzSqjLykUvR6C
    qwMqT992KmP+lSzMO1+WpB5xlOd3FB9TiHCAuRWDDwZ2fDI2Pw2RUxkGpSZ/ehT4IqfO7u
    hsHcs/7V6R/XNX/qQ0LYfRM/c0rZmp65KiWBUsx6pOrl0dBRrwA2JNgXxVHU8aO0tQrmTq
    60WSvpiU3BUZQTN9ZS/rC/BR501xN0O5SXrh5SFwwuiDX3tOBqBiOwtY6KLg
X-ME-Proxy: <xmx:fagoa8wdPYnUj7PJC2Z3NentEzGqryG7GDAAlKsnSzvB1BUXtD1gFg>
    <xmx:fagoa5stHGUAJlbGdeD4W3Kz5LsmXT56zKhkePKQ_-kjCMom36aMfw>
    <xmx:fagoa976ciG0DQ6fzcxYFzDCVUl0ZGQ47ShvS1aqpFE5jYwXbk7FoQ>
    <xmx:fagoawRY69u5qto1vwXzl6Een8_aew9nEiPd68F13T-W_om9ibQPqA>
    <xmx:fagoa3tGLrQ2Q9vTbgZXS3_p3E1jZCrDIKpGh47m90E-80WUa1-7tNj8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 23:18:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Daniel Lockyer <hi@daniellockyer.com>
Subject: Re: [PATCH] grep: avoid hanging on trailing whitespace with -W
In-Reply-To: <pull.2377.git.1797675098571.gitgitgadget@gmail.com> (Daniel
	Lockyer via GitGitGadget's message of "Sat, 19 Dec 2026 10:11:38
	+0000")
References: <pull.2377.git.1797675098571.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 13:18:03 +0900
Message-ID: <xmqqwlp3nu6c.fsf@gitster.g>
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

"Daniel Lockyer via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Daniel Lockyer <hi@daniellockyer.com>
>
> When showing function context, grep peeks past empty lines to see
> whether they belong to the current function. If the last line contains
> only whitespace and has no terminating newline, this can hang:
>
>     printf 'match\n ' >sample
>     git grep --no-index -W match -- sample
>
> In this case end_of_line() has already reached the end of the buffer
> and left zero bytes to scan. The peek loop still advances past the
> presumed newline. Each subsequent call to end_of_line() returns its
> input pointer, so is_empty_line() keeps seeing an empty line and the
> loop keeps advancing beyond the buffer.
>
> The loop also fails to decrement peek_left when stepping over a
> newline. With a blank line before the unterminated whitespace, this
> can make the scan include the terminating NUL and show the trailing
> lines as function context.

Both failure modes in the peek loop of grep_source_1() are clearly
explained.

For context, end_of_line(cp, left) scans until either *left reaches zero
or *cp is '\n', so at an unterminated final line it leaves *left == 0
and returns gs->buf + gs->size.  When a blank line precedes an
unterminated whitespace line such as "match\n\n ", leaving peek_left
un-decremented lets end_of_line() read one byte past gs->size into the
NUL byte allocated by xmallocz().

> diff --git a/grep.c b/grep.c
> index f9a26e30b6..a272cce30f 100644
> --- a/grep.c
> +++ b/grep.c
> @@ -1747,7 +1747,12 @@ static int grep_source_1(struct grep_opt *opt, struct grep_source *gs, int colle
>  			 */
>  			peek_bol = bol;
>  			while (is_empty_line(peek_bol, peek_eol)) {
> -				peek_bol = peek_eol + 1;
> +				peek_bol = peek_eol;
> +				if (!peek_left)
> +					break;
> +				/* Consume the newline left by end_of_line(). */
> +				peek_bol++;
> +				peek_left--;
>  				peek_eol = end_of_line(peek_bol, &peek_left);
>  			}

Let's see how the loop behaves with this change.  On entry from the main
loop, peek_bol is bol, peek_eol is eol, peek_left is left, and peek_eol
+ peek_left equals gs->buf + gs->size.

When the loop enters on an empty or whitespace-only line, peek_bol is
first reset to peek_eol.  If peek_left is zero, we reached the end of
the buffer without a trailing newline, so we break with peek_bol equal
to gs->buf + gs->size (which also avoids forming a pointer two bytes
past the buffer, unlike the next_line label below).  The subsequent
check "peek_bol >= gs->buf + gs->size" then triggers and clears
show_function without calling match_funcname().

When peek_left is non-zero, end_of_line() stopped at a '\n' inside the
buffer, so advancing peek_bol++ and decrementing peek_left-- consumes
that newline and preserves peek_bol + peek_left == gs->buf + gs->size.
The next end_of_line() call then stops cleanly at gs->buf + gs->size
even on an unterminated trailing line or a trailing empty line after a
newline (such as "match\n\n").  When a blank line is followed by an
unterminated non-empty line (such as "match\n\nint f()"), this also
avoids passing an extra NUL byte into match_funcname().  Good.

> diff --git a/t/t7810-grep.sh b/t/t7810-grep.sh
> index d323927e54..de9a0d69c0 100755
> --- a/t/t7810-grep.sh
> +++ b/t/t7810-grep.sh
> @@ -1093,6 +1093,17 @@ test_expect_success 'grep -W shows no trailing empty lines' '
>  	test_cmp expected actual
>  '
>  
> +test_expect_success 'grep -W skips trailing whitespace without a final newline' '
> +	test_when_finished "rm -f trailing" &&
> +	echo match >expect &&
> +	printf "match\n " >trailing &&
> +	git grep --no-index -h -W match -- trailing >actual &&
> +	test_cmp expect actual &&
> +	printf "match\n\n " >trailing &&
> +	git grep --no-index -h -W match -- trailing >actual &&
> +	test_cmp expect actual
> +'

The new test covers both the single unterminated whitespace line that
triggered the hang and the blank-line-plus-whitespace case that leaked
trailing context, and cleans up the untracked file with
test_when_finished.

Looking good.
