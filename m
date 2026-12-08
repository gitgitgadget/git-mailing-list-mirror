Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.150
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796697871;
	b=eSAOC5xTQRf+QhYewq8UDXDPYKJr3fEX1KBBI1NyoIKmhtDGH2h/UELV17Qpy1w3+EI+
	 /r5MNzbwvWtE30BHYQvR4vsb/VINnL/8cD+9EoZcu7z6gEyvtdYt8bmg4SPoYiJKQ9ATN
	 3jI0nJr8mSvzFVIqSQYBY9HVwPw/mAwWkR0bJpcrf4h/qqGsiY8qsiUC7+UavM6ZO9CwY
	 AhiJERVnMiDVt10EGDS4Uxyydd0DrOAFVgQq+BVn37AoL4YdeYiBg0bXhbOU5r/sjXEbI
	 sRSxghH2Rp2EMfRTzg67c3WAf0frwPsPga1gb5A1TjToRNxS7jtWszkIFY5eyDEhyVA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796697871;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=8X09B/jPRw+3g22LcLpsKPL49bazyRq62S+AawpyJDg=;
	b=i95ZssIQ80a4R+IENaIDKVTlE8BVIZiM8wcsfVjnYW3DRF/uCP1n1uyNM+IQ2HyLmvYC
	 PdLn9U7Eltio0vQiEvlqhlbdqSNv8kW1vCjngrYqi87YpPBwWVPHrKYA+F/VugIDYR/l0
	 U81X8bJo++T3nCwB88jWVb4Mi2WEq9W5PObaOUKvu70hMQQfa2AnudgryU4t6lwmggD3U
	 cO4opRO5lNFgtDyGutJGBwHUUBV6wlAdIAsluTENgLNBkrutBMsdHKrU3Ou2VkNoSLoK8
	 vki21Va+6mbXoaxx0GMZoRcrZmEUJY4eMl06HZtMdVIMspYJFTxXucBcILVCoWNZC1w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OIMhdwXj;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sfKdcR9f;
	arc=none smtp.remote-ip=103.168.172.150
Received: from fout-a7-smtp.messagingengine.com (fout-a7-smtp.messagingengine.com [103.168.172.150])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 730FE606A31D
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 02:44:30 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 730FE606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=OIMhdwXj;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=sfKdcR9f
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.phl.internal (Postfix) with ESMTP id 9703DEC0198
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 21:44:29 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Mon, 07 Dec 2026 21:44:29 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796697869; x=1796784269; bh=8X09B/jPRw
	+3g22LcLpsKPL49bazyRq62S+AawpyJDg=; b=OIMhdwXj6m80cyEngaGEycuoE3
	SifBUGYF6qgt9jOSBQkCmZDMUp0NDv7uVPvsq2dUQwQzTiY3cbWZrSwOiQHg33ko
	674TOy/DSRnvaAGsPcdmGmsTV+MP4wezptOh1d2gfVVwQhdQvatQfd5xZs9wquMf
	oYEiNl5QdzeUcmEy6joIxo6/p1uhmELTmcPSy+TmT8mOG2ZFkD1OMOFnAgMANBRn
	OAO5V5mNxa1avZBHMDyGKcat/VpaAUDCqW+4Rg9Irxbtr9+YCjM0tmLE+vuYQhtt
	qjZBh+y++y4wKYgMDuokdVS7AYbWMZANTNNAfMZYXDsTQGcPZENqKZAkej8w==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796697869; x=1796784269; bh=8X09B/jPRw+3g22LcLpsKPL49bazyRq62S+
	AawpyJDg=; b=sfKdcR9f6Ro7n+eXtrhJSXg/JH5cBIdpr7h2dLvkrx270KQIyvx
	6XGJfzVS55Fb0gJgnkAmTqCI1CtwRe9vsu/sm1ncU3NJDqcg66FbJglpC/5NaLJ8
	226faK4aSY6IHjpxl/4Qy7d4yMHBR5iNXaT4GMAfL3KAfdCkYqSnOSkehEV0PP6T
	u8dWCtcdFLxyGkySKMV84taDid6pCP8KNNVDhiHkhojEt/B1iENdbTs2E++Zjt+6
	sgj3bAJvZNWFOzNpNrxTHCVYCnYrklvAXyCOM7zGrFKrbQrxwJKz6DWcq7MoHQT5
	RRrQVIrtp+zQ2JQjwZA/UlBuSeL2tpjbncA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796697869; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:TXS2kJVoCg62EsLoW6v7WtOeMwDKI60oIGE33ZeqWTEO4DG
	TK8tORYdMIqrJsD1oc8kdFxJrgT/DMWLStc32Sjtq0UVXBJjnBSbsY0pMTNlie29
	SXSsKnr4exaM3Gge/jdKTCAlGNxNrRFzIuOaOwdz2W+/o82MVO9SvILOEedM0X6Y
	aP14Cca2tUWC+L9DjrdRwuNZvY1wBtqrNS/IXf+ukOXDBx5csc2Y/HhZpgMIoQHo
	CAcSFBDW7qW7eN8Nb1riq53u1D5MeaQbBCO441m8gnpTro3HaU7EzUIIvGf/ihTd
	rldZufsp+icnXtxxf4QcAykjbvFhN2r/2ekUZlg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:m2K5RMzLL0ImxH9uCjfXYmQLsAH/B68oSAbHvy0KchY=:DITb+niDiy9mutSPfMcfCwbClmFoYdPGZDBLkWamH0Q=;
