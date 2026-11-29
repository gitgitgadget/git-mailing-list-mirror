Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795917064;
	b=3H+bU9HZ9w7hquAZvXDesTphsI84z8y4hLwnnhQKHGpNeUlM7GwgDvQ0wHVAwPy7zDrG
	 4ylERarroSASsSnz3hd89NvCUN/PhS4BF/isViPYCXGOn0vrgQFKBGlk2qqfTE9PrP6+D
	 ODNqAbpGwsZzQCjM23UBsFO2ZDzMCKF9zXcz8mGV/ChQQvyQJeQu19i573jExSN3S8TXN
	 TSX1VuICO6Vy0xWArlAO1l4XzVwMTx038wF5UeLcGPBrVP1DbSL6vTcXj4pkK00ri5fUV
	 +BZDGd/EUIQBHrhq+vKthYtlgGI+SAXDhoGjCUGFuZ+GpVfN7sO5ba6/lZ42inFg4Qw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795917064;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=uJ6ghuDuMpr6jURxDpKNr6yEGq2pgA/7rFtQkr6+dEc=;
	b=UOq3an3/g41HBfM1S/+lX04dk66r7O4EUDmqDUPrp0tFUkxaATHaREqHRu/aoc80JnXo
	 OROWmQ+YXqICVqEUUxVX6Lm5sKAGD2PJJeTa3qofG1WmrqlIsQlZOCd5VmC3wqGC1h8Kg
	 aQ0bEAofe6XkAjoUvymQzY0+r0+kDfLF2MwoNxnMRHNOUkNsLos8ikxQofb4XHK0fx1mH
	 OvYIUB1cODj+ajIVl3/GOE9rzGdqeiHHvrqmfrI6Z5q/jJlGG5Nj+zAgnMwMFJK14iOHZ
	 ZvarEs2+FuTAZCmVzfYdyzbTHC5i1vkNxUNulMaJAYEDv3jF40Aqa7VYFQWt49UGBXg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=BlxtnnBw;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=O1nwqjE8;
	arc=none smtp.remote-ip=103.168.172.157
