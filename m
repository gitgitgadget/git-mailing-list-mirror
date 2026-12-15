Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338751;
	b=DCA24KvlFEYkFuQX/5YbV1+xAUlou1MdSDJ9HAiM/lbywwZAqLqgnAGXiCTNBo9Rx51/
	 2EfwJTXZaPipJ42pCxL1QBwY3rf9AWtiLvbId2ucW8Ubtf00emsQNyRZQUzOb/Fw3sIs+
	 ZtLv2P3i/U0kzq6JnZCgsQEzKEtEsapgDlmpa1nxqLmS6aIXLhQ8KJpbvz+D8hHYB3Bd9
	 oW7Vkq1BvEEP1DWZnJFuNdUhfC7g+IPeY6tWuLGqkg3PscMT/7vcm8bDKUSmzB55dfr30
	 uYz4NUWFUgxSw4rsidpJy7DVyb4eUbUYIt+c+qCo44jEPyXcAg2k302hsvvMLtHuz6Q==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338751;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:User-Agent:Date:
	 Message-ID:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=S1aJttqlaTgJj4t04VPb5mRIO8L+k9yiViafaxqK0NY=;
	b=HQcwIcPySUh02gOYdlQ2UcU3ZSRbVswtBDtx7oJhCFOwp9Lc9a4f00pGCalfhPQdyhAA
	 yZGlzGMaV644o704RC8cji9ymETIsDDVFBQWGv0/9WyRLzMUuqYz2pt1EgyJv7YN2MZ2M
	 osZZKwXQ0QrcAm3FpmyrngOrj7Wb2ulrjSFvWIlxXH7XlW+DC0eZ+gmbAuCX7Ww7G7GQK
	 fZUaKUpHTgYuEOzDM1N41i/751N4VhzXJgYuYo1zgocynmYeGYBU4SJ2octVH/sT5xHVZ
	 OWAnPPkqc4/jLFkFnVqLrN21FbVXP3jdLf8zTJs73QKWFS1CqnUNz/06N4qVi6OFJvg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PCyjuUWE;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gvrgWbnF;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D9D3B606A31F
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:45:50 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D9D3B606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=PCyjuUWE;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gvrgWbnF
Received: from phl-compute-01.internal (phl-compute-01.internal [10.202.2.41])
	by mailfout.stl.internal (Postfix) with ESMTP id 353F71D00149
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:45:50 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-01.internal (MEProxy); Tue, 15 Dec 2026 07:45:50 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797338749;
	 x=1797425149; bh=S1aJttqlaTgJj4t04VPb5mRIO8L+k9yiViafaxqK0NY=; b=
	PCyjuUWEqAO3a/kCKiN4xjaehdv1S6qEV9b5bRgl7r+7sGwU+GpM8ba+QQERF8wk
	boKlYJ95L47vhodjalij4hf1wvNuJtwu3NByz0S6mdaxFmShIwJcZ95y2QLZiDi0
	Aw3ZRPUA0ShurNe4ZX2B6KCoz2NsvT3pu1R6cv03YfHJUy3ry9cq3C+B3X6a0q62
	5XojCD/z8PJHZOyANLinqtunDO/bjm+ZrkotHSV+gnGKIObBzNSqymQEmBsV2uZC
	Qo1VdFPbeC/Dk692SJwavYcB04BoCqzbz5xdgb58n6JrtaNJpBPHPuXxJx8vjLJA
	d0XXZkE/zDwMZAUd/m5FJg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797338749; x=
	1797425149; bh=S1aJttqlaTgJj4t04VPb5mRIO8L+k9yiViafaxqK0NY=; b=g
	vrgWbnFJ4ENKgO4UUft2o0ErjO60CkbFJSY+WX6wCrflpg7VPbXdHSc7kRNkHaFj
	BI2AOshAZptcA75LLqJPtybeB6/WtTmiTTFsWsZonxe/iXnKdn1ia1ASL5tnUhQA
	VqjpJsBtGM7EwiIg5T7pR4AfbSTixP0m0jUleROPo1Mi+yOkr+6/BZa25i+gtDI2
	V1nEeETTtl4HnNhR052fHNlw3LLAtqenkRtQHNDqExcOEBVOYrw3bWFXpxc3KkOH
	u/CsA/cmF6A2+TPCFBE3OHDJMbio+J2ta9SJBywyTelzcAXc5/aTjIgqSrRugHmA
	+Erm80vmuF9HPhRAyBgsw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797338749; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:UljVf3NaoQ0RFSpLaetBsTO+gat1YAchqjzumIfjsU7X5sA
	+E5kVB63LvI/qeq5EZGl8pOoG9jRyw4Imnhd8o2zLqjUqf8H6Agl/t522MWBbWDI
	BwB5Khtx8Cd4+FKYOFDpRd1O5f2cVv/bNWi7i1I5msTGqdoaPla9xJu5T2Thl26g
	txuu/lw/SZdDGXVIJ6xeume0GjeROWJiwTmJAYSx14iMj0Wo+bSPaoD7cdclN72Z
	2Ql6DCOwzOqwTP3HR1H3aqOjd/exjkpNrnhqjJiLmWwLtOnOSDD7LbltjWPrK/hC
	/jgYKN6nFYNyn/bE1LVUV/Tx4loLt9sEl1Jn/gg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:jyWElyVuNt65grJarC8NDkFfqfftPLPAEQWlLEVRL6I=:9nX8hdk0ArR2193a4aqkp3xpabHNialsxAcaLtT3ee8=;
