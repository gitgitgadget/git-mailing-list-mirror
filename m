Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.156
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797847087;
	b=dVv+ZlBkrx5wCNYiQN/52oU1qFsOISiSdldSMBe8q8Jv/WIG6Q3CBMkaHdtwUC7yMHpW
	 jb1ixn8Mu75S8QUn44qKBR1n02N5vXaZMcCv6BiL1aQtdvtxXqATIad2BDI+eKBmjFqQx
	 aMzT6mK+eSafgpPOSTVfX3mtCSSINi7igXihbi58Pkmd+uZFe+DKH2KidH2KOhsctzGRq
	 gTkHOaCcwdu5JGfwKp9y+PBNd9FuU/o+3JA4obe2dvLIoKj1f5q4+p+goNI7ir8kVh++i
	 V9XU2xfFWaqAfRKVsYl+8VLDaPzshl9Z+l4Uyj4QxPWXxtfTXUSpHC5b8X6dJTbbHxw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797847087;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=5vn/XFPir6H0mGo94/qFGyhDhKG9pAHCHzA6QlG/nFw=;
	b=ma3BJoC6Y7oMJ0ZJ6QvvzPd3LjcsE+FmTPlhzu9l6FuNAK1+Ik7hMYa7O1TDloP4grRv
	 npojVX55ljphJAamjjwfCy0ovpL8TZg8iKBdv2fzCOhFtaKqIPikY4hj1Y2X2XvhwEfmm
	 Iq4D5QI9fyE25M+irthx3odiuahqoVDlmfnOMeJ88+Ih/Egkaqffhu58JSAr06y3clZnA
	 UpJgAfIDl5McXn/jKTxO8TKe0d6vexpwnoooKfU7tKrQWcX9DTmGj9FwEEgM6K7JG+MT9
	 T7NFanylDZB6CFFiFdF5XDjBY4rkOLh5sA7/hZYSPebi1jmsDpj0RhEQSsozyTN9YlA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="Tdij/uxl";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PsFBGVlt;
	arc=none smtp.remote-ip=103.168.172.156
Received: from fhigh-a5-smtp.messagingengine.com (fhigh-a5-smtp.messagingengine.com [103.168.172.156])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 69803606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 09:58:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 69803606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Tdij/uxl;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=PsFBGVlt
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 8808714004CE
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 04:58:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Mon, 21 Dec 2026 04:58:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797847085; x=1797933485; bh=5vn/XFPir6
	H0mGo94/qFGyhDhKG9pAHCHzA6QlG/nFw=; b=Tdij/uxl5cQs44puuxR2Cm9KIH
	BcdlBDlWLgB2Rvm/OgEhTptSuW8K3V24Pi54vTjCXhnSkEttIZTl0zqJ7DWx6Jhj
	4IaaZNcEGPUFG+sK6yb+EoQyoEGEy5eDErHL2w1l9WWAkTFAXQF6FHiNBPdMR6Vu
	b1V7ANmw/heput+H/p7+3NpsCa+tCMGiQt6vcCpPzOkf9td2DJvmkhfcg8zzTBgz
	9KZ0wKCjV4R0VHNhmcD8/ahisBIlhZUY4LH/Ze8laVa/EEf9aqwEvwOM7LxIKWId
	ERDx/jzN6jivK9kBm0+XmlbTHqxmEbKgcLBEcICVDR40f6e5eGxF//VRWlkQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797847085; x=1797933485; bh=5vn/XFPir6H0mGo94/qFGyhDhKG9pAHCHzA
	6QlG/nFw=; b=PsFBGVltm2Jytx1IjM0LsUOeX4h1UuVRp47R72WfObSpARVn4YU
	43wnkcCeVTiqZtjtoV9R8Dma6vkZH44myCyJdpZS0RC+0fISa/nSgtGewpcsLEcG
	Zp6E1A9zPDmFwR02BtXZfx+FPHxIA3JwEusGqJvebdchdvi2Xq2h/qhb1kfao0RC
	XYysfYYIiMkIsDVrgpaCEq/BMchR89XDPEsaPIhH7PAPCJj2nKF/1oRoBOGml30b
	DXkSR0CLD9ivDoY/K/X+TFiR3dwS8Fx7hU8ntLimSPPusIJYi367fg951YgDu/dp
	gKhASIRVDwTwUWI7oqitu8uzPD2Qj+BP7Kg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797847085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:blHc/nZ54PpX1JTedStlNKSmLk9/mamk9IGcJlp7byTN8rq
	TMTiepB/IVeZBmsHfLDX6vbc7W636UP6IiisMIpdtFPO0B9b29wIkdlxzVdX4dIF
	ButM9u/7tomWIuBg2UaiVd0eXirTmqv9ci4l1Kew4pL5zvAbp5yhzoH82XhB4Q1k
	qwyrrLltIOrAGM9zxj8tseBuqNx9HCN0dD/Saz+3zM9YsENjre6KMAT7Ca57UVXb
	B7dA6E38tGlVY0TgVNmOWWT/FMm+Gwu5UpZYNSdipmp+uNgc/Da+SUk3hHnzhhlx
	jMZGlclJv5nfKTKvZc1FbDA52ZQi5ZmjiuLi6QQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:csqgnWaqbTdslrgaW5RIjtXOec9Z8KoHxUBfxt1CDMU=:LOZBDFMp4o8xPEd3xARkWFhFQGEdjG7h5d7U45HVSxg=;