X-ME-Sender: <xms:DW8Xa787ZBLkCoI3MRtiKr_KRdieIXYT4lUl7er4lHrnvZT5tlFvyQ>
    <xme:DW8XaxB6XHzO4UnTSGLup7QQUd0jJv3njuTUU0L5uaTOupd_dnQhAwCBX6Z2oVxng
    ukyJF6WLr7LB1F71arbnM3E6dgxDXCRh9d3_Bmyz1u0MA3Ii73syAY>
X-ME-Received: <xmr:DW8XawQoQNaGBuAN_Dl-ldp1akF6s7HRC88-KNTqiAAdqBrz9vRdMX5IRz-fy5HSX0BV2dtugKmjzrBcj79L-VqHu5bJ34F4bkcC>
X-ME-Proxy-Cause: dmFkZTFs2hFX1invrm+Gv6oaL3+bK395w1XMoIWOrWcuT3LQW4ZBtd78IKyjMdclmR4gFz
    ynRl8tcg6633BM9HNnIMzJAzqUa8+m8FLQb9lN9TGxahcwPfsxjarrW6dy+1EPnF6ViR+K
    O4QRfeeB24DJ843IHepfNEMyeQzUTPqreemUh1YJNWgvrFA/uvpMbR9bya9IXtpF5nNYoI
    L39YBbrg02HjhZitxZxhlD6MFOqkW0bKbvlKz8eRqYiPnDDG51XpV+3zNuS3S30V58XOFC
    jSkOd5CYP8pn1Ja24IdR7fmztL2O7iHic8mZFcfNRnnW7PlKLUNRGDQ/iWTDxcA2iGkUNO
    HWvxzFKhHtaCThI+BAaBYdvlfcmfSIHZXRcebEYyZkSk10COKEnQJzxl7S/eXftpy9C7bj
    enhDxkPfeeEPBOczeB7SEq0w0EZWQyMpTkAsrPJCuAhhLSW+iwXBXAgepdYzC5oFmmVf39
    OvXXraOxFEJ5A75R4R/sWH8jdGnMDtvVz2afPB4ilhwHGKVp+OlibsopKGr08hi49z+ZOi
    T1DOddKXmm/BGdrFJT3v4qmUuZzDdC5GT6aq5wVdSjKLbcy7RqbDwW+mjqaLQMStn9t9Iz
    yIDPpqa8JWAfZkA8DvpjVNXLXYuBUQvLdh7UsxFHOWK1PjL8Td7SP7cacx+g
X-ME-Proxy: <xmx:DW8Xa4vAJMhe8d1MHvb0-p18GuJDRq-HuV4Agzfyy8znEo9SR0ZZsA>
    <xmx:DW8Xa81Tz1TnUE3kgxW-V4Skr7BtAw6TZ4d4itRM43SH6YW-pyvYKw>
    <xmx:DW8Xa5XgWmfQ-9CpSXYplYW-B2Who50tiuvDA2mzqnfAxZ24ipB11w>
    <xmx:DW8Xa3JZF9I5uMw0PTURs8mkNRWgMB8xxFF24xUrczk5r4M8thJfhg>
    <xmx:DW8Xaw1wVUJJx3GEy4z9AHGTbiu-yFHO3BxjultmfEF-g4VL5FdFXsc8>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 7 Dec 2026 21:44:28 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Iliass Ayaou via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Eric Sunshine <sunshine@sunshineco.com>,  Phillip
 Wood <phillip.wood@dunelm.org.uk>,  Iliass Ayaou <iayaou@groupbees.fr>
