Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.157
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796601906;
	b=CpXopg9Z0KQ0pOAxmfBrRTpiljEyPMU2DFmA62eFA9M2uPv9+T3ckucTbFXD9ql98bov
	 UsHplJtACDsjwQvA4+AiDGvhAaNEwni/VSI7whJgmvh11ctWa0bBJwEdUd6wq3kiHjt8n
	 qDh+1uV2McmxwQGqOD5vQ2o2WdBtZfdqUdr6roVvlgKPEGsW3o3GAg3UxKSngCl9wxHaN
	 fj3ZCDSCml3np+nbU6lR+Xr/iv5GBRYqc/H58hLFBAaEo7slzRGuh4zHRMdAm5DL5/faS
	 TvYQZTpBEoc+BcTvVA/p3Gxnx2UZbqNK+KKblOuE4zvL2XtVA7FETtmR/i8KX1udmDw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796601906;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=UhbVDYvwFkvrh/7cHKcWbapq6mA+HIHNklt9xSdz/Q8=;
	b=rSVMK/FiJieQYNKYrHRhnWqbtuxnVNQgyNB5hMnivQbcRKpK63hDc+oJMfIsq4gKciLt
	 jYLzQ7EPup15s4br7b72CTWTWKkV1c7BmIK4DlUZg/N3kb1BLWmFd8d2JgXFCJtbIrGVz
	 4lO4BD3iWuAdEFn0gwWgDnSnV5P6/wFEIlijSKyWDifWwKItSYw5DPs+H4p0ZLpBUNaty
	 6t/SHTEL8dPgf/+NM590FuzsyZcLOd3sGsM0KdwxIxV6CCPQO5B8unlLTTfwub85sYiuk
	 TBFiJiO1dnOSiaDrQYHJdOwQVtw59lcaIDxtyo+pCb3AmdA3LFGl8cEhZxhql4+X+mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ie72m7HT;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bzNoJ9wP;
	arc=none smtp.remote-ip=202.12.124.157
Received: from fhigh-b6-smtp.messagingengine.com (fhigh-b6-smtp.messagingengine.com [202.12.124.157])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3C01D606A31F
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 00:05:06 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3C01D606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=ie72m7HT;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=bzNoJ9wP
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 8D4A37A027C
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 19:05:05 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-02.internal (MEProxy); Sun, 06 Dec 2026 19:05:05 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796601905; x=1796688305; bh=UhbVDYvwFk
	vrh/7cHKcWbapq6mA+HIHNklt9xSdz/Q8=; b=ie72m7HTyNOEgIojkovhLJ0xB6
	x10y92EA7IurHthiCdqIuWu8DNGQFyB/XSAi70TvpIsLjMGI07bmA3m4nHeQLllk
	98BjhwQVBVs47NyjnONib7Y0DCovOp/UNl8NYG4gGPX7kvWzslQ4r1B7K0c6V/qD
	A268KFlaJXcvReeX/2mlHoVqHr3k6pp3g/Ix8HoCC65q6ZimUAAKpAwTEN5jJ9Y5
	3NYJuici5edgewM+Mh3GjzpeLLMswGN854f+w+BfXSYtuJmZD6N6rPE6Qfs/dH0a
	GjkSauP0QM5mI21DXf6macBTzlYHkSBsdF3CBZno4R1pnCv72ulU5n0FYk7Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796601905; x=1796688305; bh=UhbVDYvwFkvrh/7cHKcWbapq6mA+HIHNklt
	9xSdz/Q8=; b=bzNoJ9wPReni2YDiObaxP/ZAzsuFDN7GAbf3e1d0s6sdUS6Tcor
	NeUaeF6EApORb+9Ca5LL4BEMVfmpy36f7WjlFdxVHDcBK7Vk+u9dKsLaa8FFzLn2
	MSXwxenps8BOD6BFbEzDSo9jPyzkDMD0md4+aDO1dKFMF9bdaERTZ00MzeZ7K12V
	ZmsPn+jcveTxda4vvoLTrvHTkbM6TbHiMQLGiWbCPazp7vaYId+15YFhiP3oHCVn
	DJbycDLBrpAfhwnjeR21K0BF5T9aT2J2p02nENYMKNkkv/dK9NIbbRQre6kJ/xCo
	7v8YgWe/JdCR0Tc00Sy52R55/htEf/H7n5A==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796601905; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KDQz787dccumJBgjKFLUH0LyV830qlGl7nQe0Dt2Nhk2SDd
	nDvvO+5DdTQf03hroldx/f1Boc8S8LuAMxdyy56gbh7uFO6IrFrHZuJ/MgDUFC6A
	3CLIHKNifrY4F6a8UL0C3MAHRGxr4wlKqrOcTBE1+y7IzFwIc9H0kqJCsYuJ2rYz
	JQArE8+kQRFYgRqPwC8jJbQFIpxuK4e0jFkKcp3HOVWEPmQsd5yrgGbFWUXXwlNw
	KNqtl4C/7zYhYQ7VYOvpixPANg6r0VtJHBTy5Mk3qnIV9l7joYCr9Ot9aRH/eAlC
	CTODUjTX7XIK73Sffam0eB3INnPyzj9tDERZacw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:S7Ps2M/l2jKb3Rgq2AaJ+kA9ZziobC3/bYUuCfkLcrs=:biR3AM/Gls+eT90E/L7nneB6peCXkDuJNGC76bV4mzw=;
