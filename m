Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.144
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797841690;
	b=nmXILGTnIvq+mtYnhjvJ+W9/UlhD1Z1+1zVmh225mSAFs9hg8bm3sPStyubRJzVKl1MJ
	 3BMwDbFpr8WdMwojUPrlVQLv2jG8BT+tkQgJ45mr1ZyNDtnBmkh3lRBtZbxcvVo0Qsv1v
	 hsaaud0JtHIAZZoFQhTnmXuvKE8qQ0nVIRcISUhyTpz34t8zDjukb05bN+9US7eNdc0y2
	 sSRYJw1G1Gj5PvyCd34oQ7qkwtfv8ZGw8e//ZtdZIdmljNceVu+oI8rjORd+HJobZCSCA
	 DNBC/zWypx/H0LLmICQWjK5sEpjWgWBUwx8xkcOEEp7TexPkL8GGkRaviWbdwt7MUQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797841690;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=yPIig9iIuhaupSb/8LkVTsHYDLR9J/g42fouymJWWbY=;
	b=fTfoA49EDcXhA9cykZ6qQrfzCMz0z1rCHtBqe4Ox/u3/Ey472SXzn+9fnoHaAkEwaBuK
	 JU7pGNz2+D06DbDGQbr1ZTRn+OvwfL7e5HMCL3QGWrVaS0pGtDciD0hyZQqiZjpe3bWLE
	 f4cc7PsiCF5a1leI9/7Bbg6fWf0GdyW847rRBfYZo+WNMwWo0lNb1rDwZnjI+fVsL9So9
	 ZjEkJLEkz1muhsWBvBQfOB5It8i/2jlC0Iy+juRz84Zvxk5qGfQDpMy3qoZ3xsSZPr/4e
	 xdSQeHZ1qmGwTa16gdHUzqNOvlhXluCIkkV3n0xt7sLmu3cPv4oqa83GG60+3IXSEzg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RNJRdjru;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KQ28+mgw;
	arc=none smtp.remote-ip=103.168.172.144
Received: from fout-a1-smtp.messagingengine.com (fout-a1-smtp.messagingengine.com [103.168.172.144])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0278C606A33D
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 08:28:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0278C606A33D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=RNJRdjru;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=KQ28+mgw
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 2E7A8EC04CF
	for <git@vger.kernel.org>; Mon, 21 Dec 2026 03:28:09 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-01.internal (MEProxy); Mon, 21 Dec 2026 03:28:09 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797841689; x=1797928089; bh=yPIig9iIuh
	aupSb/8LkVTsHYDLR9J/g42fouymJWWbY=; b=RNJRdjrubA7KvwHbjtacjeZzts
	6/g8B6SPzWcFyZ93Pv/lV2HqAKlVw2FO61EvzppFYIVYM+qLiZ6LFZKXKRC7oS6f
	747/54uhCBoQW+o18VBcHtOt7BxJJqNHJi1Yg0EojAQCYCsTdam8mbsUSg1Z6pDo
	8zBV8BjqWWhG+iv4FPlZ9bc3vzCs90APpVs+RkXCZsPNqcoUYJZ284NzOuVHVqgc
	FcgAkuHaLp0qd2wTWJk/RvlgKP8KJ8Ib8kcMSXc7OWMLd/gHGS4XL9Q2tkis447a
	QtUOlCDTk8D5vBjMNkBsAreDxE5UiswbleINGjsU8vIZX9QiInRjxIVIk+CA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797841689; x=1797928089; bh=yPIig9iIuhaupSb/8LkVTsHYDLR9J/g42fo
	uymJWWbY=; b=KQ28+mgwSy4txflrrnR0bF8iZueaLt1rGYOJrRoWR8ZiOjF8YD4
	v3xvSLWWh+q5QeST4+ALKSdO0CHO6p1uMGxaeK7NMhh430J+mjcdZaMiGYg+f+no
	FSMCGGx6YcLo8dsuiFN0GQdUCxyVA1BpV9dsIXWAIHZWx5b4vRgOW8qCGGcB0th9
	iMMswrvapWn7dxjFdwxJhT7UQhg5YtDhEWRZEcImE8Eq5xZUCvili1G5eh1YYnDK
	aKaFvbDMllkGskI66YJLOywBO5lUMsJuIphTGgcbkXhY1sE6ZMVy5RNvvqS/00Kx
	OJ7104VR8/DFGBN3uAYJn40ZpWxqSSsV4Mg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797841689; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:Gn+o45GDCwN53s3nTsjUtAYNdKE5LK0IQSotUHomknBLa+L
	cXJ6EXnHqbpJ9H0KWrp4b9doPCThrYmLdrDBU+VDsQz1XfbF8aKSvjVB0IUI4R5V
	ettdrFgI6NxXB0JAWsVlwo4r62sdn8MTM+rmGIhZz/fPTbk8SMxdtWB7RI9Rri08
	KTcQbssQrEAUNcS5VOGjNfG8b2sl5pdwNVZc5CyREs/O+sSe2DSNrLVfN98TYlT5
	5keV2qjw/Ao6WrvlBcfmvtiRW8RBvS9/kGKoizEkzCvRK5ZX8cYiKPQBcC0GcLEY
	YXfobOc/tVakO3Fanwph02JZ+GBXTGubbnOGAag==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:P1IJGufLsrRbh71p+xjIdSNCkG2MlosxLj4t6u7UFag=:tcw6RrLWa1ZBLalnwQf+uP18Lg0Hizp3SMbvHQjV08E=;