X-ME-Sender: <xms:Lfgoa5IhEW8ETFOVzbsTD2nOcDMSRDDpeajBrOD0oeNuV9YFUHh8NA>
    <xme:Lfgoa424fTShJ4F_7ie0sCw-KIuVoEUOHyPBsz4ahNqV4YCMfx6mZie2Q-hi9mhfo
    8z4Qj3zaNtzaHMh6bqCaJ9F6heKNEp3_P26E0tejYFYa401t-Z1ng>
X-ME-Received: <xmr:Lfgoa7icFf7IN29i5px8lq_vd2_wnUlCeNY7pWnyhOrFhcvhETB7s-fqQwByfxYSjBkX2Zbictx-DpQu-kcOP0mwtPp4Wgpc3w>
X-ME-Proxy-Cause: dmFkZTFG/wkocDB04QTgp1p9JNEP2X/58MsjRsraXo1KoUUJsSywo85NxqSXi1siQZpi6i
    aY5QOfVEtI+4bQXOkT85k+CwEvz0Ot7MKpAYcZH6chQp+4xOmGLiDDNDPODCYGE8aH3VoA
    eGebQaJIn5q+Kg3jvgVjMuvbZa1tQA4FnQvhD8tp0DMBxKtG5E8fIIkLUGSMBdKUtB4HEj
    NMUKTJCdDUCRmzAlS+aiycGfNWSbnpzMUg82TUsxBuw6amc/B3Hj7ezkh7LgO9T2NGzDZo
    q9BbQ7Fcd1yft8attSTu2RwNcA7BSZT1A0ta1r/E/Y2qdXkzYaYOd2de6hl5rO0WzIgKNY
    Y1my4xYBHZrYtecaPJQMYczmkD+cct7pZXnNPiomhk22UkAxGWOeQayjGRY55a3r9hSy2b
    9YgKCQnz9DrPl73PiN9QKWThuLot2NNT1BR9kKOhj5JnlpWvmiFM3t8tbWx5bYFCYgBdZw
    hjvkHOYD2LzTNUIAmmQMHCLZZhXLusiJXIiu0sZ2jXDABl64FXjYwtdi2lJ+Or61HDkO8I
    ry+B9yDs4iT+0EjHVoG2T8Ti1IywZMtOcLZhT6Rxc3yC8Qq3G6Ln/99LubXDyh5yxdHXwK
    qpvmGcmj5ZdaoZ6DPdMUfML7JRDoHjN2KtMosHV0ya5CpXTQFY9mSsN9xvGg
X-ME-Proxy: <xmx:LfgoaxV6joe3nQWwu_z7WWwpc5fqP1claER7uW9StHL_gjaPVJV7YQ>
    <xmx:LfgoayWoKuFJN5JYtuYkBvwd3YCHPo57mRFAbbArRIQnmFsxfj98CA>
    <xmx:Lfgoa5j0htl3-Fogh7wwg0TsBWOzYwMOl-Fs_anuCCxd6wstt-Uo9w>
    <xmx:Lfgoa1YrXzjMVi7GD59khEjhwwJ8C0VzKpYE1qaqs2US0aKS-lzDdQ>
    <xmx:Lfgoa-rVK8-vdq5-oA6XDERkX8j804Tu228q4J3HbT9ARwh3MWRQyZb5>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 04:58:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Jim Carreer <jim.carreer@gmail.com>
