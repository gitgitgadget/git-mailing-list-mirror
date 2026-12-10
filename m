Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796911465;
	b=03Old633+L94c3wv3yskte6c2ggGXl9IcliqGHDzH5Ci8BSnGLkAGkJSz6Yre/8maSkw
	 MHX24RDgNzWLcCPiNjLudflv/JpGU1wtPhIocvPdofSLWuMSM/2hHEWi5Vm7+gq7oOeqC
	 sjT4CaG457Ne1hJyseLdkqv0YW9/bEkKzgFeMpeyZwWy3wxWoytUfOjhvFJvVO3pt3JQc
	 r2JResaSTN0XT+cYNFMKEcX+sAJxyk4brTtUcxJPWh3q1zx/lEGmZv333T9yHQGnv32gv
	 vQf36DQPT5a/AlCyBIzzBxOp8URKBlfnLVmVmZ9G0jDL6IfhnlNt0QZ+RocFlzXxfdQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796911465;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To;
	bh=xwQDuj3tfxpFc9Gfs5srAVlDJH58igNQEqmMDj9Mixw=;
	b=SunoP8bsltxVolkho5aFHlCl12cwAnGXJ9gOj9PmlKLsx+YdelZm3mzWFlOQSuE4Eze+
	 OlxdmiCRm7hIrKMvxIhAa3PnojoJeC+X4LqF9YPnuThDucEB2xBXmM8uozV2ReXreFSmr
	 UrVcJZswYMVF/OZCFpgc1iriEc7kO1NHowVWNnBTvKqmjGYZ7HKJZ+NzbjqvyatUQ6ntG
	 98NDV7ITOvWVoEK2BR4yKjMqURLT5WGQgSV6Ga5wOLellpweL9mUCCTuioeb/p0hgDg+u
	 oQBp3PaYq+eCXXTV7P5XoqEw7UlRM0MyNA2MFljJGR9ISK0yCzCMvr+gA49xSnIosYw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MKWuiTKg;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wIPVTrPD;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id E0505606A31A
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 14:04:24 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org E0505606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=MKWuiTKg;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=wIPVTrPD
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 0B3D1EC0439
	for <git@vger.kernel.org>; Thu, 10 Dec 2026 09:04:24 -0500 (EST)
Received: from phl-frontend-03 ([10.202.2.162])
  by phl-compute-10.internal (MEProxy); Thu, 10 Dec 2026 09:04:24 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm1; t=1796911464; x=1796997864; bh=xwQDuj3tfx
	pFc9Gfs5srAVlDJH58igNQEqmMDj9Mixw=; b=MKWuiTKgX36gYXcXR2XpWedKxc
	qIwopA08aUX+LX3MRKPZFYH6uozVYCPnjuHkQMQ+VoQX1qSxyUvh9FE1cax/yRVp
	iQXbYMqWRIdJnwlLM0IvYA0LhMfohyV5hcmj/zi92M1W0NAlyJfh4mcE3LhuAQtE
	Gk7jRG6Mr1jlG4SjzaBdANeTFhId0cJimwVmPdP/PJ+YhNlXwrht0Bex5M7ruPqI
	+7DVCGem2vNJPreQS9zKCVLKhKOgeHsg5QbHbdEo2tBauf0ixiCjHpdEFYEvbGHO
	JaC850YQHejy22UcZc4FT3qpliwRd4MdB0AdPS3v5nfXwRZlUJj3T1gREXyQ==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796911464; x=1796997864; bh=xwQDuj3tfxpFc9Gfs5srAVlDJH58igNQEqm
	MDj9Mixw=; b=wIPVTrPDTfjw4KPZGCshfr604NN9lKwKrjKpZZLhcgEQ6zkGqq9
	W+5rgtlyX4VtYYaPRh1b+vQNzBR5o6zO+tgrYkqaKpByvuzuiKFyLHeUPrmRtfKJ
	BPei4B63IFyOv2n2f8PL7qUTGD/nPJMrmHa84hbszSRM/97aYvWfts9UyieTZKQA
	JgX3b3K1s5aQLxDyIe+swTUXqWRbW6qOGy80KmsEpOCSONENN0DSuVYaLWrp6dWe
	/3DfOfGtkTpcncVJrQgDngZnBawSHRNobC/aiS6rzgHXhKESe5As/rIxZhqH+RiV
	olc/4wqJsd5l0aYS95NebOIi6d/NH9qlO2Q==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796911464; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FXHWDwjQ4wgpxTzoe6yJf6lDUNzSkMRCkov7Dr/cRn5j1Jw
	YJ5OU6d/3+s/q1ip8HeVc3JsOCqAfk6D11j6SMUIBqmNDS7dBcZzX5KebLE/prSJ
	dH+wbPUuyX1Xg5LW79IcvHMEBsKPr+dEaw3LGXLBoDwVwAYXZWCr8Jt1cmKlpOdZ
	/R2twbNMTGktzVuJ1YlaQ7dOfDggbgUskfy5lJr8e2FK4vApGa08NkygynQNR4+A
	UIIzxCHOEHtyuQpz2HQh4NW4hgnnDsLsgmLwZYabofKnqVinEX4+7NyVKjwLcZxx
	39D9czGsJFlbizDgIL1NtKyLnV0dKeD9yl4mksw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-disposition,content-type,date,feedback-id,from,
	in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:TUjnIhvnaEFmzVH4gxpfaOxwbCgM2I5gL7dqvxiWImQ=:ENulg1tDQP2nWiVyGnC5u6H66rDkW46+2nKqhsQs7S0=;
