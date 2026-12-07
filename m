Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796612609;
	b=V1nv0KbXUE5+F97SypwmmMNhJvMa6lTmzBjE+sKn6RwIPxCDIVR1pzkiXe9lu/k1IPS4
	 siPOxz26lR38ECsSiizXHRwv55N2pj3J+1yngh525S4hTBZoUSFD39aNlisFYC0fB2mC7
	 Pt4/4xsE2Z0BFFQOnIBZjFV1rR2aTwPvm+b1m/EhHFMgK/k+ghOw4rn3NaPBadl/KnrYl
	 or/NlNPMyOrY5vaIQWFOVDAz3i1c4Lp3O2cFg5KViNhzx4ZEAlCy3Z9PFAndvIRVnL2W+
	 Y3xGIaOzYZenXY0mCs2RQy6yp/SBiNIDGT1ojcTCRHl57TQmnaGjtjd3UTU+2wdJLig==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796612609;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=mXib3DYEjEESXmc+JLbId5Q456xNlMBLmNO7VrU5eP4=;
	b=o1BEEwD/CMAKnu6m14kTNp1U/4Z6ccWWJQP+VmwVy9XLtk7ZUfzTQu1Vtc/nN/qH6DyX
	 GCNPN0w6IOcVsn5y0Yv+FSber/9OgTR+GjL/c9sip+cvWMob2pMnNR+RU3zztTzNM906o
	 LW5qwQhdsVD//GazNfPJ3rYB019DUoYM28c328g5wURHp+bnVaXlnR+tJJ6MwdPITQ6g8
	 wUVqagZP74ULD4XBoEMf0F6AcaDAXt58RYQs8U7uqAWMjki7Ww/IN8p0Qw0plK2jPh8VA
	 Obz4tfVJ1O98rfXKF9XpQCjnk4yVtnWLhI5XT9MaWdILe2NluL1LUUZ42G8Z3OBXHEg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Tn4FOLjz;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1ATeV1Qf;
	arc=none smtp.remote-ip=202.12.124.158