X-ME-Sender: <xms:fTYha8surPNMJWl_TkaveH04BvP6Dqo3YadNnzqnvG_7ES1wAFU4qg>
    <xme:fTYha4hJ5y1S0D4pHTYYbTgLyUk3BKNFVwEzJqIBpT9dowPqup-53NCMcp-BVgJmF
    k9nyK5GOi-0FIwubCZA9Qa6NdrKBe-RppxS3ab41Rd6siugQOSezA>
X-ME-Received: <xmr:fTYha988d6S5spXXHuC6PebWlQggX0cPyMI5gUHMrJabswZ8zcKhE__6vmeKs0kUWU6WwotA5DuWo9mOytBpwqvlVywZgyB5pw>
X-ME-Proxy-Cause: dmFkZTF7RO15C1EOZHk0bQGYLYxbnzgJyiossm9AQL01RkdR4yhcgv0HCGmLcV91vA+e0C
    qdLEgEMJ/Tgvvz9y2qpvr2UJFnoXu+Mn5Hk9J09hW3Wk2uVEAB12hFyoYVTkFThHVt+WDm
    y/1yeO5BL+gIkqIvvrGzoP5ztmPi3tUBG8FxzmzldIK0xzONbBHOiNzZNgLxYnOTrEMLVd
    tD1jAOTWnoo1gbazUtWgTIs5qZ+DhkN53mOVPjlF7q46uMWV81alkhZkCjgFY+eh+azdm8
    0j306RUmtpPuiexeFX4vAXR13aPpJ0e5YGHgjTvnraDL8UoviHh5O8wsXYEJW4D4PmntEd
    9Uq/YF04+3TzM6xaIF1zJ7F9sC882e0SBMWQ+mTRjXmwa05VJ+xK4QmuvQ7rEgH13CNsGM
    ZDiGUFaUeUKSFppM55NYZmaYgeqGDC3EOgry8Sm0oLvi8z8qSCaXdPv4IVr/QvACaH0Pyv
    sKeoPYgR8ZCpGEER7Bet36l8uDuRQu5aUJdBW5kuEfREYZb1Oz+xqhRopzHjgk8zkjP5ml
    UTu70YoHnp4BKq25i2suevDj/FgvR0nHfQ3KTixLQYjVsPgqdsbZ33NFimDn+AgRt5a2ff
    i/jgx2gO1j12Ur3B9lm/Bvz9fRSFWv3qy8aGE+Rn8zvS+WW3kZV17/0ybLfw
