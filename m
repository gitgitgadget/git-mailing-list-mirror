Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797922102;
	b=O6GEMJqMOASNgxZ0c5yEWynq+659uchA4cpvP+DraAVAkIoWzZ8rbDKPC3QxFnvgeCPX
	 Z1i2HpdRseZqFt3ia5kASw0dT0aH2aXtwUkf9EpDE+Cg6KncwqN/bC9ijCiTal7Uq+RmK
	 zmqBJSct4FOKoSzrtNnHzYCJQFkX0RnMX3aGrMgMIfR611ZrPOipcQz9Zk8m0kJ3GdJ5X
	 UHcy650MB+1qn26IVPYxCxoiqV5t2NRpG9oWxJhoo0h/bwv5OW9jbt/OqfkMt7lCNJVpI
	 xnuoiH1pHsx687qZ5HCVgkkTokKyGPcDvAOg1qyFmGWMjI8oUAE45cVu+8296MEX8Nw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797922102;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=nGcPCUYaLKtFhytBD47gp+qw3eSXWNYPDcLLcxj6DI8=;
	b=P25Yws3AFeQLrYNnGAXKXcAlKrk0wLx17dwmThBrZ/Sp9OW15p/oiIX7KhRgm1z+a+1R
	 nHs5Oo+OlNdxCyxCUyKmQuqajyEp2WjeToTMtdbPCfMlrvioFGyJdBj9HnM2L5f5kDASt
	 TDR5ZG5KLoCxfsoLh2w1xE1vK13Y7yFn5JMenIdvezge+j/Kf2Phoi4KzKf0HvCWVIzWY
	 o5BcgfNUCqn5SN6w/xCC+E6M3P4+NQ5ZfvnmLC+laLGxQyX9r3A5xqmXHp4lRdrgsXFLC
	 vUiVeBXO0Q/3dsGSqnwkL6g8QVJl8yVcDlMMh1Qe3fRXtcCPMInOfFWU4YeCjqN23uw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b="gweOD/86";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eC2EbOBs;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 010D0606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 06:48:21 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 010D0606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=gweOD/86;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=eC2EbOBs
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.phl.internal (Postfix) with ESMTP id 3882FEC02D6
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 01:48:21 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 22 Dec 2026 01:48:21 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797922101; x=1798008501; bh=nGcPCUYaLK
	tFhytBD47gp+qw3eSXWNYPDcLLcxj6DI8=; b=gweOD/86BNuLsw0VlidFgBSoV6
	s6Ids8q3x0OKCQJeCYkbSrg2Ipv7KusoBOU5Rmc1ML+/4Z2tO6Cq6xw9HrzkT8m3
	mO9DkFNTDgUck2LVQfXHU7J8Dw/ZEhBgJTubigzavkd/mdBNZ8KCcFSQ1/SjSNeQ
	D+q6taAOsZN3B4xNv++Gpppxsj59tpacs6tqb3mtRcfyA/IyQBSLw1EYOVGP2xX+
	4u9MwxjsgwZJlFKaCvGsbsx3UdwiZu9KlsKPpmgYNcRr85PpRFfru+zbPKUA1Rr1
	PqxRoyktspNp50GBEtvF6vgW3LwaEOVx2htXYvxwFXH01XlQrZXrLgnZbe1Q==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797922101; x=1798008501; bh=nGcPCUYaLKtFhytBD47gp+qw3eSXWNYPDcL
	Lcxj6DI8=; b=eC2EbOBsNBsg5WyKkLAT/171udVBMGzDHk0qHTDxxICxfKdPFPl
	K+rqCsc3exsG8yPM26G7Byty2bZx75ItufFYp01N0tMplRCEI8k8uz0KVg3LzzIX
	3Wh9yQ1C2H+BKe0JYtc3DDLoCHjPQ2YbezPx6A9bzk0SITIHuhO+kGmPtsMomnj4
	3cDMl3vVCCeSEIgpPkxJ+yGVF4Wbetr5TRSqlDfjdIcDpqxYsgE/oU2i5yY/T6K3
	rkEqmt8ZOFaoUQvVcCo7kFmhx3XZV7wAnIvkRs02ZgNiw2x8M0cFdliFnWdENM3+
	SIpCyzbe3Zkzygruj3jRhFQQUFZLhmz2bXw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797922101; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YTEjvW/XYnXzLpH0KR2NfAZIz1DQANpXJGcOvK7OEYcHyk9
	821fT6vxJnuCQGzznDPkAFh9HugoO2ytGt2zSJRimP9q6MZrUK4TVX7ZxlI1CTvX
	F2Lq2+LU00H5l7jDcGSCk/0H6etdjem7UDOb71FmjPYiXq7mlPpBy3R0ZZrePXbz
	iPg8/rArycAUp3RNqAP/E3MUGwG4OqxMsCwF01zL6w1Wj5G9ZjRNtkCkOXpUD/2M
	RVmA4uB2HJTRziydRxE78Hp8qcvyh7vhfIz101QAZomSkxG9LT0DvYteaJGSGVJo
	o+kK+xTTIjeQxySUNAErqjqwgqr12jh9KoP+S9w==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:HHnsJXyB/NGe9+nKskskSEM0lWKJYUvW0BWzeey/pRg=:UKFqV0d5NAeRkuW7hymTryaIUh9OXWfT5OTFmXWwW8A=;
