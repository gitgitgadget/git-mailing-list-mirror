Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797201696;
	b=omtC8b02qcZmXL8SpWrFueuAB4PECI2DHoqru1m4ShhQLLENU1+yidB7w6iNTLGlPEEq
	 86jq/sBoehI9kHHnONv5QPEm7WlvIHiZDhqssd6HKgFJR8mhVrPOt2bTVcefQH4LGOVYR
	 M3sP+YxLmE73MfCt7FZ3DY8nnKWj2V4a3IaECOBDqd3iF6SGQHS7bzKi/YPrDwRzvc4TO
	 3JPfQagFxaiQFe8KwqYPy+n4RvuXEHlH/hWkGxEKxS1DBIvojF3FaLClaz40HuKWRNjhB
	 BO8L/r8HJ3xAJkrqnwULtWhC9SSjTG37/QlHacqR+UEisvYBLNETyrmZ96uDS27HDQA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797201696;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=0TcO3DdicJIQ+vc/vdeqGLNSC1jRqlb7o3ZyCeaQ8n4=;
	b=Xpq4VPmejRhCAiiZZDvSqbkgFe4m5q9czY+7stj20u5bQC20kE3Yfz8Lcbq+/o5z7pHs
	 ozvmTIUv2FsHTpkaL8+SOlSySm79WEbB9xMSV8AzOrhhd/Zff/u709oXaOodR1Qdus6en
	 CCckkNk01dMTUgA92XbILj6LS8qHsoUT35t36Gl5IXrWeWOc/se+1Im6A/xN4rsfwLT2z
	 yjoeMWiYqMMNUf7skp7WwEmmRdmmZnEsYWqy1++LmjAiokhBp/l3fSVYzePaPlWDcyEas
	 CIaXWNApV8Sgmme6NEjbLTQ89pvNa6oynvRLLYGR8ST7K98+h1FVjYwv1F5iKXcI5rA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PjBrl2s1;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b="RznU/vwb";
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0DDE4606A31D
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 22:41:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0DDE4606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PjBrl2s1;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=RznU/vwb
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfout.stl.internal (Postfix) with ESMTP id 30A7B1D00237
	for <git@vger.kernel.org>; Sun, 13 Dec 2026 17:41:35 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-04.internal (MEProxy); Sun, 13 Dec 2026 17:41:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797201694; x=1797288094; bh=0TcO3DdicJ
	IQ+vc/vdeqGLNSC1jRqlb7o3ZyCeaQ8n4=; b=PjBrl2s14hYJjQJHxuWQRLpwU4
	8ge1hrsZEInkt8h04DEkzuy42MAd5mTMNxWiocE7SvZYfNdjikv4AE2r+GFWQxhv
	REjoQbayDaWOSCw23NVocJufGVHrplaOLfTD92azRYw2nM2jYKpdXJ1PHgxPHL/t
	bqtlcyCFNkupjU4ozBIAdKpl5Z3wCzEKQ08W3YXirD4ary5XekgKrZ2HnkRki+S4
	uFI8Yq9nUNS2QtOZ3Sf7Th2JRpHd/CK0fdrXe/Oh0TtDeFBb7HiQUynjfPKs2J6r
	u5ODg/xnCHxKWJPdJl1b0jzoITcvpXNSXUrsK7rDstnonVX9lmHuOuztkvnA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797201694; x=1797288094; bh=0TcO3DdicJIQ+vc/vdeqGLNSC1jRqlb7o3Z
	yCeaQ8n4=; b=RznU/vwbBcLiBY7RXbR1RpI1qzTmP/HVLvnP7EZkilJSWoCh/SF
	/hv/yiQHAfgqV7RVyhrSgzo5p5u9z00LTp+lyyW0WrQxYaxfxKOWCOQL7mZQlO1+
	bP+kWAte7RLfFR+VNErCLYGw/iP/5OOGjmki4L1eT11miHWxhU0FZrsne2mNJwV1
	E/rcUFTZudkaN8KodZrQkT9xLD0fHKe59JmUF1KKjgWeCn56E61AvPfjVAnOCwGd
	efGx19Nc15jNZZjGOAcYKPPwSLrLltBfH1SuQF+dO6sEp6oplJk40+0AFFQvfLSp
	MJBtoDf4c8gH68FOHr+sX4Ll6Ty4aMEpRNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797201694; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:rvBSiJKyXURn7AZWankSE+65j1yGQ7+J8wvPa06c0iJrnv9
	uNEZejVkySfZJD+8bJlY2BmSjCv98QpNrlsJNxofkBIhB0Cv2/loaRmonhFx05ZM
	g5L+Ut4pNdceuLdoVwBjFEexENRDquHxx6KRpI6s4UgO6pP7fZYU71Mwn1u0cEeH
	eKHs7G+vSe57VkgsdAuP38a41q5iA7OLxOBlm9fqxuM8CCRR4EKXbaS9RKqFnmk8
	3RJ/4uDgo47vk7HxDuvDp88Fy8raQ7M/QaZOCdbIwF2diS96qiVYpbqxX6NEJgXB
	uDz6EgF5tj9RsiC5xD78r/NNuatYJIeqKQRtopQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:0bZA/+3bDDAYDCiH3VS8Md/r7FURnoaXtpkH8NinWhQ=:jFCZ5ijnHfkchzuuFTZdmQsPV3slnNChpAWlZkIAHXc=;