X-ME-Sender: <xms:Z7Eaa59wnlf9GXP6lqU-KsunuJpZeXR0vnw7HBGZEmHhkhJj1wjZ3w>
    <xme:Z7Eaa1LFCg6AYPQv0LJMp8c5oj9tM49f1Ko1hzzbeH2fBrXAVRExSmzULdicni_Hu
    _Yk1mGu5mDxhaTG8cR-hZ7-nBMtB4QE-NVc21O1hWV63Dhh0FtgiVU>
X-ME-Received: <xmr:Z7Eaa0a489_nUpyruhY3j9lzLq4JPG2kyXxusSOwwQFnUEWrG7MTvq7pKRBgyEOhgwsU4A>
X-ME-Proxy-Cause: dmFkZTEF+1iRu0t7jr5hQD6hzcxT2G4gmMSckI6KEwmmBVeS7Vz28nmGBu0/gtTBaIriRR
    XfuPM+857E1yuaRPLsMJP2H8twgm1v+4zBbvwNnl7GyicyPweokRmwwU1q5Ih8K+G7d9o6
    MUUYLj7ImQnsvaLF0TVoBqBorsoCZZb/xvRZ/IeskNfXzfr7k45dibtCcZF+ydY83e7xhY
    7cdnMXHvxunkHsWTNuW2dyNgYXImMwjm4tyZm8OOn5sI4fFza4xSwkMtb4ONuYFcUU3Frc
    bBE5IhYeEXsohS6v7Fi6qUIk9RBh9jJDEsBES4TOj2U3sy+cVbZAixohBM5izYG+ESP2Dv
    SvbAk2lWB2+M3/XtuVOJjJuNDr1NNcDmKplZSUS9sARs6oou7OUJtMeVOGC5ahgdtDezPk
    4TwOUJOT98DC0mzc65JwEOtTbIAGTcVJl+N05Szx4GKKcLzD2RhxWbRnzLywcgOoUoO+0m
    3vt6Qgluw0chixURo2Dcbok8v47jFc4I/T+lXZRzyVt3IjOaJ9F1mv+ZDse9n20pT1U1sH
    HFeDUh8CV6YTitfXucaKFixXp8DjaplP0Df4UYuSYv6iy8QVmnjU/jFNeERHo98fIsFx0P
    3s2w0U1CXM/iv7Vu/yjSv3K/OsjK3eQNL4LUUhrskEglWFTB1YrQj/Cxr0aw
