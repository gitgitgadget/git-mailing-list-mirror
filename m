Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.145
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796947601;
	b=MDecGfdIiDo2n+RvoAVZDEkQbv1/qj+qzyo26nxcosxRlJbb6AHD45WXGjgOIAMwI1z0
	 mQrmnm/lk1NEcTiEipZNiNo41fMS6JebH3nTGPIm02FUsSto7IwajnBWRDUUR4r1ULtQ1
	 9DWIxzq9uAd8I+Cw2hhm8sLRwe2dF5kZNfTmWrMJmDQuTuF3xEW1zpek4Cbhqijai4GEX
	 KKllaPrvpWHpoVEPP9fdaQYLnCdBWugUqBIO8zzj3YZrD3dQGvtP+k6vOXETFW1tkFy1Z
	 pXPmO17+mm52OPu+BJIPnwKkIvmH7nxRqp15H2bldoF4Cil8+OJTdy7IVTZ18KxYglA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796947601;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=fkZKZWeCkneHlQ6qhvHXikwdqNfNzSrEuQw8IvSX7IE=;
	b=tg24105BSvFHUunt/wN5GeCQFilJhA2DCjKT7JovQzUpbDGrvgvYTG9PhmzFXidCltrQ
	 /CmblvIIBORnjBOc4FURXThrXPNsI92w1wUjsA+aAhlYjMCUvFBzqy4Nrp8Zrk6HRrQjv
	 ypD/ow6GlLNYhBqsJH2jlVdLQMG+lD5WZk1wayIbYPgrvm3hrZbS/yqbUH2kcppOrs5tW
	 BsBFeOjYe6R8p7Ckj0B8B/Hh0rjpWyudm5h1zMFJUtV/bM0M4AZUlmOJGRpQ7iR2zQW5U
	 Shuc2D7SHrFEuemaxTp9xJy/13+sg6QzYfNbUgGwQyPng8vtNWSfXNpZN/0PmsPyXfg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sclTlaEX;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OD3Y9Ap7;
	arc=none smtp.remote-ip=103.168.172.145
Received: from fout-a2-smtp.messagingengine.com (fout-a2-smtp.messagingengine.com [103.168.172.145])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73E92606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 00:06:40 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73E92606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=sclTlaEX;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OD3Y9Ap7
Received: from phl-compute-05.internal (phl-compute-05.internal [10.202.2.45])
	by mailfout.phl.internal (Postfix) with ESMTP id 9D84EEC02FE
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 19:06:39 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-05.internal (MEProxy); Thu, 10 Dec 2026 19:06:39 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796947599; x=1797033999; bh=fkZKZWeCkn
	eHlQ6qhvHXikwdqNfNzSrEuQw8IvSX7IE=; b=sclTlaEXav+9RZerAwHhOv31a0
	dpZCCZg79sGHM1NK3NOm44yE2eKbgK5weXU4mz2TlrjTCPeqYxjk6UTeyj/kXjld
	ZPYYpJUS+3LW9Lh5LXOLRTsKSWc5XHVKBqbHCkbol8KVoQ7Ni92IR+tt5xptMosp
	8hyvI88fhexWwLyuLRALrwprsH8dOJnvesL86jbBrKaL7B3412HzPs6GHFZvY5ri
	nQoOZAQ4i5gbTVS8Hi6okeNmIBHYcKVMAJnQo6NEcYyfgWaxEymmwbZjhJL06t6Y
	jfbjqCQ5KNHgInr1jQwYeG5lxbMvSXI3s0eSlwxjz8amSiS2OCVHbmBakgIw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796947599; x=1797033999; bh=fkZKZWeCkneHlQ6qhvHXikwdqNfNzSrEuQw
	8IvSX7IE=; b=OD3Y9Ap7VfVJbBwXVPpTyNq1KgerToRhxCacX/Ul+KeijJTSNe4
	t5x6jcB7ZIHyOK017xOntweEHYkw0Zjxqu3RmT6CVZiJPV8riCWgp0bGlX5ubB3Y
	F9LmRK1GxjpYYEj8QX18LzHX62TTVoWyEt+cO45K8xYrXi1ULAJzW9VJs6NGmTlS
	6l46C7is6F4ho8/aBvAb6x3mXczEW7He0xqgVO/+EmjuHVRV6/zoaeKYrjUb/EF5
	B418HSfX/A19jvleVz7jsgr6YsR5IF3l7Nn2rEb1GvsJ0dMRsSGn4hrbEOGRipR6
	EghhA5qTpNQwiftVWJjCLp8F52X6U5g7+bg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796947599; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YIDRLe3OJTJvbemEk3Ne+pMC3ogQlDMYBLHVYv8dWbVzxy6
	zceZJePfnKStg3b7cNWoikAqV4i37I9MVbyXjrrYJgfw7twMDpFNvoEX/GgNnsYL
	cWDYuzk6uD/WXE6NPZKyfd0HLee2/v3qVeugO7yrkWi5dkDIhaVLc+4BpEc3D76W
	FntqASOrZOehLTn4GV4IW8e2kAOotOiy/3PKnEOlthssa5cubC48/gB37L3IXIda
	FW2nGaLipKnJRVsktCfgD0Ck5emPWQ6uSJ7a3FGrvRBotk+I2DZRC7RMuy0qG0Gq
	HIpwZNJ6e86nyOfwYrYq+2Q3zT0ok9oGbTW5yuw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:ZyPE9tpvfG0Q9mOkZOIZOTenqfHh4Rfxfvb/nEBGsxI=:ykhCnGoj4aug+X2SVfX24kQ86kx762h2Guro7iSB+eU=;