Cc: git@vger.kernel.org,  johannes.schindelin@gmx.de,  grawity@gmail.com,
  mail@thomasbachem.com
Subject: Re: [PATCH v2 2/2] sideband: sanitize split lines as a whole
In-Reply-To: <20261219121330.366956-3-jim.carreer@gmail.com> (Jim Carreer's
	message of "Sat, 19 Dec 2026 07:13:29 -0500")
References: <20261213120151.202114-1-jim.carreer@gmail.com>
	<20261219121330.366956-1-jim.carreer@gmail.com>
	<20261219121330.366956-3-jim.carreer@gmail.com>
Date: Mon, 21 Dec 2026 18:58:03 +0900
Message-ID: <xmqq1p7bdkgk.fsf@gitster.g>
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

Jim Carreer <jim.carreer@gmail.com> writes:

> Sideband messages are sanitized one packet at a time. When a color
> sequence is split between two packets, neither half is recognized, and
> the user sees "^[" followed by the rest of the sequence. Hook output is
> prone to this, because receive-pack relays it in 128-byte reads.
>
> We already hold back an unfinished line in "scratch", but sanitize it
> first. Hold back the raw text instead, and sanitize the line once it is
> complete, or has to be shown anyway (errors etc ...). Single packet 
> lines are still handled without making an extra copy. 

Trailing whitespaces on the last two lines.  No need to resend, but just
noticing and wondering why, as "git commit" usually sanitizes them away.

> This also means that keywords like "error" are highlighted only at the
> real start of a line, even when they are split between packets.

This paragraph could spell out both halves of the keyword change
directly, e.g., that a keyword at the start of a continuation packet is
no longer highlighted in the middle of a line, while a keyword split
across packets now is.

> +/*
> + * Between calls of demultiplex_sideband(), "scratch" holds the raw text of
> + * a line that is not yet terminated, as received: an escape sequence may be
> + * split across packets, so it is only judged once the whole line is seen.
> + * Sanitize it (and prepend the prefix) before it is shown in any other way.
> + */
> +static void finish_partial_line(struct strbuf *scratch, const char *prefix)
> +{
> +	struct strbuf raw = STRBUF_INIT;
> +
> +	if (!scratch->len)
> +		return;
> +	strbuf_swap(&raw, scratch);
> +	strbuf_addstr(scratch, prefix);
> +	maybe_colorize_sideband(scratch, raw.buf, raw.len);
> +	strbuf_release(&raw);
> +}

Because scratch now holds unsanitized bytes without the "remote: "
prefix, any path leaving band 2 needs to prepend the prefix and
sanitize the buffered text before it gets printed.  When scratch is
empty, finish_partial_line() returns early without allocating.  When
it is non-empty, swapping scratch into raw avoids an extra copy of the
raw bytes, and adding the non-empty prefix ensures scratch->len stays
non-zero so ...