X-ME-Proxy: <xmx:Z7Eaa3Ldps9rXMnAD0rFPFqyKu7Kkj7C_zDxH-XcA_nnamgYIh7Alw>
    <xmx:Z7EaayAxesCKvT6D3Z9OglPnU8yhPMgQDG-Z3zU56WGgcoxQT15GmA>
    <xmx:Z7Eaa8orO9DBIR1DJNyXikhPAYmp2ecQb4upkMmOxVTU2i6ceTyujg>
    <xmx:Z7Eaa9gqlMp-t-YWRWzM__psrXG_SeJoyDfQPwMmjTXRCF907Tj40g>
    <xmx:aLEaaxKK01K32Qc_Po5p3FgWw6dXYYyiSmmn8enf7x9iVmLouUrgGk03>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Thu,
 10 Dec 2026 09:04:22 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 1f0e0301 (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Thu, 10 Dec 2026 14:04:21 +0000 (UTC)
Date: Thu, 10 Dec 2026 15:04:16 +0100
From: Patrick Steinhardt <ps@pks.im>
To: Aman Ganapathy <amanganapathy@gmail.com>
Cc: git@vger.kernel.org, gitster@pobox.com
Subject: Re: [PATCH v3] mktree, bisect, remote: load the default config
Message-ID: <axqxYLyQCn-mb3pG@pks.im>
References: <xmqqwlpkzizq.fsf@gitster.g>
 <20261208222001.99718-1-amanganapathy@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <20261208222001.99718-1-amanganapathy@gmail.com>

On Tue, Dec 08, 2026 at 02:20:01PM -0800, Aman Ganapathy wrote:
> When core.fsync is set, the expected result is that whatever components
> it lists get synced to disk, no matter which command writes them.
> Implementation wise, core.fsync is only parsed when a command loads the
> default config with git_default_config(). "git mktree", "git bisect"
> and "git remote" never do this, so they keep the built-in default,
> which doesn't sync loose objects or refs. What this means is that even
> with core.fsync=all, mktree doesn't sync the tree it writes, and bisect
> and "remote rename" don't sync the refs they write.
> 
> mktree is where this hurts the most. A script that builds a commit with
> hash-object, mktree, commit-tree and update-ref would expect all of it
> to be synced, but the tree isn't.

Well, the message has all the tells of an AI generated message, but it's
not as bad as many others. But this claim here threw me off -- I
certainly think that the typical end user wouldn't use git-mktree(1),
but they may certainly use git-bisect(1). And I would bet that they
wouldn't be happy about us potentially corrupting their repository when
they use it.

So the claim that git-mktree(1) is the worst of the three does not make
any sense to me.

> diff --git a/t/t1010-mktree.sh b/t/t1010-mktree.sh
> index cecba55d45..9c17b6db4d 100755
> --- a/t/t1010-mktree.sh
> +++ b/t/t1010-mktree.sh
> @@ -117,4 +117,15 @@ test_expect_success PIPE 'mktree --batch survives a concurrent repack retiring a
>  	)
>  '
>  
> +test_expect_success 'mktree syncs the tree' '
> +	test_when_finished "rm -f input trace2.txt" &&
> +	blob=$(echo sync | git hash-object -w --stdin) &&
> +	printf "100644 blob %s\tsync\n" "$blob" >input &&
> +	GIT_TRACE2_EVENT="$(pwd)/trace2.txt" \
> +	GIT_TEST_FSYNC=true \
> +		git -c core.fsync=loose-object -c core.fsyncMethod=fsync \
> +		mktree <input &&
> +	test_grep "\"name\":\"hardware-flush\",\"count\":[1-9][0-9]*}" trace2.txt
> +'

As mentioned in a previous message I would have preferred to compare
against a baseline where we don't have loose-object fsyncing enabled to
verify that this even changes anything, and that we don't see an
unrelated fsync happening here. But I also don't think this is
necessarily a hard blocker.

Thanks!

Patrick