X-ME-Sender: <xms:MfgVaz9Qp1hiB2S8DOX-ImLOzD0dOxVJVCK_T2enMx9HB5JIM2N2Zg>
    <xme:MfgVa2mrlsjjMl8iUEomh6-sObtuZ1irpV4lKhrbj824TiuhRfwzAAP3b8Gr6gPXe
    1hZ7eHodzGEsB2mdd9Iwhhkn-wy_uwxZUWRBBrvERW-Hge90RGW3ac>
X-ME-Received: <xmr:MfgVa5XkBXzVWCmbrPYm5IdskXjL4OQggrA7lGrmvRg74_S4PRJqE9Hi1AEsnJER5lM74RjLAx8A3FerO7NQUfFfpg5zHWduWfQK>
X-ME-Proxy-Cause: dmFkZTEsBGCD/YId07PEkGWZ7ppjNE34UiuT7QKus2CxLSy/gwECMGXsR8Q/8ujzv1RFTE
    XI1LlykhVsb62Czhb/2pxVi93gRmwrpJOsDClZtixDNzawDvgUGF6hLO0p/YM224pQt39j
    xCycUrQw1iKMa1mPoZ/lcur4ZhD7vjICv2l2W8onCMqHf594EK2TAC2iIat/zN9mvliaCN
    s4W9bMhm/5lw8ztM2Sqw9VHEIIDs/RLPNm/rTgoMl6kELk3vjc2urR6GNApLr2GVAeAHAc
    yaKboPhhsVxShLGKa+D7dBBLH0LTfb6c4ZMQDPhKZdw8L1GUWh4/qno/3+X61L1haHMFJY
    8E7k3oUMm35682LIcEC6kbwyilgWpKY8vhxAXzOt7BrG8S3IQmojSS6uqGMfmh2qlQKWrQ
    YYIHiyHu9BXBGBQD2n5l8n2Xbk1tMWEbU8QI7E6KRd8PhBz+nOYXH6dMTlwEqP0zHodznz
    gaFyI7BHMfN5bmpeSukWKjbkiB248A7TeLX9Ww7G9OfDu1IjzK9vzDfretQlw8xzW3XKoW
    oTPCyOZfu9XCKr5DPoYhuHyBjwuDbAxBPXZ8iVfC3DFiBlgwP7j5PGtF12696md1UtG9JZ
    z+MGSFCOcvkNoePbE+vbLNbew7+VSrcUMqKoHLqRuEAte5+83ZrPNSfjEKGA
