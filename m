Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841086;
	b=JFxJz2V2f5apxYvhvki6ReeC7/GiH+8zS7aPxrLf3FzGRhGSgAajB+h9KUgu7XlWI73q
	 erlgziMLeljUiUkFjjAsNU0Ervz09kS+Fe8rdK+1GihxMMkT7v4zlKq59dpKKWJgu6Dks
	 ptqtcH1/MYe5DG7EhFv4LcRpH8SINd5tCD3YS4BrpTO3mCY/O4/D4lzMOHVCAaCiJw2LP
	 LFUk/ZsSllOR/I8zc11dq6toJj4p1b4jr/hWiPPFkzXo3U7qcy8CIGkwhyHkhPfz/WmGU
	 +fj4UxRugDUhk8JiHWUW9IRGN1z007zY8wz9hZZ6MP6fugDMGzBsw5jha3LctSaPnmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841086;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=D629OYXfRv0jAx6MV/wLyq8Qs7NsSjgRov0iy6Hkpis=;
	b=Vt1mY1FqBZoZJRmoUBs9sG9cAF6MduyKz4kuPOUX3TDYz4H8RkOFfU6Y4ww3SaewSEFW
	 /k0Fh03BDo/tjoNgm5G35HKFa9k8gxqPohyaArPqe8n+wIt0x4aicGmLnEMoqso/eYB10
	 Ybd4cn7y/TYfkZxg/VurQWj6fAnO800X56og51AG9uUZwfh/B8fdXSymrZJ827Cu81KhR
	 LDPeXwVYYI3GLWbqic7/buzmIFWcsbJQ0hiSqW4dMO9wiU4flIzESviIKH4d1jAcNJSJk
	 eHoDRxJxmGbuZukClsl3old6ZN6qwKVD24aXZko8mG+WJBqgSP1DuYj9btY1+XnwKlg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=smCGBcnB;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mipdD75i;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 1107A606A31A
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:18:05 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 1107A606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=smCGBcnB;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=mipdD75i
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 5339BEC04BF
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:18:05 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 03:18:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797841085; x=1797927485; bh=D629OYXfRv
	0jAx6MV/wLyq8Qs7NsSjgRov0iy6Hkpis=; b=smCGBcnBCBiSQHKk1blk148udd
	BdpLvKx73xM5iM1LWHQ1pHyk4IjtmrmTVSgTTcwe6+jL1hIQ6GWePe4HGMPyGgDr
	P4ZJry0crbvEgiWaGs/xIaUrPWFZRDXexjVtYdttzOE4/CQ2D3kMw5bMIdSGnQTY
	/kUpS9HszNHEZtlKRJBGNcLGw2YqJXYwbOofLwhowROeWy/PYdS+SpAHWFK+s/nu
	+70977zj7v86hoNohG9dqFV7OIgoKqCzHeZBWDhkveobmuvlOIKZP3uxYWJa5ki+
	zJloD+U97PygpssqAnJ6T8UI6j8TCL543yKqicsFt0vORuIUuro0dUIh+nOw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797841085; x=1797927485; bh=D629OYXfRv0jAx6MV/wLyq8Qs7NsSjgRov0
	iy6Hkpis=; b=mipdD75iVa7T9ePBgRTGlDZsrQB18IARq/TgBLXk2Vnpi9mf1mM
	gr3lArMHEZUOXnO4BgJOO0HxBc8G5kNS6V2DWkEm5I/fhBk52NlHmOQGY+mFO34+
	gtGK5bOQlsD3vZ9wTvTVLbTIL6mJ22sywOrdWC6cAF7KB/3pAl+3xHRuUE012MBi
	R9w0t06XsxUFm7bqZmW3NNAWb6GvQEa4vtLAZVEC+b60VuE19vvHljAq/7t0Lwi+
	GpSVcdI7bEja8iXNnZf+hSHKX22QiYAwEJrFogX83WqIwz0WLTpudL7CjpkqbNWp
	kNED3Q1GO9qI7sGpKKkyq2pJj+R7rb2kbag==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797841085; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:ZOHbc9nQsJRvETGOhasl87cflr/BNHNs3aiE+R9A3eub1IV
	jYI3/P7KC6N7lSoYtPI4ElW6etJfFrV8qeiQPuPlsWyq14uP6zg7bn2mGzhyKCMt
	aJOdDgHTLYVJDd2ZbBbVR5832sEEgv3CPsXpkogKeDAeLZB/ZB5S2/wdK40JQrvU
	OaRJJGrwlajlBy+XBMwJyUwax+zp3VSs8WlYZIKRY5+r45FOoIspNUU+j2XUoTZo
	6S74SzHZwYE/Hh0fppbwIWCEwQ6x0empneycnIskp+i5GmFnYlIMtC4lzcurFBvf
	6XathL/6I8OZapVJdwrLNytLdervRFoelEEokhw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:Xtvvk0qT9gUohYdR8ruuHBfdsIIVxisS3fimPhQzj3M=:0jc7L4JXXl4JkC5wf/ev73aOZp2GgYya4wIX04lsLGg=;