>  int demultiplex_sideband(const char *me, int status,
>  			 char *buf, int len,
>  			 int die_on_error,
> @@ -325,6 +343,7 @@ int demultiplex_sideband(const char *me, int status,
>  	}
>  
>  	if (status == PACKET_READ_EOF) {
> +		finish_partial_line(scratch, prefix);
>  		strbuf_addf(scratch,
>  			    "%s%s: unexpected disconnect while reading sideband packet",
>  			    scratch->len ? "\n" : "", me);

... this "scratch->len ? \"\n\" : \"\"" separators in the error paths
below continue to work.  Nice.

> @@ -336,6 +355,7 @@ int demultiplex_sideband(const char *me, int status,
>  		BUG("negative length on non-eof packet read");
>  
>  	if (len == 0) {
> +		finish_partial_line(scratch, prefix);
>  		if (status == PACKET_READ_NORMAL) {
>  			strbuf_addf(scratch,
>  				    "%s%s: protocol error: missing sideband designator",
> @@ -351,6 +371,13 @@ int demultiplex_sideband(const char *me, int status,
>  	band = buf[0] & 0xff;
>  	buf[len] = '\0';
>  	len--;
> +	/*
> +	 * Data (band 1) is never colorized and progress (band 2) manages
> +	 * "scratch" itself; for any other band, act as if the line had not
> +	 * been held back.
> +	 */
> +	if (band != 1 && band != 2)
> +		finish_partial_line(scratch, prefix);
>  	switch (band) {
>  	case 3:
>  		if (die_on_error)

In pkt-line.c, packet_reader_read() calls demultiplex_sideband() with
die_on_error set to 1, while recv_sideband() passes 0.  Excluding band 1
here keeps any partial band-2 line intact across interleaved primary
payload packets, which matches how recv_sideband() and
packet_reader_read() already preserve scratch across calls.

When band is 3 and die_on_error is 1, finish_partial_line() sanitizes
scratch right before die() exits without printing scratch.  That is
harmless on a fatal exit path, so keeping the single check above the
switch statement is fine.

Looking good so far.

> @@ -370,23 +397,31 @@ int demultiplex_sideband(const char *me, int status,
>  		 * The output is accumulated in a buffer and
>  		 * each line is printed to stderr using
>  		 * write(2) to ensure inter-process atomicity.
> +		 *
> +		 * A line may span several packets. Its start is kept,
> +		 * unprocessed, in "scratch" until its end arrives, so that
> +		 * a control sequence split across a packet boundary is
> +		 * judged whole instead of being masked as a stray ESC, and
> +		 * keywords are only highlighted at the real start of a line.
>  		 */
>  		while ((brk = strpbrk(b, "\n\r"))) {
> +			struct strbuf joined = STRBUF_INIT;
> +			const char *line = b;
>  			size_t linelen = brk - b;
>  
>  			/*
> -			 * For message across packet boundary, there would have
> -			 * a nonempty "scratch" buffer from last call of this
> -			 * function, and there may have a leading CR/LF in "buf".
> -			 * For this case we should add a clear-to-eol suffix to
> -			 * clean leftover letters we previously have written on
> -			 * the same line.
> +			 * Only the first line in this packet can have started
> +			 * in an earlier one: join it to the start kept in
> +			 * "scratch". Any other line is used in place.
>  			 */
> -			if (scratch->len && !linelen)
> -				strbuf_addstr(scratch, suffix);
> +			if (scratch->len) {
> +				strbuf_add(scratch, b, linelen);
> +				strbuf_swap(&joined, scratch);
> +				line = joined.buf;
> +				linelen = joined.len;
> +			}
>  
> -			if (!scratch->len)
> -				strbuf_addstr(scratch, prefix);
> +			strbuf_addstr(scratch, prefix);

When a buffered line from an earlier packet was terminated by a leading
"\n" or "\r" at the start of the next packet, linelen was 0, so a
special check was needed to still append the clear-to-eol suffix.  Here,
joining the buffered prefix with b[0..linelen-1] into joined makes
linelen equal to the full line's length (joined.len > 0), so the "if
(linelen > 0)" check below handles both single-packet lines and lines
terminated at offset 0 uniformly.  Subsequent lines in the same packet
see scratch->len == 0 and sanitize b directly without allocating joined.

Losing special cases is good ;-)

>  
>  			/*
>  			 * A use case that we should not add clear-to-eol suffix
> @@ -400,22 +435,20 @@ int demultiplex_sideband(const char *me, int status,
>  			 * suffix to this single line break.
>  			 */
>  			if (linelen > 0) {
> -				maybe_colorize_sideband(scratch, b, linelen);
> +				maybe_colorize_sideband(scratch, line, linelen);
>  				strbuf_addstr(scratch, suffix);
>  			}
>  
>  			strbuf_addch(scratch, *brk);
>  			write_in_full(2, scratch->buf, scratch->len);
>  			strbuf_reset(scratch);
> +			strbuf_release(&joined);
>  
>  			b = brk + 1;
>  		}
>  
> -		if (*b) {
> -			if (!scratch->len)
> -				strbuf_addstr(scratch, prefix);
> -			maybe_colorize_sideband(scratch, b, strlen(b));
> -		}
> +		if (*b)
> +			strbuf_addstr(scratch, b);

Keeping the "if (*b)" guard ensures an empty band-2 packet leaves
scratch unallocated, as pointed out in the previous round of review.
Because write_in_full(2, ...)  was already called only inside the
delimiter loop or at cleanup, saving the raw tail here does not delay
stderr output compared to before.