X-ME-Sender: <xms:NR0qa8p7KapcEyJ4K8t7EHGynSHoBo88Vo8jcMIGebCa4kQ00PTX7Q>
    <xme:NR0qa5gXRh4zA99lEuCPMy_syRJCydEpsRJYbzyLjj01BuIJ9ZlpL6QRmjWRBjhUH
    ISMf4PZ0eiMQRwbyKO4MVfLSfNAY2o5nZchUn_n8ejg2bYjzTYEqBs>
X-ME-Received: <xmr:NR0qa5guPRCSQOEMKZEptZuCj_yai_yxlduI3SiqDhH78O5SEn-j4Whi2fieyy_lM3-7dyIH3shz_PZq_FTrnxcIGEa207KebA>
X-ME-Proxy-Cause: dmFkZTE3RaVKva8keYLHL79XL1da4IQJy2P+PUmAiSb/S4uRIiAjKNw9x7dPwe+Nv2D1nH
    0Gz2sbzwUkEjWMkmM4D2qHUb8d2GtPhbri/uPIMb1PnGXd/+jRQ0f68+g+D5sGt+2kBnwT
    FU4f04qkx4aSAjQ13maqg0xAucyTZXFteFpZwowJqgMl+HzJwE3/seHu5w3ROGXvm15rGN
    +MQcLbDpEHa9ONSne9+P6//koyCQBh+7g/7SRgCcn/CV25jSGl8gcL8B9hFf5BiGJzfMe+
    /n0+JHUbqmOGfVJgH9QGkJlZTVDPjJqY78afWuufR2sgvdKKi9FTWPxeYaelEmZneHw7pc
    prLfyICqdgOxVI5NPJQx6qhn/gkgbz6mctKBRHaL4+6AmIpkcXSsCj9v5au6swsTsg9hdX
    prS18OCRePqTqj7gl2SsojoP9A3EpwGIW61K3TGrMGyfHNjQTV3gc4ZKXrCEXS6t2KKAUw
    te7QQKYtCwvPWZaXDgf6pQqGKNQAfcbzb4L1B90m6DOKbhDqfr+xH1FsL5lKVTTrkXPpjX
    iPLYxyYrGPpYdn5YihaE8GXe87xCUAwjnZWcDE7rUyxPQWUN9nf3r/thHpqj7m/qb+n2rI
    7vaFY1gHrS8VYCgrhXXj/EcM3xcNy1Vdy2p4VEGIxu3wXhSMflNtBsBq8QYw
