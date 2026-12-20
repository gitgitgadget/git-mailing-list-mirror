Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797800886;
	b=Yq2DrZK7J2IY87yx0yCh22hFcsmdsrb37T9eVtWndJsb0BdPE35wBsGOvSDQnGw+bA/M
	 aSAaFurjlOBJOn1fEsfMC/i+t55vaJLTwoOLzpAFzsmXauaB74e0dFKw/97Xd5uwwCEEi
	 xmT9O6vylWsaU90YgO/+oaX1Z7LzNqHFGES3PCOJm/Wwuin8JPQ8ys9tdAm2MxzGX6cmT
	 edYmnt2Z4r9tIiDsjAslPGnhrW2jOPjDWEXyYBfxbZOgBQUg0dgiWY7Xmy3LYJLS/WBDo
	 L/eCvd4tUx6Ze8H29xybpNvH5HWnkHAEYZ2P0oKNAANDjgaTV6trRKQn5g47BGjFwqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797800886;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=fjLMr8W5A57P3hhcr9nEOXGNfVQe05HufO5qFAgHDl4=;
	b=N3xPKsDJ7BldYI4Yks7L6YbozxgjaOu/DtxEr83BKiUBGuMpVBwdJoPKPMyNgJFWHzH5
	 eWtBEItRvrvrcELsYT78IBblox/dAZrLj5sGPdLbqn48ETsjBg4ZcNF3MUB7eLhRe5fKu
	 pzRUZHNbWjzqLlCMjXtt75JFgsoqSnnB/sWybUWWiNRfIZD1ZIIOT+q9ZZKN0yDT2p5xV
	 jALcJ2UEbr1snXlW4smxROq7uTv2eGdZkIWIOrf3daIu/oWnCSu7x3EKqX/W0VOxzrSut
	 181A1P5o72Hmg0It5E8CHKxDq9B27FO/eFgTHMvLAATiVl7DUsP2viLEdGcZEWMbO+w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=USctu6xt;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2M2Ps3L8;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7D06A606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 21:08:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7D06A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=USctu6xt;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=2M2Ps3L8
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id BA8BF1D00308
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 16:08:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 20 Dec 2026 16:08:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797800885; x=1797887285; bh=fjLMr8W5A5
	7P3hhcr9nEOXGNfVQe05HufO5qFAgHDl4=; b=USctu6xt+lLa34wz76DB65PXHz
	Z7Vgdm2cXiGQ8jFpw9KNQ24yK7dUh1eU/aLF5Y/kPU5qAjY6PbrwLTukcdZZEGpM
	BzAm8UDh0Hwvid53uYKzZGS/3tNAGY86GapBgVXn6s/6O6C0F/TW3Uiam+RCkrO7
	Vj8fauNVNWkW1Q5q7r6SKSBblsJuoFBUFLQPnksqqtfVyeYj4rgsKBepJaeVCUNo
	IOh7+RbEJAscZXAc9XOkbRvGy+G3sPGNue9Oe58FFlymviYKGzHHeNS4Glr1eQH7
	OP3yjraqHZS7Sjcyd4irjrbCHfenwpCcuJAFVyvmrt52IFttFrYg1uoig6Hg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797800885; x=1797887285; bh=fjLMr8W5A57P3hhcr9nEOXGNfVQe05HufO5
	qFAgHDl4=; b=2M2Ps3L84zlopABLL4Bnh53guPwUCEuY3D5aT6wmNkQyUklus5W
	tLkGG6w189iXa83tT2i1Mzgv43oiDggGpSwhS8oRn0+SzAkHfaPDvjU8bqYFKcAZ
	tAPZudPiBAgBCkola0H8APpc2bxThpqOIgrcZCTM0i8T43A4rGx8DYZ+v47lxtd1
	5kCdd7s/m+YmNWaC/M+TzHAA7mAWaa1IJEQ/xd0Gmo9XmBE0ZStC5ofeOWiOW+3c
	1eTKOCavvT4nO3oQY7QXUciChudHoivjO6aNG5H4UbbgQAoVhX4KUQ1ek2PLsS+l
	e6d3rRp5hB/ATLx4YryRy+kUZGJDFLqCJag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797800885; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:tEY6aKH9nsX1Hr6Dq8xQisww2SKrtGQkPbSraYRbZVMSfX3
	BMnLB0WXDhqCbWgas05z56PoMraWWWzf62aZODo5aS8PfnMOMchpR2XrcaJdyfqW
	SI3HL5rLlDKS1sV/gE0QgEkXQyE9u3ppMjM7H7uOuEmPwRHRcQLjjJJMD0r3MaCS
	z0I8h9IFbiEl00buMX7WE5g5vn/D6XEapcMyRj+etbpYb97sCOPvIhnfSG/ejR0W
	AQS2p58mpkUkVmq9rHgK565n0dXOomSqulDXP7pJdXk/+lNEb0RxWhFqN/vKwWuv
	H13eZ66WgeClHT+VaHL5dAPXXjVXw7TnCxviBlg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:i9loQPmYTiKIpSFxcDcmHI5ssOi8efmwnTbxssHxIRg=:cBkj7jyfikeXM4QHReLdDjsVF+moljTUPovlDyCuzDc=;