X-ME-Sender: <xms:GeMoa23VZjUPYyIA063sL4K9pDZTV9WVx-nHHvd9x1o1i3xkemdNMQ>
    <xme:GeMoa_-zMYJWuL7AcyiPiMxN4yS5Hz5YBzaIKQUka7YcvHeSZA_OfKJV7IMVFjWSx
    Wl5DcafdphnqC3EdGIFOgEIHsr_UiK0Da-M_flx8zbq5G_4cpmzU0I>
X-ME-Received: <xmr:GeMoa3NQB8tQKwKg4nm2eDVD3wOAWXbKMA7pL0m31vCfJ5vb8AHSpjzoM_Dt0WTsOuaCV7QbY27oqqCvBhtB7LPUrj6geUck4g>
X-ME-Proxy-Cause: dmFkZTGliqaMoP+S7xZ+E2IEV+KGaUPtfiz0yx/AVw4cp+XEH8QOP19iA4SoyZi/CNpB+v
    VVn31dmvW5wgm1Px2d1OeRz7ssfsoxLjUocAqdjNzWlSgCHwWglAgVfTAWCa3sQJ1tEsK4
    Zb95XvttvL04eSO8J+YanaSB73tMob0tA8FhinJbjfYORmv84H+qkzk0GvvV8UhwJ9Rhth
    AxB9cKz7j5Tue5sXH781c83tcLxtlpu2DJ3b9wESj9blQI20RqHzNG3DvqypoQzFS9qRvk
    ifm5YDPLvT+9msStWcLW779ae7YUkxegEpmb2lAVJJ4/DVymTl4DETrrp/RmDOZyWkrCfb
    Wxxv31cl4txDLwX7c6+fXPleNX1pirA+G+x1U4aIroXT3vrFwYjm42v+qw93bUKRdlKtMr
    H+KYkmWeW5zkiAbNbH7vn7aGVWRfm1Znky2ZoUG9jy7m0RYs5LtLNyTUwajUIA3+OL5VzD
    7R4LCkIDo/1njxUdBMa+5eXjZ9+tOPVQ+m9pKjOU6bIGoTUndPRwc7gqPMbCqIiapIc6xo
    5CnCf0+xr01QrsMRMHg8cE1BLRKduXVxUfSKhV1skDhnZo0TtaEXjl+tTW34hNrxNq47rp
    /d9bxct5/1K0yfgMFIJQ3pB941h1jo5yoZj7gVhSDGLfmHbljWDF/Ubt90Ag