X-ME-Sender: <xms:veAoa6HSqy-JOVsIpDYtc93EXf2rwhhr9Dkx2L5R6kTR-8-5559w9Q>
    <xme:veAoayM7_pAFglaX9BhnS54QJ0dy4hY3REV-M7WLTbYrjxNguiRMROyDgBheKLGBJ
    64b7gpt_YehBz5SIRdtU6IVQwc0K8WaZS4Gi6Nts5BkHHb1YMLfzAc>
X-ME-Received: <xmr:veAoa8cyt6ZKzCDrbX3nVkGWOm5Us5j6YsQYgaT0_hRGszwmV79K-kGsqJI5qgwqnaiC99FgRz6eJaQdwGVN_WzA3PDYx-ma2g>
X-ME-Proxy-Cause: dmFkZTF3pAldOSbY1+MkSsk22KkZ81+AM6m2OsmUtf56zfoYdsLLj/GKkBnCUbHrUaWCWy
    Y9VDW1oyKlKb/wNmFgXCISM9wSbKdJY6/Xn/wjH8vJjk6Yrperh1JPg5m0IljpqAfcstqz
    WthCVcH3L452j9u6fj1NjAzi4OB9zOWMg7Qcrg7qMEVhmiW+dbeY0FYS7ZDkKXzgyXWSGh
    EMyK8Cv0JrIOQizJzdAF574LW4GGYAUdYKmG0tohOUhliuN1swLVZTYaRUQ0/bnhk3L9Wm
    3MU53AQ6SPe6Sj9jRUcoASuFVBr22fm7y5ehOZEOww+/Z4WPorBxbWRjvJnAaeodLEtvPx
    K997nSRSR4FGZzECe83G5WqlUkfOSw7Mdgz6VgUF3BhmfGuyIltFAtUXKlDBJdqHVHQELQ
    vvgI7cTblIua3kP7c20odW5bQpzlz1o54zGJ3FdUFyysBFMybZMkSAwrK00jDjzojaZItj
    k9Hzes3GtKAQkmc33tuBC7+StqkaD1v77IcMZKX1IcXwFyTltHI4VqQZ1NA+mIOa4HqRVO
    K7YpW3cwQ2sHdKIKgyeB9lnuBns3zO/yUaHuytfW6n1TD+wtixDKJs0k/fS/wtQAl052dW
    2fzRyGjnG4+FA4nzRKcUfzXjZFMezYsn219qO1v6dy56v+Y9dOQ7wjjqrgRg
X-ME-Proxy: <xmx:veAoa_uStHqr_pOO5ftFAkbDJxvwg2o_t2vpgCqQmG2FGoZJxNMnJQ>
    <xmx:veAoa9nTadnfpV_NeVNlCPfRakWss5RG5DJeI3ql5dktBzVZyw_L8A>
    <xmx:veAoaxyDbCQjp4btmlwBA1O2ZiUtbhxzoJLf-2ygpTTRFG5UGuM2jw>
    <xmx:veAoa_NCCHwV5VO_TcYYcs2p7X1GKS9N0i0OEbwQuoUjDgFHrvc-cg>
    <xmx:veAoa8LJIwH0LDfYxh9qUknn91etrESarzseJOEIOZZBGZ7zcNH-Wa4a>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:18:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v2 2/4] config: add git_config_remove_section_in_mem()
In-Reply-To: <13051ed48acd257bbce6f2286f07581a61b30bdd.1797355022.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Tue, 15 Dec 2026
	17:17:00 +0000")