X-ME-Sender: <xms:jj4ba8tWeM0eeWInQIVMVvBDFAldPj4-RPc7yY9q4nN9_jhYTLI3nA>
    <xme:jj4ba6-A_CwuSIeG6Ir6olxK-DJtIyOKjBHJmAQH4MwOnMusHyBJprrqVX3R_IKL7
    kuEYmngyTjI_ck4SA9hdm1GFrPPAulMqacK_Et2U3pxBnAy4JK-D5c>
X-ME-Received: <xmr:jj4ba33BiZuTOaHCVZwxjJkR7N0-6ocuKmUFejYpIwZzWAtZIEvl8IPmDhzEjJLPRHr9NDLQQDuEQ8H9qhWf_RaV6TvuHP3aNN7W>
X-ME-Proxy-Cause: dmFkZTFJiEGyx6/uxgASSKrpR1azYPVqW8gDRxJPJ0w1Gi53DCG93Gh0Tu9ambZv0+ytAB
    viUzkq8SjRQUVtsig6MXL9lVHN3mt3Pd7swf4qMtcZrz/MZ7YJ9OMjT1oyfB6J/y5vEw1d
    aEdLkEfKJUcMNQq221bwDQbRAm152CzkhN/lEAja10UwUkniP+QYq48w6DQv0UleBJxRSl
    zGAmhP7PH07I3yXv5XCJOBxz+QiOLHGtscp6W4t2LQ+0dbrlhhs8n7I52oh6Yfv6FfDyNh
    Sw24eXAAm54LyJwplC7JWjQ26DGWxi1ya/z6h1lhYYXwMT+FPII/V1Bn9dDCULjN9itFC0
    5AoC9c2E5LlU7wilPGe9hrwOzNmRD2DKIYZ/QeJwCq2oHL7yFqYC5PLCe+7DUw7jNbxGWY
    oO3ZgP/GCy9VSVKBa2V8Va5iVk5X0s7CYlCrcWL24KfYRrZqIvTQbd7VI+S/Tc242whJpq
    Ra65XbAajpcOsaptDK1smSDrIDfbSaFmsSW+zuJLiTr4OUX/rY09F42q/wzPXxB4GQWIiN
    CoBa/xqw3YrJlN7T7BbLFAd2v0FHOJBnbAA1EQAI2OtiigzeuzD5trkeOW40a3g2LJDdeU
    BStmE98vRbZuJcPRXPCfvjJLQ/M4StPoAAm5DgJmmJp7FFyycvHR8pVpRhYA
X-ME-Proxy: <xmx:jj4ba_AJtsblKQ4av9OBmJZRr-YA9a2rsB1H-JoA0PNkvSwCLMFjQQ>
    <xmx:jj4bazcj6ccO-CaPaxm4erzcUv-BivdTtjyhz6RhSOAC_b8DAZaITQ>
    <xmx:jj4ba86pDLRZ7T3BYkqXsYAYBmsOmIjBgpVJ9OHIOi8_-Y9uytHD_g>
    <xmx:jj4ba2W7noCrAGaOmNdpLb8WuyN3QmhyZeuTHc_SLTicaixgnTcWPw>
    <xmx:jz4baz7Ly7Ol0l3vVOspgKKGFtxTt8D5zR6hywZCO-U4DRzx1LQaYl-A>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 19:06:38 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Wonseok Oh via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Wonseok Oh <wonseok_oh@korea.ac.kr>,  Wonseok Oh
 <marinelay7@gmail.com>