X-ME-Sender: <xms:Hh8fa1EwqiULpgGxrXafQNvUMx4Jt5cZJpBHOkT_ov0ucY1bSfS57w>
    <xme:Hh8faxM_uNRAoExKBu09MgjTsYntdiF2hD05eFa2-7UwM0Mm9uJ7zSa1XISGbZxdL
    FSLYrJDvfeWGK2oJQL-fxjigKBoCCM4mDSdEehxW25ewlZNB4GqPQ>
X-ME-Received: <xmr:Hh8fa_d_tF1XWZDdNZCywOX2UiE4wKhK3B1b0ClfgId45VX8ASU-uqL1THs6nCEWH4zQPa6pWe9jpCINW0ppgX3v9fIqpNdwAQ>
X-ME-Proxy-Cause: dmFkZTF+er154tPID0TmCxi73gBKAS7mEwkTM39xuTmWydKF7+MeW7QQ+CWDi99pHWp3lq
    c4u4KkV8CT5glwakwBAjPjtLdXOMYbc9dCFZMyJ8r11C56rwE08K3LjN2bPoj4JTWSVwQF
    rmB8xMkigHvc76j5Oql/5K20fJtPmCvDuGyKM7FiG2L8Tx1h+Z/ZAv34o1vp49n5aXa2mc
    pD0CW9AAvOMZ3xyp1UOWTDaG0GcnqsEhNIL4UEYJzCH4IvS1XkuAWQMkk2Nunfq00U7dCV
    EsuMxey+g9OG+TKXSddGRD+mBdABGh9IB/gLNkjWeGJDmLc8u0Df4HNNXGQhueeFSRhFjL
    rP4sx9yyAtTAy8o41cZ0SaJkmptWgMaPrj36OdGZxUffH2wU+km/ZTFTxuv4Iivz94yRQ3
    el1q99hdsKsG7WC1QbiWbv6eI5RSAsViYBdf6vfMNXpESzPjmjT5S7zpzBtnlkSMbshaAR
    HAMi/E+FP+x4vkw7rw00S029hp29RA7HtUgVZO3Y99+REzd87PJjtjtGxF4C5Y84xNNZBh
    8N6GOmmsiRdXpryxXF4yLFTHGhYKa8flj2to/SHORPpL5Q1rW4jBbgr/W8zqnCRhkZPnUX
    3QF1YrOffh3omiIsC1dU4gruX7186Sid0k/gqITxVKcSVOFs7Q4bfQf4Zimg
X-ME-Proxy: <xmx:Hh8fa2uQJ8DseeYkmot9jl4rYlAQWTUaN4HfUsUnK1CVfJmAt_R5Aw>
    <xmx:Hh8fa4lcUn7MecivrrJcIihy4EUYSKylMuLHly1nLruFzZdrytUVDA>
    <xmx:Hh8fawzWfOhjixdv-Pc7Z7ebiaAtAgB_ArEwO67l6GQx_r486ARsWg>
    <xmx:Hh8fayMzvzb8Mla0BwW2pANHJfYaC8ni82nRezsdMkFreBzNev1uFA>
    <xmx:Hh8fa1-G65g2aToeb96giLE5U3AccnrTPt0kR-Gs-iXzym8jlOfXir5Q>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 13 Dec 2026 17:41:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Yoichi NAKAYAMA via GitGitGadget" <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org,  Ben Knoble <ben.knoble@gmail.com>,  Yoichi
 NAKAYAMA <yoichi.nakayama@gmail.com>
Subject: Re: [PATCH v3] submodule deinit: handle regexp metacharacters in names
In-Reply-To: <pull.2340.v3.git.1797049157633.gitgitgadget@gmail.com> (Yoichi
	NAKAYAMA via GitGitGadget's message of "Sat, 12 Dec 2026 04:19:17
	+0000")
References: <pull.2340.git.1795989773.gitgitgadget@gmail.com>
	<pull.2340.v3.git.1797049157633.gitgitgadget@gmail.com>
Date: Mon, 14 Dec 2026 07:41:33 +0900
Message-ID: <xmqq5wwwkdlu.fsf@gitster.g>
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
>
> Change the arguments passed to the internal 'git config' call to
> retrieve matching configuration keys without including the submodule
> name in the regular expression.
>
> Signed-off-by: Yoichi NAKAYAMA <yoichi.nakayama@gmail.com>
> ---
>     submodule deinit: handle regexp metacharacters in names
>
> Published-As: https://github.com/gitgitgadget/git/releases/tag/pr-2340%2Fyoichi%2Fhandle-unusual-submodule-name-v3
> Fetch-It-Via: git fetch https://github.com/gitgitgadget/git pr-2340/yoichi/handle-unusual-submodule-name-v3
> Pull-Request: https://github.com/gitgitgadget/git/pull/2340
>
> Range-diff vs v2:
>
>  1:  b684bb3518 = 1:  b684bb3518 submodule deinit: handle regexp metacharacters in names
>  2:  57be79b113 < -:  ---------- submodule add: reject "." as submodule name

I looked into detail at [v1 1/2] and [v2 1/2] corrected all three
glitches I found, and this round is identical to [v2 1/2], so let's take
it as a standalone patch and think about the .git/modules/<name> thing
separately.