References: <pull.2365.git.1797243932.gitgitgadget@gmail.com>
	<pull.2365.v2.git.1797355022.gitgitgadget@gmail.com>
	<13051ed48acd257bbce6f2286f07581a61b30bdd.1797355022.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 17:18:03 +0900
Message-ID: <xmqqv74ndp38.fsf@gitster.g>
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

"Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com> writes:

> +/*
> + * Remove every occurrence of the section `old_name` from the config
> + * held in the `buf`/`len` memory buffer and write the result to `out`.

The implementation appends to 'out' via strbuf_add() rather than calling
strbuf_reset(out) first.  Saying "append the result to 'out'" (or
resetting 'out' at the start) would match what the code does.

> + * The input is left untouched, and is not modified otherwise: lines
> + * outside of the removed sections are copied verbatim, including
> + * comments and formatting.
> + *
> + * `old_name` follows the same rules as the name arguments of
> + * repo_config_rename_section() and friends.
> + *
> + * Returns the number of sections that were removed, or a negative
> + * value on error.
> + */
> +int git_config_remove_section_in_mem(const char *old_name,
> +				     const char *buf, size_t len,
> +				     struct strbuf *out)
> +{
> +	const char *pos = buf, *end = buf + len;

If a caller passes buf = NULL with len = 0, computing buf + len is
technically undefined in C, so an early check on !len after validating
old_name is needed.

> +	struct strbuf line = STRBUF_INIT;
> +	int ret = 0;
> +	int remove = 0;
> +
> +	if (!section_name_is_ok(old_name))
> +		return error(_("invalid section name: %s"), old_name);
> +
> +	while (pos < end) {
> +		const char *nl = memchr(pos, '\n', end - pos);
> +		size_t content_len = nl ? (size_t)(nl - pos) : (size_t)(end - pos);
> +		size_t line_len = content_len + (nl ? 1 : 0);
> +
> +		strbuf_reset(&line);
> +		strbuf_add(&line, pos, content_len);
> +
> +		if (line.len) {
> +			size_t i = 0;
> +			while (i < line.len && isspace((unsigned char)line.buf[i]))
> +				i++;
> +			if (line.buf[i] == '[') {
> +				if (section_name_match(line.buf + i, old_name)) {
> +					remove = 1;
> +					ret++;
> +					pos += line_len;
> +					continue;
> +				}
> +				remove = 0;
> +			}
> +		}

Scanning physical lines like this misses two cases that the main config
parser (git_parse_source()) handles.  I vaguely recall complaining about
buggy ad-hoc parsers elsewhere, but is this yet another example of such
a parser?

First, git_parse_source() skips a leading UTF-8 BOM on the first line.
Here, if a buffer starts with a UTF-8 BOM directly followed by
[submodule "sub"], line.buf[0] is not whitespace and not '[', so
git_config_remove_section_in_mem() fails to match that section even
though git_config_from_mem() parsed it.

Second, if a value inside the removed section continues across lines
with a trailing backslash or an open double quote and the continuation
line starts with "[other]", checking line.buf[i] == '[' on each
physical line clears 'remove' early and leaves the tail of that value
behind.  The in-flight dm/config-section-match-continuation topic at

  https://lore.kernel.org/git/20261130162210.3368215-1-dmnk@google.com/

recently introduced update_line_continuation() in config.c to fix this
exact issue in repo_config_copy_or_rename_section_in_file().  Because
this patch copies the old physical-line loop into a separate function,
both topics would merge without conflicts while leaving the new helper
without continuation tracking.

Instead of copying the real configuration parsing logic from the
existing implementation, can we avoid reinventing the parser and instead
refactor the existing logic to handle two different destinations?

A few additional notes on section_name_match(), which this shares with
repo_config_rename_section_in_file() and is not a new regression from
this patch.

 (1) section_name_match() compares section names case-sensitively, so
     [Submodule "sub"] is parsed by git_config_from_mem() as
     submodule.sub yet missed here.

 (2) For a malformed line ending with a trailing backslash inside quotes
     such as "[submodule \"foo\\", section_name_match() advances past
     the backslash onto the NUL terminator and can step one byte past it
     when 'name' also ends there; callers like [PATCH 3/] parse with
     git_config_from_mem() first, though public callers in config.h
     might pass unvalidated buffers.