Subject: Re: [PATCH v3] fast-import: die on EOF after an inline M command
In-Reply-To: <pull.2323.v3.git.1796876271262.gitgitgadget@gmail.com> (Wonseok
	Oh via GitGitGadget's message of "Thu, 10 Dec 2026 04:17:51 +0000")
References: <pull.2323.git.1795246845186.gitgitgadget@gmail.com>
	<pull.2323.v3.git.1796876271262.gitgitgadget@gmail.com>
Date: Fri, 11 Dec 2026 09:06:37 +0900
Message-ID: <xmqq4ickistu.fsf@gitster.g>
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

"Wonseok Oh via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Wonseok Oh <marinelay7@gmail.com>
>
> After "M <mode> inline <path>", fast-import expects a "data" command
> with the file contents. If the input ends before that, file_change_m()
> exits its read loop without setting 'oid' and still adds the path to
> the tree. The path then points to whatever 'oid' holds, such as stack
> garbage or the blob of an earlier inline "M", and fast-import exits 0.
>
> This started with 7ffde293f2 (fast-import: only allow cat-blob requests
> where it makes sense, 2019-02-20), which turned the single read before
> the "data" command into a loop so that "cat-blob" could come first.
> Before that commit, fast-import called read_next_command() and then
> parse_and_store_blob() without checking for EOF, and parse_data() died
> on the missing "data" command.

This explains the origin and the user-visible failure clearly.  It
always is a great way to describe what the end-user can observe when you
explain your bugfix.

In file_change_m(), oid is an uninitialized automatic variable on the
stack, and parse_new_commit() invokes file_change_m() repeatedly in its
file-change loop, so a second inline "M" cut off at EOF can indeed pick
up the blob OID left on the stack by an earlier call.

> Restore that behavior by not exiting the loop on EOF. Now that
> strbuf_getwholeline() clears the buffer on EOF, command_buf is empty
> after the input ends. An empty buffer does not match "cat-blob", so we
> fall through to parse_data(), which dies with "expected 'data n'
> command" as before. That is why the loop can ignore what
> read_next_command() returns.
>
> Signed-off-by: Wonseok Oh <marinelay7@gmail.com>
> ---

>  builtin/fast-import.c  |  3 ++-
>  t/t9300-fast-import.sh | 34 ++++++++++++++++++++++++++++++++++
>  2 files changed, 36 insertions(+), 1 deletion(-)
>
> diff --git a/builtin/fast-import.c b/builtin/fast-import.c
> index ab5d2a2344..2b271222e1 100644
> --- a/builtin/fast-import.c
> +++ b/builtin/fast-import.c
> @@ -2456,8 +2456,9 @@ static void file_change_m(struct fast_import_state *state,
>  		if (S_ISDIR(mode))
>  			die(_("directories cannot be specified 'inline': %s"),
>  				command_buf.buf);
> -		while (read_next_command(state) != EOF) {
> +		for (;;) {
>  			const char *v;
> +			read_next_command(state);
>  			if (skip_prefix(command_buf.buf, "cat-blob ", &v))
>  				parse_cat_blob(state, v);
>  			else {

It always makes us feel uneasy to see an I/O API call that ignores its
return value.  The read_next_command() call in the void context is safe
because?  Let me follow the code flow and think aloud why it is safe.

To reach file_change_m(), parse_new_commit() must have matched "M " at
the start of command_buf, which means stdin_eof in read_next_command()
must still be zero (if strbuf_getline_lf() had already hit EOF earlier,
strbuf_getwholeline() would have cleared command_buf).

Inside the loop, read_next_command() skips any comment lines and reads
the next command into command_buf.  If that line is "cat-blob ",
parse_cat_blob() writes the requested object through cat_blob() without
modifying command_buf, unread_command_buf, or stdin, so stdin_eof
remains zero for the next iteration.

When input ends, strbuf_getwholeline() resets command_buf to empty even
if the previous line (such as an unterminated "cat-blob") had no
trailing newline and already left feof(stdin) set.  With command_buf
empty, skip_prefix() does not match "cat-blob ", so control falls
through to parse_and_store_blob() and then parse_data(), which dies with
"expected 'data n' command, found: ".  That also matches the sibling
inline branch in note_change_n() and all other parse_data() callers.

OK.  So the posted patch, in the newer world order where a failing
strbuf_getwholeline() clears the given buffer before returning, looks
good.

Thanks.
