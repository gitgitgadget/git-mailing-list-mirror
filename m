Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.151
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795979737;
	b=iuKFa5M9Fp8t9zT+Tt54PE+5WbtgzJFGzVxr9hrMZH3aWc0qSk2ocQSdXzLU910F/EkF
	 YNOi26hPOcO+ZsxiPiOWpyvjSC54iZbaSJSFIAkk/s462GDVhXTyb68/Jxw/3J8RL0M/2
	 o6GbJ0T0VpwAOuRJ+3yzTWZEoU1Dacho80jzn/QK32MznoKu1lp0jUpLnAUFB1QaGNvnE
	 JxU5WSaJiU+tvk0sHTWUId1wOGCFbWqbFbVQj4JM7V15zvZGmAS7g9FQ54TFbvKRNVh5C
	 Xmos5qQ8jJdywdD8JHcBE8SXa1e+R6CqOW31bSP6AW1SJk5V5/JBRq6KfvqLGmRnFqg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795979737;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=23u9ND2Jv76+XYODyK3AKceDQw8d754SDDfqsXVoJkY=;
	b=QmOSUa+k+w7baoRgxU9sMjNXOi51jG8K8RL5J86nh3UQO8fJ0HybFkDBVqUsof7dkVde
	 U3zV+2RNXOSb5dlRrB+winj7I2MN/mL4ciMW+mcnox3ECCPy/MIWOxh/GOTAUlavNwL79
	 9dBnwGuPcyFuUqPdidsPYYTiWWiMU9S6YhtDr61llHKAG+M9Kjka+q62oQV9xDzQu8iJ5
	 dMP24AvHdvJr5XG8fSJZd43Wd9RbjNHpIV0qdYsdtBdIxEeTFAZl1NomJrZmcSM3RfkB8
	 LwcgRMlIfIQJChCDcpWbGuzL83/VathxJaZMgPs7UuGacps1IeQ0swshb9FmuL6QJ6A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=aAbEU3zx;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=LRm3lPgp;
	arc=none smtp.remote-ip=103.168.172.151
Received: from fout-a8-smtp.messagingengine.com (fout-a8-smtp.messagingengine.com [103.168.172.151])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 052D7606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 19:15:36 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 052D7606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm2 header.b=aAbEU3zx;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm3 header.b=LRm3lPgp
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 31B7CEC1473
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 14:15:36 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Sun, 29 Nov 2026 14:15:36 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm2; t=1795979736; x=1796066136; bh=23u9ND2Jv7
	6+XYODyK3AKceDQw8d754SDDfqsXVoJkY=; b=aAbEU3zx2JoO6Tyvc/Cp7CB6LV
	JhNOrePzERBRNxk53jb1QRwymVvnUNYtpCswEsDhq4jEB2ggJD6+9KEmJoxddTIv
	kcIcwq/DGmMrc2FXs3wNIc7+sFugiaPPYXlFOZtUPjNxr7weUKD36muU7B47gBFo
	BAZw3P1LMOqgjOYaKJpagc7mhjx5vu0f3K9H+8t7IeAey+fV9UOiPeXOEcIliTrw
	dL4w+HloybeiVhNoiG/ZnUZBbs1gQVw3RfncLXzeSy4vxEaqkMagY5EEE/EEKcBh
	vMkve4jVjyjnezZp0dhnRn9YTWQJah665lQQa0iIo/j3pMdairA8NYRHQ3jA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm3; t=
	1795979736; x=1796066136; bh=23u9ND2Jv76+XYODyK3AKceDQw8d754SDDf
	qsXVoJkY=; b=LRm3lPgp0GeiQt7aANgsGq40+Bkb2pmRDmCY2wcfWEfe8vocwQL
	w3jM10JOpWU9gitpPrXJHbt2BY0KsoBp/o/rgT3lJwAPxjn3BEuRS5oo4H+L7eSC
	NHY8CQTBDY5majYXXlImJYlKWBe+omZXa+IjLx9mzZ3mO6MwMT8yuxIyQJZJXgNm
	49D48H7SVA4RJkRXH6w17xRAN1zB/BsieiKlKb8VL1mc1nxIx7nHWb3m2jDxAwXB
	TPgOrqIXy3jRw5nkZHA93hIz/2e9TRHkF1BQ51jKDNlFp3rernQ51pmMF/xD1wT1
	asMHAUUOu2m6LpAyBfPlvNgdFN1VebXCUWQ==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1795979736; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm2:rsa-sha256:BOlJMCbuyk4klDKl0U8WpT08uj8cykxBjRVfTWcQ8ZhkhoN
	N50MhjRELkEFaJWKNtXJ7vKLZ6142mD2UwkdHJxnsBDpCv6kcAEck5G6Q13+Gp6e
	FNtYklUyhA/C4jDZRhoGQoBCO/8e9cD1plYof5mZ/QlNurfntiTAv9rqN5zYrGpw
	fmOU0HHBwfBsM2StuFDxuQfhe1k1ZUc0O5UsXMnuwhH8StOta4+9DVp0d4MVxCq2
	XNMhk5uWPRJ7kDkb7bWhhTKRcLOBqk7gO8f2kYa+RCOl/zbef9VgYWEj7nsUG1lY
	EQgp7cJvWp/9jiWmT71Hdwk9powJh9IQtFtNVeQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:B/aneZ4D266RFnHLulzgjOrd+HrjX9eMc1yrR6Sm/R8=:JQa3tL43l4FOODLfN4uelRMtgpW7q1x9psSDXUG0N3o=;