X-ME-Proxy: <xmx:GeMoaze9CW5Xpms7ks7Z2G7p80J7KkxsqEItaGFm3RQC4vkFY1EhuQ>
    <xmx:GeMoa2W37u_2LpkUH9lvxbFjvQD4RLL8PQ1xlsscCTCJ3jy570iq9A>
    <xmx:GeMoa7gtgUxQPaEyVxUqjTHyAnaTJbKYX8ovbnedzWrcVE_Wrb3vRQ>
    <xmx:GeMoa18P7a16UQWZg3XW9zGDoHRUTbgIq4dPh-nCG4IDYHiSxsxQnw>
    <xmx:GeMoaz7SeBAlmofS5wUebTK6OotbQayfVMLS0W1ygqaJkZM4n3c2aGse>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 21 Dec 2026 03:28:08 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Alessio Attilio via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  "D. Ben Knoble" <ben.knoble@gmail.com>,  Alessio
 Attilio <attilio.alessio@protonmail.com>
Subject: Re: [PATCH v6 4/4] status: test submodule URL warnings
In-Reply-To: <bceb173f58b82ea63b1849e0a4dd2c17442780bc.1796389090.git.gitgitgadget@gmail.com>
	(Alessio Attilio via GitGitGadget's message of "Fri, 04 Dec 2026
	12:58:10 +0000")
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
	<pull.2509.v6.git.git.1796389090.gitgitgadget@gmail.com>
	<bceb173f58b82ea63b1849e0a4dd2c17442780bc.1796389090.git.gitgitgadget@gmail.com>
Date: Mon, 21 Dec 2026 17:28:07 +0900
Message-ID: <xmqqik0ndomg.fsf@gitster.g>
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

> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> Exercise the warning and sync advice across output formats, relative URLs,
> pathspecs, ignored submodules, populated remotes, and commit status.
> Document when the warning appears and how to clear the mismatch.
>
> Signed-off-by: Alessio Attilio <attilio.alessio@protonmail.com>
> ---
>  Documentation/git-status.adoc |  12 ++++
>  t/t7508-status.sh             | 121 ++++++++++++++++++++++++++++++++++
>  2 files changed, 133 insertions(+)
>
> diff --git a/Documentation/git-status.adoc b/Documentation/git-status.adoc
> index 9acca52bfb..6e997fbef0 100644
> --- a/Documentation/git-status.adoc
> +++ b/Documentation/git-status.adoc
> @@ -22,6 +22,18 @@ are what you _would_ commit by running `git commit`; the second and
>  third are what you _could_ commit by running `git add` before running
>  `git commit`.
>  
> +When a submodule's URL in `.gitmodules` differs from the URL cached in
> +`.git/config`, `git status` warns that `git submodule sync` can update the

Saying 'cached' is highly misleading at the philosophical level.  The
ones in the configuration files are the authoritative ones as far as the
user's repository is concerned, and '.gitmodules' merely suggests a URL
to use.  It is up to the user to accept the suggestion and use it in
their configuration file.

Git *NEVER* allows untrusted contents that come from "git clone" to be
blindly copied to .git/config (except for the "--recurse-submodules"
option "git clone" has, which could be argued to be a misdesigned
option, but if you squint your eyes and turn your head 90 degrees
counterclockwise, you can argue that you are trusting everything the
superproject says, so it may be OK), and once we populate .git/config
taking the suggestion made by '.gitmodules' into account, we do not
update it [*].  So it is very different from 'cached' at the
implementation level, too.

> +cached URL. For a populated submodule, the warning is suppressed when its
> +default remote URL differs from both URLs, since syncing would overwrite a
> +customized remote. Relative URLs are resolved as `git submodule sync`
> +resolves them.

Because [PATCH v6 3/4] follows the remote selection order of git
submodule sync (matching the declared URL first and falling back to the
default remote only if no remote matches), saying "when the remote that
'git submodule sync' would update differs from both URLs" (or mentions
multiple URLs) would be slightly more accurate than "its default remote
URL".

> diff --git a/t/t7508-status.sh b/t/t7508-status.sh
> index e10c961268..ff03c6a96e 100755
> --- a/t/t7508-status.sh
> +++ b/t/t7508-status.sh
> @@ -921,6 +921,127 @@ test_expect_success 'setup status submodule summary' '
> ...
> +	cat >url-test/editor <<\EOF &&
> +#!/bin/sh
> +echo "status test commit" >"$1"
> +EOF
> +	chmod +x url-test/editor &&

Why not 'write_script'?  We already use it twice in the same script.


[Reference]

 * https://lore.kernel.org/git/7v63uqz265.fsf@gitster.siamese.dyndns.org/

   Especially look for "The above is one thing I remember" and read
   backwards from there.