Subject: Re: [PATCH] worktree remove: ignore status.showUntrackedFiles
In-Reply-To: <pull.2354.git.1796687119147.gitgitgadget@gmail.com> (Iliass
	Ayaou via GitGitGadget's message of "Mon, 07 Dec 2026 23:45:19 +0000")
References: <pull.2354.git.1796687119147.gitgitgadget@gmail.com>
Date: Tue, 08 Dec 2026 11:44:27 +0900
Message-ID: <xmqqbj6wze2c.fsf@gitster.g>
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

"Iliass Ayaou via GitGitGadget" <gitgitgadget@gmail.com> writes:

> Relying on what the user's "git status" shows is not safe here.  The
> variable controls how untracked files are displayed, and
> git-worktree(1) says that a worktree with untracked files is removed
> only with --force.

Very sound reasoning, very clearly described.  Very nice.

> diff --git a/builtin/worktree.c b/builtin/worktree.c
> index 77ecd0f71f..af104c6a21 100644
> --- a/builtin/worktree.c
> +++ b/builtin/worktree.c
> @@ -1360,14 +1360,9 @@ static int move_worktree(int ac, const char **av, const char *prefix,
>  
>  /*
>   * Note, "git status --porcelain" is used to determine if it's safe to
> - * delete a whole worktree. "git status" does not ignore user
> - * configuration, so if a normal "git status" shows "clean" for the
> - * user, then it's ok to remove it.

Funny that the above claim directly contradicts the goal of the commit.
Even the author of the above comment ...

> - * This assumption may be a bad one. We may want to ignore
> - * (potentially bad) user settings and only delete a worktree when
> - * it's absolutely safe to do so from _our_ point of view because we
> - * know better.

... admits that the assumption may be a bad one.

> + * delete a whole worktree. Untracked files and changes in submodules
> + * are asked for explicitly, so that status.showUntrackedFiles and the
> + * submodule ignore settings cannot hide them.
>   */

OK.

>  static void check_clean_worktree(struct worktree *wt,
>  				 const char *original_path)
> @@ -1389,7 +1384,7 @@ static void check_clean_worktree(struct worktree *wt,
>  		     GIT_WORK_TREE_ENVIRONMENT, wt->path);
>  	strvec_pushl(&cp.args, "status",
>  		     "--porcelain", "--ignore-submodules=none",
> -		     NULL);
> +		     "--untracked-files=normal", NULL);

In the longer term, it may be better to list the options like
ignore-submodules and untracked-files (but not the command name "status"
itself or the "--porcelain" option) one on each line, i.e.,

	strvec_pushl(&cp.args, "status", "--porcelain",
		     "--ignore-submodules=none",
		     "--untracked-files=normal",
		     NULL);

and the way the original placed NULL on its own line may have been a
good starting point for that.  I would not personally bother for this
particular patch, but if somebody comes to add a third "no this should
not be ignored either" option, I *will* demand that the code to be laid
out like the above.

> diff --git a/t/t2403-worktree-move.sh b/t/t2403-worktree-move.sh
> index 69768c1207..fc3d4b26c9 100755
> --- a/t/t2403-worktree-move.sh
> +++ b/t/t2403-worktree-move.sh
> @@ -175,6 +175,12 @@ test_expect_success 'remove worktree with untracked file' '
>  	test_must_fail git worktree remove destination
>  '
>  
> +test_expect_success 'remove worktree with untracked file and status.showUntrackedFiles=no' '
> +	test_config status.showUntrackedFiles no &&
> +	test_must_fail git worktree remove destination &&
> +	test_path_is_file destination/untracked
> +'

This is not a new problem, but if this test fails to correctly fail "git
worktree remove", that will impact the next test that expects the
'destination' worktree to exist when it starts.  I suspect that this
test, together with the one before it that also expects to leave the
'destination' worktree unremoved, should be fixed in the longer term.
There may be other tests outside the context of this patch that can
break preconditions for later tests when they fail, but I didn't look
beyond the context.

>  test_expect_success 'force remove worktree with untracked file' '
>  	git worktree remove --force destination &&
>  	test_path_is_missing destination
>
> base-commit: 03b41523c576f26ad34085378717a0c1b287470f

Other than that, looks very good to me.

Thanks.
