Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.159
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796625811;
	b=D9PFezpLEAx7aQLX+c8rALhhq735FG4+7WrYI45nroNBtqppFcRIKUoCKC220yNOKFEg
	 76MVcCvLmRIfOmlu0xRag6ur90zNJmL2j+QvWXhOHc3PKUUSlgrrd9IbERqHYvK5VmI84
	 Xazygab7eRXsmCP4JIiOD+dHBo/DX00NJG9X8FDRfgPP8ocX4PBmB5Ahby2yGAN6h9S+7
	 E1TA/3mEvcFAq6zLnxqVhcsr+Z+zho5PpEMyJGf1B5gEKOtwAFmWP0WnfUpEOico38MZW
	 iyAUW1HxRwQTEthVY0BN9QQtZkRis2gWr1pcH+pLFKsb3tPDyID2gUnSXLGBZj3qzYQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796625811;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=hky6MNCv8KlSgxjtUTNMN7LuBfwLCE42C+H6mIItOCI=;
	b=zO0U5DJVoHLo3MG9kTPj1NMiddI0yMqmf1mIUaZhONDLwpYLxPrnfIzmLL9dPp7Pn22Y
	 iUHsETrDxdy9WeqQY13AjLbBGKkyME42+F5suKr6MMLw+gMdaRlLyhdm1l5BW3Z3bIX1L
	 6K7sl5kRr2+TTrveB/c9xmWMpyFANNw0RuJtsFGh+3wT8Wo4s2AGFV6tKFnDKEuFiCHnI
	 3mUa7b2Z23kbr3gMSiSUwJiHs8TTGRKU1bKxV+U3x6rBTJThIit0YPZclxGnIe6dEYnrs
	 Jeg7xb64TdOJlEUO17cirCU4yvFcgG+O2YeIG7hDYeis7ZGUVZt+KBXthDr9zCx/7mA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fTSrkI1V;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NJ2wXXL8;
	arc=none smtp.remote-ip=103.168.172.159
Received: from fhigh-a8-smtp.messagingengine.com (fhigh-a8-smtp.messagingengine.com [103.168.172.159])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 394D7606A332
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 06:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 394D7606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=fTSrkI1V;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=NJ2wXXL8
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 5BB2314000EA
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 01:43:30 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Mon, 07 Dec 2026 01:43:30 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796625810; x=1796712210; bh=hky6MNCv8K
	lSgxjtUTNMN7LuBfwLCE42C+H6mIItOCI=; b=fTSrkI1VFsjPtxFQ5tIdcXoUxC
	3jAzUuf66sqgRjHpFGlWIiNJiLZg2/mXuykMZrxrFE3c7F2KZSHt/tKr5CTxeKCH
	tXclKGhFQab2amRKj/O73eozqiQciXN/pWWtSAjALy2+Bau6TntMjUj1X2JeYhtE
	uLYNWkZcDr+Spiq3qOTimwehb2lUizmHIksJcYFZYq3pFjynnGk919+U/DZZVukq
	pH00q+ryLUghAhrnGSLbeBnWNe9f+2OsA+T/SsMet5KnNAy3iHBm5uUzs2UxkghI
	P8QXFJsGJ3rnrsGfovX7NR1ehsujOVzjjInuypWrRQZmRzSdYbaYbgJj7Q7g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796625810; x=1796712210; bh=hky6MNCv8KlSgxjtUTNMN7LuBfwLCE42C+H
	6mIItOCI=; b=NJ2wXXL8qq+4157CauxhVqYi5W7CZxqJKdXQt0clC7Sk2AvVMyi
	Z/nOTceG3978tcO4hmfr1zkjhUSRb/wS10vEtSifwwLeUl6TKanKMsrf7Cj4GCkB
	u9ktMYzYRE0dO01gB0X1FfCxLhEvHY4JxVpmhU8OD8ItUM+FNaYlCOgEiQRP1gh+
	u0Oc19FXL8snV1b9yMoRPX3jK293/GtCZnh0WU1EoNWUqj7g3UdGVvZdYZfAa8/B
	mCs4DlOuEzmryJZFJGg+tR1xut/u3qEk1lfNmN/SO6AnuCN9hKdYM75DOX5qUeYE
	A0nubYxfq99URBcUOMG6VIT1B/WzSBxNi7Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796625810; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:QiZBRK/McI7xCi6CBWBV+GJwOQLcUSx4NroVq0vp51Hdpeg
	DYTXUg3onNPajPkzIW6nGGJ3Lp0htceODwCSgdMs5ts6zDNdWCUhFawfL/qaLnI+
	5TPRE0tOrZv4qtlUnrvcpSKvib9HFMKvYjpfc03GnyaBa3vfYjrXyUJe+Bu+eLp2
	iLqy4e67JILffnrkfyU9esJ75QVXQ9BfcW1rK/qH+jaT2PUykiOl+qcCoAcGNnsY
	9QcyeoCpDweiNpD5NvAiFDr3NlTBsxDU9Z1vS2O+QMqy/D/MKZjqwKdKhvhgJRM5
	Rk5t5OKAftQgugt/WTbPeQo5Hk56v3DoYYpKK1w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:FKKY9yQwcaGvGvpvsD6s/LHx9kIj7RVkRGFkhm40XOo=:GkNem5awW+cM+l330xgCNQAcLKKoNj2FkghlVikygkA=;