Received: from fhigh-b7-smtp.messagingengine.com (fhigh-b7-smtp.messagingengine.com [202.12.124.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 57B55606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 03:03:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 57B55606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=Tn4FOLjz;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=1ATeV1Qf
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id A9EE87A0209
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 22:03:28 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Sun, 06 Dec 2026 22:03:28 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796612608; x=1796699008; bh=mXib3DYEjE
	ESXmc+JLbId5Q456xNlMBLmNO7VrU5eP4=; b=Tn4FOLjz+MymZydDtRtLviSS71
	/KiG873gWHmQtDAsW9VV81+QSNgqTcLKY1pXTtjMWdRv0InmQD5LD7jB6bIdmbOu
	k6JX/8d/pYlznRiiRtMbtsdghXDA7CjdTh47HIzKX91RTwW77qYz7mes81k/o1ow
	Li8ZiRIeLF85ZioeHnMyDLM1WzgI6M6bCcsvoA9eo/SXoQewiaih3AVaOHNoqhW7
	wgsJiy3A0NpH4hBhehyPJDOuSD/po7Bo4RfE65KWGZf8DJ06FBO0ZniRH3vyfI++
	N1bty+ouxJETvnPYS8GUMLNMTqeIWFP7peN2MRlUiNecBvOwxsDR2pIs2kgg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796612608; x=1796699008; bh=mXib3DYEjEESXmc+JLbId5Q456xNlMBLmNO
	7VrU5eP4=; b=1ATeV1QfpYDiGr+GgXXu/jSYv9Vl8YgWmw9Z8NrzIH6ND5jlUqy
	QAwSbN/ZN2YRkM6onOV4M13ksq7wQhOAK2r/kEG8QR86xiHbNvjxs81MrmTby+Ry
	dM8Au3NIDpwaAO42kmLklobmaH2Xxd+J8VyiarOCZdZ2dLZ/bb1CmzVmOTlqG9IU
	AXOnA5aUpbFPS0//QGobp19qShjNk9OJtEoTPTdDSftOhLplckAom8SUNyhJkmJx
	tFVO3mzMhc8iHyLEJ6fUX2VAEQWNYrcehnYOZfZr+ET8nkCz7BsMjZ54+jCwQ8jJ
	98vJ2LNq8Db2WFj5FE2E9TWRJff1/JVNAlw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796612608; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:CIm0sciSeh4tK1aOu1lD/Y6hpNGodHJsLTxA2B0vjhoP1VY
	EiBvmbeMTWJfgVeLGFWEXPI+Mx9jxZzmuqdwdMzJKFji87v9B+6D0W9ZRvMlugNT
	12LOF/l5v6g1TtKSKpYba3rVZsWhwR17XHnmVUwnnV//FQMtYigFaBZSRiD8PhyT
	8MREhrteoZB/GIVZjpao5VJWMd55T1xAznxXaQcgn+2KOE/Gcxxh8hueUZdC1nvc
	mk2PtWRwgHumCvBSnrY62+93A7YcwkRrp6Peec7frQZJursSeGUSezr82SQDKLga
	X55Sq3TImE5P0zsqQBYh4St/r2z/QHqfMI4ARnQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:jgOO3jOu1+q9mb9LxXBLZ5+LGRHSzyI0vUujGOm2340=:ox3McB7BWvt3rrqdR1TFwIEBNUf5oDAQUJ6Syy1OwiE=;
X-ME-Sender: <xms:ACIWawyU_iPgYqyYFUdNHCLGGsEv6k4cYJARe1L0zd5iOKFMBRmyTA>
    <xme:ACIWa7SRplJZpjq0yYUjhxPuN1OeZyUCvGDDqWIwLN35QvCmPWKpIbXXGwuspQyyv
    0ceDa2kiCEKeZvmqwIrSweLYvB_O9kWgAe9DsbeUlRFZ0rKPVDPKgY>
X-ME-Received: <xmr:ACIWa3XPra8rt9fB-xVUqCrVBSqZx1rf-kTMQdrUx21f52rI-kExeOtDLJI3-Qt7NeUvvC-RNJ8SGgJcPl3guSG5GQ1fascT4Fzi>
X-ME-Proxy-Cause: dmFkZTGwakj0F1T/886sO53xSJDFAF4n5+3jd0+xpqm7/4vItxdXqC0ACyra50hvc3lSoj
    mcjgFsi8vYkHQKeIVkdFnR2Yl+gCBdAT+y3KuEtfPy7fF5p9CcSrXh95LrRa621+EUQ8ph
    pzCnsKum9mD0hp10dfx9BAiHNU5qPdzMvRWAdloMFIHaEkpg4dQVpRp21OZ+Bv6vFUY9EC
    M80lsnMqLdOTGNWhCZx8s0Rv/+YeIczfQZrF5yp/dFR0T+GngZRowPQAq8VJTCuspyMGUv
    0paXXRjmLHYvPf7LaYjZNkF4a6bkGK4xBOT3xWdPiK2oUhFIysBF4JMz9T9JE7vuz25eaO
    Xq+92OvyBBBJc47J/1FZC2oo1ue8DXunYu6Z467ZebEtI0U7BFPaQpHaSC2I/4L78OzHRi
    UEvMuLm7nR1naoJUjQQXwUao7xvyNVNks61Ta2FZa5E6p8Pgjd0tQc0TS5XLB2ZoF+NhGj
    wqfkmbRbtSF5KA0SU/8CvmAIFQoTsh18AQDVt8GizO2MMZoLYzdQuE0YCyYdq9DlzewFuz
    5DUZmQk2pdl/MoQCNAXrOhLSiidJSh3IuUuG61aAjzQ9rV8sjFuXkJgaPzv2xDFiRL1/G+
    Ix1yqaD7uT2dDyAgtuDn37EV8SPIju4CoDa+PrwyKPGvPmXvzjaVw4zpKGzg
X-ME-Proxy: <xmx:ACIWa9aAYIRwyOOoShNqtopOxq8TjNJKgg-gkE76hwyy1zkhZUSkIQ>
    <xmx:ACIWa91UYBeRuiALLtNMTrZKb8vodGVxCH7KQIFPZWyD743kFkEMUg>
    <xmx:ACIWa_j9lLA6owDMs9P9wJ3kB3o_66jrHWtNhIHrIRkKNDNSOywKuQ>
    <xmx:ACIWaxYGKMRvMgQ1msdoKc35UICqBc7euuHwPqKQV_Ws4NV_SFeukQ>
    <xmx:ACIWa-35Tf1YVWKXs5RlwRJmgw_LdFIjaBHrhdsSdP304Bei0tQfa_X7>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 22:03:27 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH 1/2] submodule deinit: handle regexp metacharacters in
 names
In-Reply-To: <005c3d4428442e930935341e246d971f0f7883a3.1795989773.git.gitgitgadget@gmail.com>
	(Yoichi NAKAYAMA via GitGitGadget's message of "Sun, 29 Nov 2026
	22:02:52 +0000")
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<005c3d4428442e930935341e246d971f0f7883a3.1795989773.git.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 12:03:26 +0900
Message-ID: <xmqqjyllaj29.fsf@gitster.g>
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

"Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
>
> 'git submodule deinit' internally calls 'git config --get-regexp' to
> determine whether the configuration section for the submodule should
> be removed. Since the submodule name is included directly in the
> regular expression, names containing regexp metacharacters may cause
> the `submodule.<name>` section to remain in the configuration after
> 'git submodule deinit'.

This fixes a real bug, and not embedding sub->name into a regexp
also prevents unintended matches when sub->name contains '.' or
matches a trailing portion of another subsection name.  With "git
config --get-regexp 'submodule.%s\.'", a sub->name that is 'foo' may
match '[submodule "foo.bar"] var = val'.

> diff --git a/builtin/submodule--helper.c b/builtin/submodule--helper.c
> ...
> @@ -1649,11 +1651,29 @@ static void deinit_submodule(const char *path, const char *prefix,
>  		      displaypath);
>  
>  	cp_config.git_cmd = 1;
> -	strvec_pushl(&cp_config.args, "config", "--get-regexp", NULL);
> -	strvec_pushf(&cp_config.args, "submodule.%s\\.", sub->name);
> +	strvec_pushl(&cp_config.args, "config", "get", "--all", "--show-names",
> +		     "--name-only", "-z", "--regexp", "submodule\\.", NULL);

Unanchored "submodule\\." also matches keys that merely contain that
substring later in the name (for instance "xsubmodule.bar"), which
parse_config_key() then skips.  Anchoring it as "^submodule\\."
would avoid collecting unrelated keys.

>  	/* remove the .git/config entries (unless the user already did it) */
> -	if (!capture_command(&cp_config, &sb_config, 0) && sb_config.len) {
> +	if (capture_command(&cp_config, &sb_config, 0) || !sb_config.len)
> +		goto cleanup;
> +
> +	names = strbuf_split_buf(sb_config.buf, sb_config.len - 1, '\0', 0);

We do not need to deal with an empty list, so we reject the case
where sb_config.len is 0.

The contents of sb_config.buf is the output from "git config get -z
--name-only".  The command ends each of the items in the output with
NUL.  By splitting with NUL, and excluding the NUL at the end of the
last item by passing sb_config.len - 1, we avoid creating a trailing
empty entry.

Good.

> +	for (ptr = names; *ptr; ptr++) {
> +		const char *subsection, *key;
> +		size_t subsection_len;
> +
> +		if (!parse_config_key((*ptr)->buf, "submodule",
> +				      &subsection, &subsection_len, &key) &&
> +		    subsection_len == strlen(sub->name) &&
> +		    !strncmp(subsection, sub->name, subsection_len)) {
> +			found = true;
> +			break;
> +		}

For a two-part variable without a subsection (such as
"submodule.fetchJobs"), parse_config_key() returns 0 with subsection
set to NULL and subsection_len set to 0.  The above is not wrong
per se, but it probably is more common to check that a subsection
exists immediately after parse_config_key() returns success, i.e.,

	if (!parse_config_key((*ptr)->buf, "submodule",
			      &subsection, &subsection_len, &key) &&
		subsection &&
		subsection_len == strlen(sub->name) &&
		...

> diff --git a/t/t7400-submodule-basic.sh b/t/t7400-submodule-basic.sh
> index 345c257829..2b3aff4cb1 100755
> --- a/t/t7400-submodule-basic.sh
> +++ b/t/t7400-submodule-basic.sh
> @@ -1283,6 +1283,22 @@ test_expect_success 'submodule deinit absorbs .git directory if .git is a direct
>  	test -z "$(git config --get-regexp "submodule\.example\.")"
>  '
>  
> +test_expect_success 'deinit with regexp metacharacters in submodule name' '
> +	test_when_finished "rm -rf submodule-name-with-metachar" &&
> +	git init submodule-name-with-metachar &&
> +	(
> +		cd submodule-name-with-metachar &&
> +		git submodule add --name "(" "$submodurl" paren &&
> +		git submodule add --name "[" "$submodurl" bra &&
> +		git submodule add --name "^" "$submodurl" hat &&
> +		git submodule add --name "$" "$submodurl" dollar &&
> +		git commit -m "add submodules" &&
> +		git submodule deinit --all &&
> +		(git config --get-regexp "submodule\." || true) >config &&

Isn't the exit status of 'git config' a bit more tightly and
usefully defined?  I am wondering if

		test_expect_code 1 git config --get-regexp ...

would be more precise.  We want to make sure it dies a specific kind
of death, not that just any non-zero exit is welcome, right?

> +		test_must_be_empty config
> +	)
> +'