X-ME-Proxy: <xmx:NR0qa_iQqisZJJcqoWlDMbnK5hw_STxsimqjEZqys9tKawhgnEtyQw>
    <xmx:NR0qa5JGlL8EAbN7F3FC2y0RCYhd9PeLVWHcRC5coYmEmwfYKCcJZg>
    <xmx:NR0qa-GRHXiaJeeYqMmSXw8FM1A2TuwStGuHgX2sHKcPweSx-CM1jQ>
    <xmx:NR0qa9SKTKXFaCU-JQGAfKfsBg-8iy7-GioD0EREoWEIpUnjPw1cig>
    <xmx:NR0qa5zPcYs1rVEEhLfb2n5u2j6kZstxhKZ8YayYe-agibRQ0Kgey0sy>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 01:48:20 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Patrick Steinhardt <ps@pks.im>,  Harald Nordgren
 <haraldnordgren@gmail.com>
Subject: Re: [PATCH] t1092: reset the templates before making them sparse
In-Reply-To: <pull.2533.git.git.1797895398179.gitgitgadget@gmail.com> (Harald
	Nordgren via GitGitGadget's message of "Mon, 21 Dec 2026 23:23:18
	+0000")
References: <pull.2533.git.git.1797895398179.gitgitgadget@gmail.com>
Date: Tue, 22 Dec 2026 15:48:19 +0900
Message-ID: <xmqq33rp24lo.fsf@gitster.g>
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

"Harald Nordgren via GitGitGadget" <gitgitgadget@gmail.com> writes:

> From: Harald Nordgren <haraldnordgren@gmail.com>
>
> The "worktree" test in t1092 can fail on Windows, with "before/" and
> "x/" expanded in the index of the sparse-index repository.
>
> Since 223ac7fadc (t1092: set up repositories from templates,
> 2026-11-11) "git sparse-checkout" runs in fresh copies of
> "initial-repo", where the index still describes the original files.
> It leaves every file that looks modified and keeps the directory of
> that file expanded. When that happens to only some of the files, the
> "git reset --hard" in init_repos does not collapse those directories
> in the copies.

All of the above words may not contain any untruths, but one crucial
thing missing for humans to understand is why it talks about "on
Windows".

Is it merely that the observation was made only on Windows and the same
breakage can happen on non-Windows boxes if somebody runs the test?  Or
is it inherently Windows-only issue, and if so why?

It is also unclear if and how "reset --hard" that does not collapse, and
"reset --hard" that is run "in the template first" (below) behave
differently and why.  IOW, just a collection of true-sounding words that
do not form a coherent story.

> Run "git reset --hard" in the templates first, as init_repos did
> before that commit.
>
> Signed-off-by: Harald Nordgren <haraldnordgren@gmail.com>
> ---
>     t1092: reset the templates before making them sparse
>     
>     The "worktree" test in t1092 failed in a Windows CI run of an unrelated
>     series, see
>     https://github.com/git/git/actions/runs/50780959104/job/156709271637.
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-git-2533%2FHaraldNordgren%2Ft1092-stale-template-index-v1
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-git-2533/HaraldNordgren/t1092-stale-template-index-v1
> Pull-Request: https://github.com/git/git/pull/2533
>
>  t/t1092-sparse-checkout-compatibility.sh | 2 ++
>  1 file changed, 2 insertions(+)
>
> diff --git a/t/t1092-sparse-checkout-compatibility.sh b/t/t1092-sparse-checkout-compatibility.sh
> index 5d81ec54c2..e5bd8752e7 100755
> --- a/t/t1092-sparse-checkout-compatibility.sh
> +++ b/t/t1092-sparse-checkout-compatibility.sh
> @@ -144,7 +144,9 @@ test_expect_success 'setup' '
>  test_expect_success 'setup template repositories' '
>  	cp -r initial-repo full-checkout.template &&
>  	cp -r initial-repo sparse-checkout.template &&
> +	git -C sparse-checkout.template reset --hard &&
>  	cp -r initial-repo sparse-index.template &&
> +	git -C sparse-index.template reset --hard &&
>  
>  	# initialize sparse-checkout definitions
>  	git -C sparse-checkout.template sparse-checkout init --cone &&
>
> base-commit: be38539fbd77a80afb21fa2096ac8d85c762a077