X-ME-Sender: <xms:tUMoa6OrJBLO1nL_g5kuupx6KXlNoIkZS7e6MHbIupHyt231vqe9bw>
    <xme:tUMoa8rHhjcaqnWq22BlzKtThRMeyyRC1NfciK0wM7bQY2nSiJiE24TT1led2_MKJ
    im-SOZkGPfVpFx7-zTf7x_ioCsquifSq0P3Dyk2-PPJbuPN3hWpdWA>
X-ME-Received: <xmr:tUMoa7Hn3V5yvs-nGyA3jaGUXMa8Mcb8QFVTZ5Q4wD-qRxflh_YjR07yej6BKEOlKti33G2Rsf8zcX9Dt7B4-Rn27jiCM7GTIQ>
X-ME-Proxy-Cause: dmFkZTEtW09cw2GtGeaKRvVFBS9k6SyWOQRD+WDOmyeV0xNIIttNfMQ/bOYfwq77nRCrrj
    +qU4WxItkfWKz69btXg8kHSk5Q6PDMAadi30uShT/U54xmE4bPxC4Kq3qp6Y6koW/V12bF
    6cjnXL2VfnvLWLt1TL4387LNjIOept3qtbyhUNSeVxOwH6fPd282iqJ0pDPW7mdya0RhWH
    tslkQfAth8cjYgFE4gm4qejCFIeioWMXbGgqaez7qmxNN/xUMVGd2pbw2Ry6l5M8vvQikO
    VFqwT+5olC9f6Gv3UwhS3MNszNBAKkgLz9oVTFjPgukJMwEnLaSrdhHf1P7IGi3Lq4KPb8
    pWEoy5RySmFh+WZU9HB+QpJY07MFVkBd12sS3N6LdVI1+PJjmYdgtgcyWGD3dceTwP6IjC
    /6pJqto2ckHDnahxWpp0BtSWGertn7ekKtrUb9wwT4cgHeVqqtVT3RmVEgZW18a8pbuOg5
    9TTS+pSqL9dckm+dBsMoXfZRT8gglMxRlQ3W5Tk3Sni2bYJ/LHxJVQ1Kvtg2p2D6krW/At
    bNDZtaEbRQsIs1NBn4YKy0Lrn25s+O5xubVNBEsMpmzJI9X5n1EUOPydjKUFafzGkRkuul
    Om29pB3zgnZU3lTU02mUlprwRnJXWDdFR1ql09YDtE8qdlITkw0eHUzUB+Mw
X-ME-Proxy: <xmx:tUMoaxocvrtNY7iCT-tDae7vKNXjjqgiD9C3bnZGevRmUoIuz-4giA>
    <xmx:tUMoa0Yin5dg6tjS875Z8qwmO1ERAwLJp3CoJzz-5232u8Vw10vCQg>
    <xmx:tUMoa6WaRGN6EGrNwINNHQATNhdya9xRpPecHhVyyJ1XdUOOnEPhYA>
    <xmx:tUMoa9-MSpvx1qB0DzS55zFC3OLRBwwF2vzYIcbLC06IvNLTxnuQ1w>
    <xmx:tUMoax_qj1q8XA21NiaZK6_T064bo5OH335-NtvTlSXwNMBItnFF0a8Y>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 20 Dec 2026 16:08:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "brian m. carlson" <sandals@crustytoothpaste.net>
Cc: <git@vger.kernel.org>,  Elijah Newren <newren@gmail.com>,  Jeff King
 <peff@peff.net>,  Phillip Wood <phillip.wood123@gmail.com>