X-ME-Sender: <xms:2HkMa-ritQiGxtjzuTP3WhCaLr8cow29MbDo8yo4m8m0tLP8GbPKsg>
    <xme:2HkMazjANFarapuAgQ5-w1_zHr2qjI4Gxzv70cuTCM61j2Oz9zz2Zis01OGZgjwiS
    LPquHpiV-7c_5LDQZuAlDwpIqziKSZEwN2WXYwLbM8FYv-X_A>
X-ME-Received: <xmr:2HkMa7i62n-Yx4mYpJQ3t49HXogeptT7ZMEoZmy5tOAKQj9aGApoe5VjaIuRIQyyXWIIXreefCJkblsicNSTDJ_r8P-nqwvEFw>
X-ME-Proxy-Cause: dmFkZTF/3dYNkKTZ8PnxZauAx8k9Tgaj/IMzwn/al0N3jaZVkvepvcThkoLTu8n/gtOMsI
    MZOavwvZioNLGq/mqShfm3yaFXB3pyrIooTU92JM+jVro672Hf55Lo52T8SFwjrScUMjb0
    EvDpYTMHg/R1RESCVBLJh55qekH3MEnwrxUmpFD0+lmsx5JOZRIJrHNxE67S01QD/9zdbK
    vjEprVhIyq74WofltBwEU98oNXM/6yvvSGOM4eEjhNjrvfHEqJCxD1q7tHArfGd6L0quGv
    ZpLhpmyzqTJiWhSlU3ruopQ9SvQ9iY7LyE3AbIYbaup2AcDFwer9gQLDANz2fpXM7Pqxt0
    zRIuFjXST6YbWZlEey7GSQ4hefCgCxRkezz+OMlEpkYhn2iV6aqPxXj1sZ2T8xxjTKl8+z
    wpIu7pm5e1WQhmGvEz80/GS2F71IhGzg9jxNQOdNKUM7wz8ZYQkghtujLK9Y22MeomakXU
    3zi4uqYNL1zngW/+EMQgQ3RQ+8bpsUUtNuvW+XhzHFyDhBQp45NsZatiVxqKL5bktiBr4d
    YL3zPS7Kh/3TpoXm8BhjqUDXVjOlrA88if7Rl9WSHkuCvxsBCukTKYI2j0ccH+i7Fql95h
    c1WX03PDriQW2gvaybIcc5FFc5sWxK2KOeuVY1fZ/HA4yvOkFx2froTA5/Mw
X-ME-Proxy: <xmx:2HkMa5j6Iyt8KVYpux183woLuGTpiLlKpOo99VUQsGxE0RIb-nIH8w>
    <xmx:2HkMa7L_q7o7YCnjM3IN6mF6-tqys7kiu3ARSikKO7BRdgzZ8sGU6w>
    <xmx:2HkMa4EkChtEUFNGSTxmFWqE_7K1Jofg01XsKwTHfKva-Eqc0c5Uow>
    <xmx:2HkMa_S4QnvQi_6kVT_-ihVhe3tBHXdq8b1PaFuKqGRs_IAv9AehYg>
    <xmx:2HkMa6DdkSnG1YoRGZuOSK20M0yt_YeJQoHhrHLl8aqnbj0xiamEXeYo>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sun,
 29 Nov 2026 14:15:35 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Phillip Wood <phillip.wood123@gmail.com>
Cc: git@vger.kernel.org,  Jeff King <peff@peff.net>,  Kristoffer Haugsbakk
 <code@khaugsbakk.name>
Subject: Re: [PATCH v3] var: add GIT_COMMENT_STRING
In-Reply-To: <e3dcd520771325cdb376178b12ff9b9769f72cf7.1795969120.git.phillip.wood@dunelm.org.uk>
	(Phillip Wood's message of "Sun, 29 Nov 2026 16:18:46 +0000")
References: <fa8b80af26481e0dc96fd8f80f3c7ba84f60f9d4.1795516651.git.phillip.wood@dunelm.org.uk>
	<e3dcd520771325cdb376178b12ff9b9769f72cf7.1795969120.git.phillip.wood@dunelm.org.uk>
Date: Sun, 29 Nov 2026 11:15:34 -0800
Message-ID: <xmqq7bhvh2jt.fsf@gitster.g>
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

Phillip Wood <phillip.wood123@gmail.com> writes:

> From: Phillip Wood <phillip.wood@dunelm.org.uk>
>
> Since commit 9ccf3e9b22 (config: add core.commentString, 2024-03-27)
> we have two separate config keys that set the comment string used by git
> when creating template commit messages etc. As that commit notes, when
> core.commentString is set to a multi-byte string, it can be useful to
> keep core.commentChar set to a single character for compatibility with
> older versions of git. That makes it awkward for scripts to determine
> what the comment string is because they need to do something like
>
>     {
>         echo ' #'
>         git config --get-regex '^core.comment(char|string)$'
>     } | sed -n '$s/^[^ ]* //p'
>
> Add GIT_COMMENT_STRING to "git var" to make it easier for scripts to
> determine the comment string.
>
> Signed-off-by: Phillip Wood <phillip.wood@dunelm.org.uk>
> ---
> Thanks to Junio and Kristoffer for their comments
>
> Changes since V2:
>  - Fixed sed expression in commit message
>  - Remove quotes around "git var" command in the documentation

This iteration matches what I expected to see after the review of
the previous one.  Looking good.

Thanks.
