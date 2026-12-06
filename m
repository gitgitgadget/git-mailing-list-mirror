Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796598340;
	b=ZjZbcoA1+0CYjFJTnRmP/d3uHoOEMX0WNcncfL2tNLiGjIfvY79jYOiWa7soLUR8CQ3V
	 R2qFWxuagS8iax8+mqLvL+OcwrLSi3NvGszeA4lmpN+wa/VR1eR5/d4q1tqoh1RtjI5DE
	 EhIkeIgEom40Y2dp55mdkqjmosy+CY1/UZbUUznRYx4VkEnx2tXkg9Yc1mQbqmciyQ7w4
	 p7s6xD+LuP21nEJYt8gLVjvIXXij58Gmj+sjJ2qHawHYI4XazN2/9505kFAOguzVUwlYj
	 0QY29QgATvxbTQd6LGqWAnWie5tUKWMwDbJTRy/D+GZA6lEKw/Yj03zgAR5wJVOtGow==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796598340;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=p8l2KiXan3Oc9LdXoyY+VI9NlF6bRN6kcbezDpL6FiM=;
	b=gqLVH9xl435DLufwO42jyycPbnd7ysOpcITNPBl0+xsOaFJOC9APd4D3SwHq8uE1x/q9
	 MV38/IfJOtJ4ZiL7Ys0diD5ihKrjgctFnnOLO+MhM3XdkMX1DtDcoKlXlYdPpQG9ZvPtK
	 JbwXUB2XmcYgeJ2zJwfNb7PMX8XzKeDh5lT+vfx3l1HjrfbdfwR7niPDVzWLfLMSAEgP9
	 tbdQlazqtcahsj+oNNdS2CxMU7eVSgSljZgWCWXedbH5hnNyvLzdUEXQsodsXdxJOBd0s
	 zA24gfLwl4zT2z5hRt9KUnzva4RNKikh7Ou8sKr1bATWvDhfKl+QMVPXoBsxm5bR/Kw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OqQguCuk;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oGwHRYxc;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C61D160A3823
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 23:05:39 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C61D160A3823
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OqQguCuk;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=oGwHRYxc
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 01588EC0364
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 18:05:39 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Sun, 06 Dec 2026 18:05:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796598338; x=1796684738; bh=p8l2KiXan3
	Oc9LdXoyY+VI9NlF6bRN6kcbezDpL6FiM=; b=OqQguCukfg/x3wLMvEZeEF425q
	R7crblsEt1yQY+o7WdTzlFFZty7BxT1tbBtcfkv/zhbrEEagn3aEd5BZAvl5dWHT
	A3iC7qDmc0bXxZ9d36TN0pmeBBUXZE165/Ig1Yyglka9JX1ylw3YYxklXocaF9mu
	6wMU/kvOvOpkrhZ9NJcJmQ07C2sA3N1o7zOJhsNFjnv9ONJgCWhvIglvli5T7OwA
	hQGl6mqrBVNzAaJ2MgkjG5z1WAOlfMcL3auQKq2xtWZUVzec/PABFudaHT/de3zc
	7dqh2Un+GPk/8gZVCkSuDr+TbrcPtOkGNclL5RVWyrGs5dXXM7/H+Yjhf5xg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796598338; x=1796684738; bh=p8l2KiXan3Oc9LdXoyY+VI9NlF6bRN6kcbe
	zDpL6FiM=; b=oGwHRYxc0pEBnbVvcF1Svxsl1q9T/+EEK7YRDE1qEGlZ/kbjFMN
	9P+PqfktjDN9a/qXO74wO1cKzgvc8Z3Qpie/ZwnL8CojWsYO3R6wDPY7YwDEbN4L
	YVH22+eH20Eu6SGRFxHizbYHb7qhl6Y990XUeoaLZJtZT98CausHJmTPc9er2lW2
	CtUVhvZHh/12MCk4YCW8IN1Py/Z5hYy7c86jEtf74CK9V27at9cMJyI8CDWb2qSi
	R/wJkWn4/kKIxoAqvH/ZUblWtdyj8m8ZH5b6PyAQIj2nlpYd+ZcnGeeF6eT5yFV3
	gttN9MKURUstOq8rvt1bwMbfyIVIGuD38Cg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796598338; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:gJAGSZ57qcDcQDuiGFUMqg7F95WOe0hc7MB80cSJkyT08LY
	B12/nRSioDj0hOKNmpJCD+ohaWBRj+Ue32VC5VaLOu6HJEX4ByPVe1pmRf9L7b6o
	fQYpsCKEEhIAyylh3yX20jP3O/HVMfdg+yFH4kVUg95IQeaSwlvAWtnziGiDoi2R
	kS7ihIsY9pSGynwXxjPL5UMST+ka4tE9c2AroSbX9ImjrbUzOB/6YiC9POxHMyeg
	lcivawUeLFFyZ71vpkAUfRRQEj4Xlh/CL9qAf2PdVOHmE8/gYrVcVoOgHs24sX1K
	6XCQrF8v4ozd+n/eNvmy7zU9sjHkIaf8ce+r90w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:L/ds7w0aP2Mbs1hFZsDEtRYvKyC8MswBd3gRziy4rLo=:CRUDnYr+nT8ojKzV2ooPQeCzSmYJnVGd0nuQMYx4ncQ=;