X-ME-Proxy: <xmx:MfgVa7Fb3Y6bU5tT_k_T6JDc3TqztVCgPCOnw-hhmHNKNL7qxbNc3Q>
    <xmx:MfgVa1fN4u7fk4hLC0VNJ73MAbF5ZC-cfQVOvwmtwIsJ-4ExnSysug>
    <xmx:MfgVa8LxPT0_lfQXNyPkyEPH4TR0TT5XDn9VmoWNaJGaI09VSk88tQ>
    <xmx:MfgVa6GDpSvg9Ztg4fcy_8cYqPoulq_TRxpNXFNBV_EYoxEWYF1M6A>
    <xmx:MfgVa42B_9Z2IgNJq6Co-bXsgYqEFy4hQSvzADwLgdKXYsEsrN8Y0LAb>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 6 Dec 2026 19:05:04 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Nahid Hasan via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Nahid Hasan
 <nahidhasan141400@gmail.com>
Subject: Re: [PATCH v3] push: shell-quote names in suggested push commands
In-Reply-To: <pull.2336.v3.git.1796399103262.gitgitgadget@gmail.com> (Nahid
	Hasan via GitGitGadget's message of "Fri, 04 Dec 2026 15:45:03 +0000")
References: <pull.2336.git.1795686173178.gitgitgadget@gmail.com>
	<pull.2336.v3.git.1796399103262.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 09:05:01 +0900
Message-ID: <xmqqik16arbm.fsf@gitster.g>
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

"Nahid Hasan via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: MD Nahid Hasan Sagor <nahidhasan141400@gmail.com>
>
> Branch and remote names in Git may contain shell metacharacters such
> as '&', ';', and '$'. When 'git push' fails and prints a suggested
> command to copy and paste, those names are formatted without shell
> quoting. Copying that suggestion into a POSIX shell splits the line;
> for example:
>
>     git push --set-upstream origin feat-&-test
>
> backgrounds 'git push --set-upstream origin feat-' and tries to run
> '-test' as a separate command.
>
> Format the remote, branch, and ref names in the suggested 'git push'
> commands in 'builtin/push.c' with 'sq_quote_buf_pretty()' so names
> that need quoting are wrapped in single quotes while plain names stay
> bare. A 'HEAD:<dst>' refspec is quoted as one shell word, and the
> detached-HEAD hint in 'setup_default_push_refspecs()' quotes the remote
> name as well.

The updated commit message reads cleanly and explains both the
shell-splitting problem and the quoting design.

>  builtin/push.c           | 45 +++++++++++++++++++++++++++++++++-------
>  t/t5523-push-upstream.sh |  8 +++++++
>  t/t5528-push-default.sh  | 17 +++++++++++++++
>  t/t5529-push-errors.sh   |  7 +++++++
>  4 files changed, 69 insertions(+), 8 deletions(-)
>
> diff --git a/builtin/push.c b/builtin/push.c
> @@ -173,18 +177,23 @@ static NORETURN void die_push_simple(struct branch *branch,
> ...
> +
> +	/* Quote for copy-paste into a POSIX shell. */
> +	strbuf_addf(&refspec, "HEAD:%s", short_upstream);
> +	sq_quote_buf_pretty(&quoted_remote, remote->name);
> +	sq_quote_buf_pretty(&quoted_refspec, refspec.buf);

Keeping the separate refspec buffer is the right call.  In quote.c,
sq_quote_buf_pretty() only delegates to sq_quote_buf() when quoting is
needed, and otherwise falls back to appending directly:

    for (p = src; *p; p++) {
            if (!isalnum(*p) && !strchr(ok_punct, *p)) {
                    sq_quote_buf(dst, src);
                    return;
            }
    }
    strbuf_addstr(dst, src);

Because ':' is in ok_punct[], a plain refspec such as "HEAD:main" takes
the strbuf_addstr() path, which would duplicate the string into
"HEAD:mainHEAD:main" if src and dst shared the same buffer.  Using a
distinct refspec buffer avoids that trap while keeping plain refspecs
bare and quoting metacharacter refspecs as one shell word such as
"'HEAD:upstream&name'".

>  	die(_("The upstream branch of your current branch does not match\n"
>  	      "the name of your current branch.  To push to the upstream branch\n"
>  	      "on the remote, use\n"
>  	      "\n"
> -	      "    git push %s HEAD:%s\n"
> +	      "    git push %s %s\n"
>  	      "\n"
>  	      "To push to the branch of the same name on the remote, use\n"
>  	      "\n"
>  	      "    git push %s HEAD\n"
>  	      "%s%s"),

Omitting strbuf_release() before die() is also fine because die() does
not return.  Good.

> @@ -211,14 +223,20 @@ static const char *get_upstream_ref(int flags, struct branch *branch, const char
>  					   "upstream, see 'push.autoSetupRemote' "
>  					   "in 'git help config'.\n");
>  		}
> +		/*
> +		 * The prose keeps the raw branch name. Only the
> +		 * copy-pasteable command is shell-quoted.
> +		 */
> +		sq_quote_buf_pretty(&quoted_remote, remote_name);
> +		sq_quote_buf_pretty(&quoted_branch, branch->name);
>
>  		die(_("The current branch %s has no upstream branch.\n"
>  		    "To push the current branch and set the remote as upstream, use\n"
>  		    "\n"
>  		    "    git push --set-upstream %s %s\n"
>  		    "%s"),
>  		    branch->name,
> -		    remote_name,
> -		    branch->name,
> +		    quoted_remote.buf,
> +		    quoted_branch.buf,
>  		    advice_autosetup_maybe);
>  	}

get_upstream_ref() is only called from setup_default_push_refspecs()
after checking branch is non-NULL, and make_branch() populates the
'.name' member.  Leaving raw branch->name in the prose while quoting
quoting remote_name and branch->name in the command matches the intent
well.

> @@ -249,8 +267,12 @@ static void setup_default_push_refspecs(int *flags, struct remote *remote)
>  	}
>  
>  	branch = branch_get(NULL);
> -	if (!branch)
> -		die(_(message_detached_head_die), remote->name);
> +	if (!branch) {
> +		struct strbuf quoted_remote = STRBUF_INIT;
> +
> +		sq_quote_buf_pretty(&quoted_remote, remote->name);
> +		die(_(message_detached_head_die), quoted_remote.buf);
> +	}
>  
>  	dst = branch->refname;
>  	same_remote = !strcmp(remote->name, remote_for_branch(branch, NULL));