X-ME-Sender: <xms:klUWa2dPuCeWtcoqebtdV9RAyzeOAQHmmmvT6kvzWrWklJERMIPq0w>
    <xme:klUWa3MZ82hOzriQxrcjjR0axCZ-pL7BIFsbsFFU-oWyiZbXE9_7vegxgenok1r6x
    8iqPPcDBnyiWTKXgQyC8CLM4wyFep_PCxfAFxm8yxXE4DTI-qoTWw>
X-ME-Received: <xmr:klUWa8g1Tba7B6q3XIkZKYrVVSjqCoSVAMkqlCV-NpzMGNur70oWs35LsScNa-XDy1ooX2ohpbwB3nIkud4obMOCp_OgiAxr7fQR>
X-ME-Proxy-Cause: dmFkZTFGMGKSsURMhiB0WE/iOJHz97H1XynK9yljZ4TktBkww68RTate+bZ8rHKSzHMVa5
    e/vKUkbcIbUc1P+E9CmLHmG1vo6HpoCU+/PPzAj56atwBoYqIVauBcYY8HsoS/kN1aNB/e
    7ha+1bTTAH2uWGXEeDajF8XBgjduTBy7GxUrkJhOJo1IntlnboXng/iWb8bPsr4+1YSdJL
    ziMpvAyc2VoZBWR4WXB3JCWglLBjz+gNQv/sWIeXRwTh2pkKGviMPgyf03GVT8sptkBoYi
    MrIQPp3+g5/MtGc6+LQps339Ni8McNzogz4hV0w/yKPa0RQF3YTpPExmreNYplvV+lHyhP
    Y2Wr1p80TvbeWs/xb1ag6V1o0OhPe8uewysDvgKCmWbmU1skINNC01cK1a/aOImqEgtTPm
    G5yO0kzhXhGeLWuHYwyGUWb6Ru9smQTEQ/IpTe9FRRpdLl08YKkCRKJi5TmdA+/kaZp0yf
    CzOtgkTxFHf4WTQ9y4LmPyMfMzGlIxPO6ZxY/82RlBQF6JodTeozjblaq8u9OjYVzcbLL2
    /CvJvx6AO5NRPhsKbPYwdjXWRsO1EG/6XGa6d72wepoxPco9Ea7CT3YrdRZX23EFh6ttge
    lCGXI0KXybMH6hRm7SvvYhT9YpKsjn1HeY8F7gh4Ik4d/cZusu0XS7vpRAMw