X-ME-Sender: <xms:QuoVa5JyWJoq8p_GulSVmocZdziyP_FkXBKn8yQ-FAUqBXrTqQVHpA>
    <xme:QuoVa2oe0e7f3xVJR873XkMt51uO3E5ErFScBYhuidS1vCwbT_nBisT_ym2WZ8_88
    d5t0hwmhvx9ZCDkfWy7_n1-57U9BcKhoWPE8ykQseb9O4VAgoNPng>
X-ME-Received: <xmr:QuoVaxzsKrub9ZUMe4X-viLqxrr_hnVBMOejFff37ANuZThgwJjnPD0HfR5upeK5cH0JoSeoRIc-A3DmQqPPcVNIDUlRmzeYruen>
X-ME-Proxy-Cause: dmFkZTGj/LqbjboOh6ln9USdp4bf5TsK4GFCZKSPqQQR0DgmzmnK/yCzwYC4axQxOc80ni
    ggsmKH5wRE4Fmw8Lu4p5GgMMWM+Qg+NROhbOEtAsaGWnvlIq/vTtE5By8wCVrIOeStjZVT
    X1LdzjLhuvqw1J0F8g2r4dSxZsu64jKUOcEH3cLOHpZp1483zsPZpXPGDkVpqvRt1U5OIL
    3Hj3D0Huh48zIwwjWrGN0YoaOynnI9xjCgEROQwnZRhOonAXmPim7UWipwb/Jw7TwOeeY8
    5OqsNOqMe4nfltloByn5jeEll9yrCwE7HqIUwriXEayqkie2uTn5/MigCFWdmJRKVfYonA
    RGHEELQXGStZSgQ1qV2/6LLT53bwzljTAVAyi7qEEnGwy8kf7o+9rwkeQ32hfsVqxC1YTu
    LppEGm3fPpgo8knHk3ATGNeLToj3oVyM/QTNkZulLymVwfcSnEzGeD/3o3PiBE6UWHWZ7R
    P2i1aF3E28gSrytnOZIRCZcZE7VwFJV4fLBwH8EJNZzOLKY2KO13bE60NJbmN/P9Dq0aFo
    FgaQRjL+0B2DKuNcoSXJU1N1PvPfcsmOEpGJAXq4FlHI9ze+97+O8W6djAko8Vs+5RTOdK
    GMoCEpKADStT2KW9Eg3vYsATpRk81HB71Bj0t8Uqh4f8vG4vbzgMvaOzOVSQ
X-ME-Proxy: <xmx:QuoVa6MJNDd54hqaYSJMcCxki8D7i8bTlePYRY-SVu9wNSebtQ0TVQ>
    <xmx:QuoVa27UTdRwOHmIn6vNh7vNy-1I6ISsyQ3nKH5tWvkOn2VqPXWGRg>
    <xmx:QuoVazmI14IwvxS5Ws80OCEZ5EnHPC9ev_YoknmDl3P3yGmFSzXgiw>
    <xmx:QuoVa_SQd6XqZ604cUEmz5R0OzeNHVi98N2_xRPOH1ESDwbKkCmXVw>
    <xmx:QuoVa3es6mEli9OPjGugGdMLAFc-pV2u8hXINsUHCBlUPOb_pHeIhc9B>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 18:05:37 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Tanga Joris <tangajoris@gmail.com>
Cc: git@vger.kernel.org,  phillip.wood@dunelm.org.uk,
  siddharthasthana31@gmail.com
Subject: Re: [PATCH] apply: reject a "diff --git" line at the end of the input
In-Reply-To: <20261202021845.184685-1-tangajoris@gmail.com> (Tanga Joris's
	message of "Wed, 2 Dec 2026 05:18:45 +0300")
References: <CAKrRMNp3TZbejSgiJYo81=sgHK=xZzr2bu2jut4Mq5wZbrr+3w@mail.gmail.com>
	<20261202021845.184685-1-tangajoris@gmail.com>
Date: Mon, 07 Dec 2026 08:05:37 +0900
Message-ID: <xmqq5wx6f1ry.fsf@gitster.g>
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

Tanga Joris <tangajoris@gmail.com> writes:

> Check for "diff --git" before that size check, so this line is no
> longer skipped. The size check stays in front of the "--- " and "+++ "
> check, which reads the next line. Only compare lines longer than 11
> bytes, so that memcmp() does not read past the end of a short last
> line.

Checking the length explicitly in find_header() is cleaner than relying
on the SLOP padding added by read_patch_file().  One small detail is
that memcmp("diff --git ", line, 11) reads 11 bytes, so len >= 11 is
already within bounds (a line like "diff --git\n" has length 11 and
fails at the space, while a truncated "diff --git " without a trailing
newline at EOF also has length 11 and would be caught by len >= 11
instead of skipped).  Not something that needs a reroll on its own,
though.

>
> Reported-by: Junio C Hamano <gitster@pobox.com>
> Signed-off-by: Tanga Joris <tangajoris@gmail.com>
> ---
> This applies on top of tj/apply-reject-corrupt-headers. Junio pointed

Very helpful write-up

> diff --git a/apply.c b/apply.c
> index 2a0220fde0..b65a59fafb 100644
> --- a/apply.c
> +++ b/apply.c
> @@ -1655,14 +1655,11 @@ static int find_header(struct apply_state *state,
>  			return -128;
>  		}
>  
> -		if (size < len + 6)
> -			break;
> -
>  		/*
>  		 * Git patch? It might not have a real patch, just a rename
>  		 * or mode change, so we handle that specially
>  		 */
> -		if (!memcmp("diff --git ", line, 11)) {
> +		if (len > 11 && !memcmp("diff --git ", line, 11)) {
>  			int linenr = state->linenr;
>  			int git_hdr_len = parse_git_diff_header(&state->root,
>  								state->patch_input_file,

When a trailing "diff --git a/x b/x\n" sits at the end of the input,
parse_git_diff_header() extracts "x" via git_header_name(), sees zero
remaining bytes, and returns the length of that line.

Because git_hdr_len <= len, find_header() now reports an empty "diff
--git" header and returns -128; this is much nicer than breaking out on
size < len + 6, which was what we did earlier.

In apply_patch(), the chunk-reading loop handles that error as follows.

    nr = parse_chunk(state, buf.buf + offset, buf.len - offset, patch);
    if (nr < 0) {
            free_patch(patch);
            if (nr == -128) {
                    res = -128;
                    goto end;
            }
            break;
    }

Because parse_chunk() propagates -128, apply_patch() frees the failing
patch and jumps to 'end:' to release the earlier patches in 'list',
leaving the working tree untouched.  An unquoted "diff --git a/x b/x"
without a trailing newline at EOF is also rejected, as git_header_name()
returns NULL when it finds no newline and parse_git_diff_header() fails
with -128 for lacking filename information.

> @@ -1680,6 +1677,9 @@ static int find_header(struct apply_state *state,
>  			return offset;
>  		}
>  
> +		if (size < len + 6)
> +			break;
> +
>  		/* --- followed by +++ ? */
>  		if (memcmp("--- ", line,  4) || memcmp("+++ ", line + len, 4))
>  			continue;

Earlier in the loop, "if (len < 6) continue;" guarantees 'line' has at
least 6 bytes for memcmp("--- ", line, 4).  Keeping the size < len + 6
check right here guarantees at least 6 bytes remain at line + len for
memcmp("+++ ", line + len, 4).  Good.

> diff --git a/t/t4133-apply-filenames.sh b/t/t4133-apply-filenames.sh
> index 953749734b..43d67f2108 100755
> --- a/t/t4133-apply-filenames.sh
> +++ b/t/t4133-apply-filenames.sh
> @@ -164,6 +164,30 @@ test_expect_success 'reject a "diff --git" line followed by another' '
>  	test_cmp expect g
>  '
>  
> +test_expect_success 'reject a "diff --git" line at the end of the patch' '
> +	test_when_finished "rm -f g" &&
> +	echo 1 >g &&
> +	cat >end_of_patch.diff <<-\EOF &&
> +...
> +	diff --git a/x b/x
> +	EOF
> +	reject_empty_git_header end_of_patch.diff 8 &&
> +	test_must_fail git apply end_of_patch.diff &&
> +	echo 1 >expect &&
> +	test_cmp expect g
> +'

To verify both the diagnostic and that earlier patches do not get
applied, the first test runs reject_empty_git_header (checking line 8
with "git apply --check") and then runs "git apply" on 'end_of_patch.diff'
to confirm 'g' stays unchanged.

> +test_expect_success 'reject a patch with only a "diff --git" line' '
> +	echo "diff --git a/x b/x" >only_header.diff &&
> +	reject_empty_git_header only_header.diff 1
> +'

And this one covers a standalone "diff --git a/x b/x" input.

Looking good.