When branch_get(NULL) returns NULL on a detached HEAD, remote->name may
be either a configured remote nickname or a direct URL or path passed
via pushremote_get().  Because ':' and '/' are both in ok_punct[],
ordinary remote names and URLs remain uncluttered while remotes or URLs
containing shell metacharacters are properly quoted.

> @@ -680,11 +704,16 @@ static void die_if_repo_looks_like_ref(const char *repo)
>  		return;
>  	}
>  
> +	sq_quote_buf_pretty(&quoted_remote, name.buf);
> +	sq_quote_buf_pretty(&quoted_ref, slash + 1);
> +
>  	code = die_message(_("'%s' is not a valid push target"), repo);
>  	advise_if_enabled(ADVICE_PUSH_REPO_LOOKS_LIKE_REF,
>  			  _("Did you mean to use: git push %s %s?"),
> -			  name.buf, slash + 1);
> +			  quoted_remote.buf, quoted_ref.buf);
>  	strbuf_release(&name);
> +	strbuf_release(&quoted_remote);
> +	strbuf_release(&quoted_ref);
>  	exit(code);
>  }

Here die_if_repo_looks_like_ref() formats the error and advice before
calling exit(), and properly releases both new buffers alongside name.
Slashed branch names without metacharacters such as "feature/x" stay
bare because '/' is in ok_punct[], while remotes and refs with shell
metacharacters are quoted.

Together with the earlier functions, this covers all four suggested "git
push" commands in builtin/push.c that interpolate remote, branch, or ref
names.  The new tests in t5523, t5528, and the trimmed test in t5529
exercise all four paths concisely.  Looks good to me.

Thanks.