X-ME-Proxy: <xmx:fTYha7ti8huxAA_xu5IiohUM6WISF8d2x6DOerwetPPnS3jY5Wu3mw>
    <xmx:fTYhaxqaigEVCvyYqIlvnLJ5mhSUnXf_nyxXgSWQMJS6nFrBKVhunA>
    <xmx:fTYha_r2JqvTnFelGY27nZ0dOkdHPExcxyFXTCnjcdsyCB8gZ2Xv8A>
    <xmx:fTYhawYVt97W1p5uM5w88_0C50gwTWpPh47SM54DzlSsCE1t24fMQw>
    <xmx:fTYha7QyRfU0fkw-tukx8cXePywTnUXOUOcIiAH5xErDgyZpqB0WLpan>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:45:49 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: Patrick =?utf-8?Q?L=C3=BChne?= via GitGitGadget
 <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  Derrick Stolee <stolee@gmail.com>,  Elijah Newren
 <newren@gmail.com>,  Taylor Blau <me@ttaylorr.com>,  Patrick =?utf-8?Q?L?=
 =?utf-8?Q?=C3=BChne?=
 <patrick@luehne.de>
Subject: Re: [PATCH 2/3] t5324: demonstrate wrong parent edges after merging
 layers
In-Reply-To: <ayEFwNmbhxNDbbS0@pks.im> (Patrick Steinhardt's message of "Tue,
	15 Dec 2026 10:17:52 +0100")
References: <pull.2361.git.1797264867.gitgitgadget@gmail.com>
	<7c7f66507823dba76ec705bf8d9020cd3608f427.1797264867.git.gitgitgadget@gmail.com>
	<ayEFwNmbhxNDbbS0@pks.im>
User-Agent: Gnus/5.13 (Gnus v5.13)
Date: Tue, 15 Dec 2026 21:45:47 +0900
Message-ID: <xmqqtske3e6c.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Transfer-Encoding: 8bit

Patrick Steinhardt <ps@pks.im> writes:

> On Mon, Dec 14, 2026 at 04:14:26PM +0000, Patrick Lühne via GitGitGadget wrote:
>> From: =?UTF-8?q?Patrick=20L=C3=BChne?= <patrick@luehne.de>
>> 
>> When git commit-graph write --split merges a layer that lists a commit
>
> Nit: using backticks to quote the whole command would make this a tiny
> bit easier to read.

A pair of some kind of quote surrounding the command line is very much
appreciated, but we humans do not read Markdown in bare form, so I do
not see the point of using `backticks`.  

    When 'git commit-graph write --split' merges a layer that ...

is sufficiently clear, and I suspect a single quote is slightly easier
to type than a backquote on various keyboard layouts.

>> diff --git a/t/t5324-split-commit-graph.sh b/t/t5324-split-commit-graph.sh
>> index ac0b0de667..dc0e8f6945 100755
>> --- a/t/t5324-split-commit-graph.sh
>> +++ b/t/t5324-split-commit-graph.sh
>> @@ -766,17 +766,23 @@ test_expect_success 'temporary graph layer is discarded upon failure' '
>>  '
>>  
>>  # Create commit X and its child Y and write them as a new commit-graph
>> -# layer to trigger the problematic layer merges below. The merge must
>> -# reach X before Y because reading Y first would cause X to be loaded as
>> -# well and not dropped. To ensure that, separate Y from the new commits
>> -# by a child Z, avoid tags, and generate X and Y until the object ID of
>> -# X sorts before that of Y.
>> +# layer to trigger the problematic layer merges below. Any commits passed
>> +# as arguments are added as parents of Y before X, making Y a merge
>> +# commit. The layer merge must reach X before Y because reading Y first
>> +# would cause X to be loaded as well and not dropped. To ensure that,
>> +# separate Y from the new commits by a child Z, avoid tags, and generate
>> +# X and Y until the object ID of X sorts before that of Y.
>
> You only just introduced the helper in the preceding commits, so it's a
> bit funny that you have to rewrite/reflow most of its documentation now
> already.

;-).