Received: from fhigh-a6-smtp.messagingengine.com (fhigh-a6-smtp.messagingengine.com [103.168.172.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B39BD606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 01:51:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B39BD606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=BlxtnnBw;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=O1nwqjE8
Received: from phl-compute-03.internal (phl-compute-03.internal [10.202.2.43])
	by mailfhigh.phl.internal (Postfix) with ESMTP id C9ABE14002A6
	for <git@vger.kernel.org>; Sat, 28 Nov 2026 20:51:02 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-03.internal (MEProxy); Sat, 28 Nov 2026 20:51:02 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795917062; x=1796003462; bh=uJ6ghuDuMp
	r6jURxDpKNr6yEGq2pgA/7rFtQkr6+dEc=; b=BlxtnnBwGc0cxSzEBGpr1TDJh9
	BRq7soFSSVxXtUyl5BQ/eDuS16k3cHmf6aBiZLb0K7Pr2EjRAItg4LsFMm+u5+J4
	/RIp5oXeCH+xlB7ACwQQZtwqfGUT3290Q0SwbYlo9937Wgy4wcu+Wi0jTTZ09gVI
	1f3geNB1GB1D6kTZrFAvjxGq97095fl0eck7etvL/CuRdlbEWkiqWjb8jt9AmkEk
	8EGfGsBxY/nVZafcgjd5cw+iWnlBMgeVxJFM3JH9aS+2wV4/D/lnc0koWtfe0h2j
	uxfl99HkxKse2/AROzhRLWhDzcw09jCv+T/uD9fUaiBQ0HzSLnHalM/BdAgw==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795917062; x=1796003462; bh=uJ6ghuDuMpr6jURxDpKNr6yEGq2pgA/7rFt
	Qkr6+dEc=; b=O1nwqjE88mV4DpxnUCeE35wdJqGYH9Wr+M6UgR4er92rSHLzePs
	Nv5VDKShpWc6bBn7ClmsVt0tGcWCVVWQ4sYMLfFuQf50VdgYJYA7BBbUlBNl0p5Z
	ufhGJxCWVZa7u2gk3tKsRjA5Sy5NF1GAHRmPwyRHxf/VG4TBCa3T87geie2Fc12S
	FGxCovo60t+zeF0oHrwF3sPga3UZKYx1zqGSRdkd2ghDA35pwmq2sLCm92cOEjY8
	i9jCC94u5qR9JcQv5ZfENr4VGMiv0O+VcFbo0c78I43n4Ockd1MIcP9bHJFZFmXq
	ErEf8ijhu+D/9ZxTKyhnUwMa/EbjBnHZIOg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795917062; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:etzp5ZedU9YX3rV7p6bb09h2ntgYC/ug3G82lVRnBSWiwPd
	2nTWo0C+3lWtNcVHudZN4G1loFJwVxSD5EqT5fbDBwquOb98XIVoNMbav15Qkgbi
	y5yUDT1Ua+xG9gx/aOvoAXk4KHxnnldgVUpSpt6fUTy/U5kRHhnOdItcjVuFBC/N
	Gdt6v90kpGlvXoZBtdPgGIchjIvsBlwaePK9veB2aylHRPiObV11y/sX3aOHEbvK
	MahvOsJ0YnSrnWcrBvwK8EZ+5Q0H8FmROWUWhWIOxgBvIcDldROUd90EYPN7J2Jt
	gu+UVL0jtRKfMaPRCPpvw8wrzlEdICrLXEKI8AA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:a8kvhoOTdPGE/uvZANe5sFy0l7hMR1pzRmbcz6ElSkc=:Pg8NUIUSYToolXPX5a3goJ6vkAUcPUqSosFoIWFgJAc=;
X-ME-Sender: <xms:BoULaw20uriW8ZNmGx60s8xpDjdevpNIw_ZbPLmPQXickfHZ0zIA8Q>
    <xme:BoULayEYbQpC3g7WeqSs04UL1P7FCS9vjOsWQrMzIOM7y7WlOU0abjO7vJUItiNak
    Pc0wPs41V3oaG-uZ3QcZkwE3qqB35Zou6ja8joRCiH1p3rVfhQPhw>
X-ME-Received: <xmr:BoULa975dr7IlLF6WKvlgJ7zef6gHcIiQosZ8TzRdK4Jk3qYElFuI7ipIdRIpjNxuu1ldlD-56yBOfS1snrkO7Ix5iEFNMJkliJWt0c>
X-ME-Proxy-Cause: dmFkZTGYdKfgUHrwTn1yAjSkdN+uKSYWM7af3knkSmX/LnNjb3MV3dNpf2pbbuDxOSPxnK
    /RkJUPWi7bN2NjyqfPQVslQQ5qYx1M8VM1VrehOJwK4Q0owv4STRvut5NKtI3awyD0Q3ww
    a2KJbVwZR2QGB8UhrNQ7GnYAQradFmXUtL4S6mQHMJm9YJg/LFVjLp/U7Pk6cLQU/R9QCn
    oDYjrI5SEEzYJYRu3G0NRf7HFusu4PuNlR8E4S32batm22wZqSbxhZF2O1C9MnOd2bi6cn
    bMF5vlHbflG7adLNUlqxo8nYiQBEbJmXVpwomNfTIwgAyeq30/sUHfbpFckhkODvqFf6Kq
    OcjW3DD9tpWxvZq+PLrXpCK77TUdsCY4xpAXFkY3k+E8yUGPwFq2ayPcnS7d0uSi1bBSSD
    WWjlLJeF6b7mbkkCDxtThkbIUlZkObLGVZg7WfwvI/EAQ4AvTSgHx5m92wQhXS5IDCj7J4
    EA6rjCmczS1Tjnc3vB1Ku/VBZTAi1YLyWYiQyix5pZtX57GIO093faN6BYsAn+5a0chFfL
    xXrUfSkoiYcH66saPlsJfx1cicWRkFmK+YsGGHrhvDOC4fI34ar8dL8+OlGICNku64bg2A
    TzB0Or5U8z++AKeSReJ1ukeY2At4oTo5EKgwnepxSbswzHhah0iKu6hLRy3Q
X-ME-Proxy: <xmx:BoULa4vl7bKy5JJatQffnM8-9C7W1m5-O-lmlUHNrYFRXBC_wMVdiw>
    <xmx:BoULa-7T6r5-owiFQHiSpC_1r0Q9le8vG8ytIQ_LGTiFSv6f90LquA>
    <xmx:BoULazVeYlb6Yk6wHyJecjn-BKS-pE18S_4TbvW3_TQzAuR8FaxxtQ>
    <xmx:BoULaw_OTH_t3QhdGmDLy5wV42TFDgQZJ8Mn_1blwzBBgPpalZNDkQ>
    <xmx:BoULa19II0qqO7HpP2kK6pMVzPYhJNbunDqMt39-ESM3xh16GPBqf2Ib>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 28 Nov 2026 20:51:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Erik Cervin-Edin <erik@cervined.in>
Cc: git@vger.kernel.org,  phillip.wood123@gmail.com
Subject: Re: [PATCH v5 2/3] commit: allow -m/-F for all --fixup variants
In-Reply-To: <051b659965fb31ee7c074d0cd31719fdf2027701.1795867565.git.erik@cervined.in>
	(Erik Cervin-Edin's message of "Sat, 28 Nov 2026 13:14:00 +0100")
References: <cover.1795562078.git.erik@cervined.in>
	<cover.1795867565.git.erik@cervined.in>
	<051b659965fb31ee7c074d0cd31719fdf2027701.1795867565.git.erik@cervined.in>
Date: Sat, 28 Nov 2026 17:51:01 -0800
Message-ID: <xmqqik1gs8vu.fsf@gitster.g>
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

Erik Cervin-Edin <erik@cervined.in> writes:

> Allow -m and -F to supply the message body for all --fixup variants,
> mirroring the flow of a regular commit.  With --fixup=amend/reword the
> given message replaces the one that would otherwise be copied from the
> target commit.  Options -c and -C are handled in the next commit.

The preliminary move in [1/3] made this step a quite plesant read.

> diff --git a/builtin/commit.c b/builtin/commit.c
> index 698823d4fa..e0fac284bc 100644
> --- a/builtin/commit.c
> +++ b/builtin/commit.c
> @@ -793,8 +793,6 @@ static int prepare_to_commit(const char *index_file, const char *prefix,
>  		repo_format_commit_message(the_repository, c, fmt, &sb,
>  					   &ctx);
>  		free(fmt);
> -		if (have_option_m && !strcmp(fixup_prefix, "amend"))
> -			die(_("options '%s' and '%s:%s' cannot be used together"), "-m", "--fixup", fixup_message);
>  	} else if (squash_message) {
>  		/*
>  		 * Insert the proper subject line before other commit
> @@ -1331,9 +1329,8 @@ static int parse_and_validate_options(int argc, const char *argv[],
>  	}
>  	if (fixup_message && squash_message)
>  		die(_("options '%s' and '%s' cannot be used together"), "--squash", "--fixup");
> -	die_for_incompatible_opt4(!!use_message, "-C",
> +	die_for_incompatible_opt3(!!use_message, "-C",
>  				  !!edit_message, "-c",
> -				  !!logfile, "-F",
>  				  !!fixup_message, "--fixup");
>  	die_for_incompatible_opt4(have_option_m, "-m",
>  				  !!edit_message, "-c",

Covering all the possible interactions that can conflict and validating
that coverage is tricky.  I tried to walk through the code flow but I am
not convinced myself, so let me think aloud.

Because logfile and have_option_m still clear use_editor early in
parse_and_validate_options() and free template_file, neither
commit.template nor an unintended editor session can interfere, while an
explicit -e/--edit still overrides use_editor via edit_flag as it does
for regular commits.  For --fixup=amend: and --fixup=reword:,
cmd_commit() checks message_is_empty() past commit_subject_length()
whenever the message starts with "amend! ", so an empty -m or -F body
still aborts unless --allow-empty-message is passed.

> @@ -526,8 +555,7 @@ test_expect_success 'invalid message options when using --fixup' '
>  	git add foo &&
>  	test_must_fail git commit --fixup HEAD~1 --squash HEAD~2 &&
>  	test_must_fail git commit --fixup HEAD~1 -C HEAD~2 &&
> -	test_must_fail git commit --fixup HEAD~1 -c HEAD~2 &&
> -	test_must_fail git commit --fixup HEAD~1 -F log
> +	test_must_fail git commit --fixup HEAD~1 -c HEAD~2
>  '

We lost "-F log" check, so the 'echo' before the precontext of this hunk
that sets up the contents of the log file can and should be removed,
too.