Subject: Re: [PATCH v2 4/7] hex: label usages of hex parsing for object IDs
In-Reply-To: <20260907195941.1024289-5-sandals@crustytoothpaste.net> (brian
	m. carlson's message of "Mon, 7 Sep 2026 19:59:37 +0000")
References: <20260729233215.398654-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-1-sandals@crustytoothpaste.net>
	<20260907195941.1024289-5-sandals@crustytoothpaste.net>
Date: Mon, 21 Dec 2026 06:08:03 +0900
Message-ID: <xmqqik0nwtho.fsf@gitster.g>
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

"brian m. carlson" <sandals@crustytoothpaste.net> writes:

> In preparation for a future change, label the hex parsing we're doing
> for object IDs by defining a constant called HEX_KIND_OID.  This is
> currently the same as HEX_KIND_MIXED, so there is no functional change
> here.
>
> Signed-off-by: brian m. carlson <sandals@crustytoothpaste.net>
> ---
>  diagnose.c    | 2 +-
>  hex-ll.h      | 2 ++
>  hex.c         | 2 +-
>  http-push.c   | 4 ++--
>  notes.c       | 2 +-
>  object-file.c | 2 +-
>  6 files changed, 8 insertions(+), 6 deletions(-)
>
> diff --git a/diagnose.c b/diagnose.c
> index fc11cea229..9c652d36a6 100644
> --- a/diagnose.c
> +++ b/diagnose.c
> @@ -112,7 +112,7 @@ static void loose_objs_stats(struct strbuf *buf, const char *path)
>  	while ((e = readdir_skip_dot_and_dotdot(dir)) != NULL)
>  		if (get_dtype(e, &count_path, 0) == DT_DIR &&
>  		    strlen(e->d_name) == 2 &&
> -		    !hex_to_bytes(&c, e->d_name, 1, HEX_KIND_MIXED)) {
> +		    !hex_to_bytes(&c, e->d_name, 1, HEX_KIND_OID)) {
>  			strbuf_setlen(&count_path, base_path_len);
>  			strbuf_addf(&count_path, "%s/", e->d_name);
>  			total += (count = count_files(&count_path));

The loose object directory fan-out is of course a prefix of the object
name and must be spelled in lowercase hex.

In tmp-objdir.c:is_loose_object_shard(), however, it is still matched
with isxdigit(name[0]) && isxdigit(name[1]), which would probably need
to use hexval(..., HEX_KIND_OID) instead.

> diff --git a/notes.c b/notes.c
> index 99b8b15d81..7e9e3eb2d2 100644
> --- a/notes.c
> +++ b/notes.c
> @@ -443,7 +443,7 @@ static void load_subtree(struct notes_tree *t, struct leaf_node *subtree,

Extending the pre-context with what this patch did not touch, we have this.

		if (path_len == 2 * (hashsz - prefix_len)) {
			/* This is potentially the remainder of the SHA-1 */

			if (!S_ISREG(entry.mode))
				/* notes must be blobs */
				goto handle_non_note;

			if (hex_to_bytes(object_oid.hash + prefix_len, entry.path,
					 hashsz - prefix_len, HEX_KIND_MIXED))
				goto handle_non_note; /* entry.path is not a SHA1 */

			memset(object_oid.hash + hashsz, 0, GIT_MAX_RAWSZ - hashsz);

			type = PTR_TYPE_NOTE;
		} else if (path_len == 2) {
			/* This is potentially an internal node */
			size_t len = prefix_len;

			if (!S_ISDIR(entry.mode))
				/* internal nodes must be trees */
>  				goto handle_non_note;
>  
>  			if (hex_to_bytes(object_oid.hash + len++, entry.path, 1,
> -					 HEX_KIND_MIXED))
> +					 HEX_KIND_OID))
>  				goto handle_non_note; /* entry.path is not a SHA1 */
>  
>  			/*

The first part (possibly the remainder of an object name) notices that
it now has a string that is potentially a full object name in hex, and
after rejecting a tree entry that is not a blob, it tries to convert
with _MIXED mode, but isn't it wrong?  The point of this call to
hex_to_bytes() is to let it notice when we are seeing a confusing
non-note entry in the notes tree and avoid mistaking it for a note.  A
proper note entry in the new world order MUST be recording the object
name in lowercase hex, so parsing with _MIXED would not catch hex in the
wrong case.

In builtin/index-pack.c:repack_local_links(), the hex_to_bytes() call
added in [PATCH 3/7] is still HEX_KIND_MIXED.

	while (strbuf_getline_lf(&line, out) != EOF) {
		unsigned char binary[GIT_MAX_RAWSZ];
		if (line.len != the_hash_algo->hexsz ||
		    !hex_to_bytes(binary, line.buf, line.len, HEX_KIND_MIXED))
			die(_("index-pack: Expecting full hex object ID lines only from pack-objects."));


As seen in the die() message, this is cleary parsing object name, so
shouldn't this step change _MIXED to _OID here?