X-ME-Proxy: <xmx:klUWay2ksdqhszifXV3gAYc64PEdbKaVI3qror-4LQPS2XqqkkjUGw>
    <xmx:klUWa-iK4MOTVYQLRKGeRrlT-nwk6uUxUeCtxj4iCwG76Mc_GnunCw>
    <xmx:klUWa6fi3a_6ucLjMr3o8sN7ImBmOWNFEHEGo-OaZzOwv-AI6CAulA>
    <xmx:klUWa5me-oZKyvk49GnP_c3j1jLafrKi5C481NgB5sl5-D0VOietoA>
    <xmx:klUWawBmmp7Z94kaHh0PolLaKBTwfdlkkGc00X1G8wEMA1WGWwpfoR7q>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 01:43:29 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v4 0/4] submodule: support worktree-specific configuration
In-Reply-To: <pull.2306.v4.git.1796245612.gitgitgadget@gmail.com> (Yoichi
	NAKAYAMA via GitGitGadget's message of "Wed, 02 Dec 2026 21:06:48
	+0000")
References: <pull.2306.git.1794484985.gitgitgadget@gmail.com>
	<pull.2306.v4.git.1796245612.gitgitgadget@gmail.com>
Date: Mon, 07 Dec 2026 15:43:29 +0900
Message-ID: <xmqqpkvd6166.fsf@gitster.g>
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

> This series makes submodule settings worktree-specific when
> extensions.worktreeConfig is enabled. It also keeps submodule.<name>.gitdir
> relative for linked worktrees, so it continues to work when the worktree is
> moved along with the main worktree.

The motivation and the 4-patch breakdown hang together cleanly.  All of
the points raised on v2 and v3 are addressed in this round, and the
range-diff against v3 matches the changes in patch 4/4.

> Included commits:
>
>  * [1/4] Keep submodule.<name>.gitdir relative for linked worktrees.
>  * [2/4] Resolve symlinks in submodule.<name>.gitdir.
>  * [3/4] Store submodule settings in the worktree config when
>    extensions.worktreeConfig is enabled.
>  * [4/4] Make git submodule init copy an existing gitdir setting to the
>    current worktree config only when it belongs to that worktree.

> Changes in v2
> =============
>
>  * Update the cover letter to better explain the problems this series
>    addresses.
>  * [1/3] Copy the string returned by worktree_git_path() early.
>  * [2/3] Expand the explanation in the commit message for why the gitdir
>    config is excluded from worktree add.
>  * [3/3] Explain the case where the repository config contains a gitdir
>    setting for another worktree, and warn when the setting is not copied.
>
> Included commits:
>
>  * [1/3] Keep submodule.<name>.gitdir relative for linked worktrees.
>  * [2/3] Store submodule settings in the worktree config when
>    extensions.worktreeConfig is enabled.
>  * [3/3] Make git submodule init copy an existing gitdir setting to the
>    current worktree config only when it belongs to that worktree.
>
> Yoichi NAKAYAMA (4):
>   submodule init: make submodule.<name>.gitdir relative for worktrees
>   submodule init: resolve symlinks in submodule.<name>.gitdir
>   submodule: store settings in worktree config when enabled
>   submodule init: copy submodule.<name>.gitdir to config.worktree
>
>  Documentation/config/extensions.adoc       |   9 +
>  Documentation/config/submodule.adoc        |  14 +-
>  Documentation/gitsubmodules.adoc           |  26 ++-
>  builtin/submodule--helper.c                | 211 ++++++++++++++++-----
>  builtin/worktree.c                         |  23 +++
>  t/t2405-worktree-submodule.sh              | 157 +++++++++++++++
>  t/t7425-submodule-gitdir-path-extension.sh | 180 +++++++++++++++++-
>  7 files changed, 563 insertions(+), 57 deletions(-)
>
>
> base-commit: acba8bf9753134d9bde89f94369f775838a8c5fe
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2306%2Fyoichi%2Fsubmodule-with-worktree-v4
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2306/yoichi/submodule-with-worktree-v4
> Pull-Request: https://github.com/gitgitgadget/git/pull/2306
>
> Range-diff vs v3:
>
>  1:  6ed1297d8f = 1:  6ed1297d8f submodule init: make submodule.<name>.gitdir relative for worktrees
>  2:  594eefeceb = 2:  594eefeceb submodule init: resolve symlinks in submodule.<name>.gitdir
>  3:  f5d3f71748 = 3:  f5d3f71748 submodule: store settings in worktree config when enabled
>  4:  3e2c161298 ! 4:  cfee53fc44 submodule init: copy submodule.<name>.gitdir to config.worktree
>      @@ builtin/submodule--helper.c: struct init_cb {
>       +					    "%s", gitdir))
>       +		return false;
>       +
>      -+	if (strbuf_normalize_path(&submodule)) {
>      ++	if (!strbuf_realpath_forgiving(&submodule, submodule.buf, 0)) {
>       +		strbuf_release(&submodule);
>       +		return false;
>       +	}
>      @@ builtin/submodule--helper.c: struct init_cb {
>       +
>       +static const char submodule_mismatch_warning[] = N_(
>       +"config '%s' exists but was not copied to the worktree config because "
>      -+"it does not point to a gitdir for the current worktree. If you want "
>      -+"to keep using this setting, copy it to the worktree config."
>      ++"it does not point to a gitdir for the current worktree."
>       +);
>       +
>        static int validate_and_set_submodule_gitdir(struct strbuf *gitdir_path,
>      @@ builtin/submodule--helper.c: static int validate_and_set_submodule_gitdir(struct
>       +			if (!matches ||
>       +			    validate_submodule_git_dir(tmp, submodule_name)) {
>       +				if (!matches)
>      -+					warning(submodule_mismatch_warning, key);
>      ++					warning(_(submodule_mismatch_warning),
>      ++						key);
>       +				free(tmp);
>       +			} else {
>       +				value = tmp;
>      @@ t/t7425-submodule-gitdir-path-extension.sh: test_expect_success 'git submodule i
>       +		test_cmp expect actual &&
>       +		git config --worktree submodule.sub2.gitdir >actual &&
>       +		echo ".git/modules/sub2" >expect &&
>      ++		test_cmp expect actual
>      ++	)
>      ++'
>      ++
>      ++test_expect_success SYMLINKS 'git submodule init inherits related repository config by resolving symlinks' '
>      ++	test_when_finished "rm -rf repo-clone-init-symlink" &&
>      ++	git clone upstream repo-clone-init-symlink &&
>      ++	(
>      ++		cd repo-clone-init-symlink &&
>      ++		git config core.repositoryformatversion 1 &&
>      ++		git config extensions.submodulePathConfig true &&
>      ++		git submodule init &&
>      ++		git config submodule.sub1.gitdir >actual &&
>      ++		echo ".git/modules/sub1" >expect &&
>      ++		test_cmp expect actual &&
>      ++		git config submodule.sub2.gitdir >actual &&
>      ++		echo ".git/modules/sub2" >expect &&
>      ++		test_cmp expect actual &&
>      ++
>      ++		ln -s ../repo-clone-init-symlink link &&
>      ++		git config submodule.sub2.gitdir "$(pwd -P)/link/.git/modules/sub2" &&
>      ++		git config extensions.worktreeConfig true &&
>      ++
>      ++		GIT_DIR=link/.git git submodule init sub1 2>err &&
>      ++		test_must_be_empty err &&
>      ++		git config --worktree submodule.sub1.gitdir >actual &&
>      ++		git config --local submodule.sub1.gitdir >expect &&
>      ++		test_cmp expect actual &&
>      ++
>      ++		git submodule init sub2 2>err &&
>      ++		test_must_be_empty err &&
>      ++		git config --worktree submodule.sub2.gitdir >actual &&
>      ++		git config --local submodule.sub2.gitdir >expect &&
>        		test_cmp expect actual
>        	)
>        '
