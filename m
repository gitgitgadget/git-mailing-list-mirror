Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797338608;
	b=h82kXZRBopVX5rBL4cf3Hv0iH8Qc/4ncpT5DehTvO2F5OELe+482TuG4tO3sTEZrRuFg
	 F3zimgDp3IX3qI55tGvBT9I4RXYhKjeHsD9TQEllVXr6vV6H6881AWT4d/NbipG1TqDNz
	 wa29oCrD5+CBWGmcvATTwoBHPwdEbsqxj8s8FqkSN2rWO+8rWjcNV9XK0/Ib2Q3hvrHLT
	 YRwikQgDouvVDMA+WnVNI1le46J5WdroLtKdjTWIoACts/jdXwuLSjeIjuM3n4ofWSaNu
	 zyFlELhcSFlXnXUJaC5nZLgRfDB8l+qqAGKNClszhP9wzR8f7Uez2tH8ghz7s95mkEQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797338608;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=3l+3lPVf+7/G0Tg+H8rgxmYEkZoQ5LRkPN1xsLK+QKE=;
	b=lWIhphTLMRvOC0uw8NQUtQmSuOaC9KcjeHNcHwbDMvEuJAQzWtOZ2HRl97bBNQ/wycX0
	 l01g4bUOkgS4uCW8psDozhkU3awyyQNHIwncF8B0QHai51Yl0ad7nupqK8dZbAlPggC56
	 +vqO/1vsgzwG+HdRVi7b4uwTMMdPubYzmpA0RSO/1DGaXifebK1yJow8ubvek7W7aiRJ9
	 zxDbanZIoHg10SqWTCkVEgdLs8MrFr34yhdeCmMMjbiEFRzc4o7tJyKHOlx4xp0NC99jU
	 C3sVxZbZq18UqhuDrF7sJmV3J+IB0M2ZIA9llZnsEJOhUUKnz1jLZltet1GtQU6n7og==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qsbQpAxD;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qcy1OPk3;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8CC46606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 12:43:27 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8CC46606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qsbQpAxD;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Qcy1OPk3
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfhigh.stl.internal (Postfix) with ESMTP id E322D7A00DD
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 07:43:26 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-06.internal (MEProxy); Tue, 15 Dec 2026 07:43:26 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-transfer-encoding:content-type:content-type:date
	:date:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm3; t=1797338606;
	 x=1797425006; bh=3l+3lPVf+7/G0Tg+H8rgxmYEkZoQ5LRkPN1xsLK+QKE=; b=
	qsbQpAxDO8+tHzn0v6fUQppRmEmlXrIpElRN4ODrQEg8N4ytTmq7LM/87Xtc9ObI
	B5Xu7Q3if4yA1nwNMebZs36WCWO87Z5QdaAUOUvrgDejNf6iHCQp5sJnjBJReEhp
	7j2DVs7yxDJwBJVRGBlMSSb2b5VBAgdrO8WgqeiATr7/p+Lt4xenCmi2juElxBbT
	QYH2eHubyl98El7JwraKtIMEUuhzTCfgcYjFg3CfA+hq9y0JB9Vj9CQyj/WlHCWa
	tEU3lsOd1E8RuLyKMNJ83AK8Nvs1RW3Sir8z3C4VNpTAVS7IqtoT9TRGTHKSz7bi
	W4D11D1oItULIlA3jeC02g==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797338606; x=
	1797425006; bh=3l+3lPVf+7/G0Tg+H8rgxmYEkZoQ5LRkPN1xsLK+QKE=; b=Q
	cy1OPk34sfN84U9uOsCCrZEfWpwrnitnzHpoT3uLhf1ykMyObOec06xNLoNZxXBQ
	Fudw/DNwcBZN3q3aTxAQT72MPRorq7+t7/TZEhAeOXqMnR33oHhhxAsnbDR7l95I
	QtNGcx48Hz7cL3wQkZtC4XONLXyIgvhHV5m4VP6XvM3WNi4mA+4buESCkxa8Y28r
	Zn+q1A5gxK5wN9lvRmY81YfJsnxnW49R4K9d9YrM8c9gx8NcwHg/SSQ4v/n9nWkw
	/zPet/k6Gl4s2I4ESaBAD4bl/D2zaA1HkujbDHCoj9+u2Eu4srNlHwwDffJj4gvn
	Sr0vnVItfNf1FjW9PZZxw==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797338606; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:G0xTq01JVj4zJFwCKdJX6oGmrPCOGHd/WyHwR6WtI1kUbMc
	1gJQo4EnV6TgPA3OZ2FMaPSXfbEHStgINVyN81mbMlk0vcXn8ChX0HRmhrPgEb/O
	zHZwGlhj0Ropd0+bPE5hsaMRT+hjPZhFfgs1VSW1jsWcgGdAC76mASaVMdBcxFR3
	0R+7nJatpKPvceEkCDONF768Mn6ylrYxjwjUcx78taS7l4kORzk3dLhwug/xGEAy
	FYjM8X/QyqJhR0dm7lTN9hre4H9cgLge2jxqP23Cj6xHbax3Uz8qrsFDxLE+A13x
	6dQxCb515w3yIDONMuT1zczpebYWiwGmfMVKqnw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=13;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to,
	user-agent;
Message-Instance: m=1; h=sha256:Wrk/ctfKDD1IK47HDx7FYuyloHYZLr7Q3vioBfh29mY=:A2fWFSxA32UFXfnOq9CBIJ9e4PgopOxi4CMokuWPROw=;
X-ME-Sender: <xms:7jUha_rHX9fk_kHVodUvYhrQovb8yOVIhYNiE7HHoK9LS7TaKMJIMg>
    <xme:7jUha4u8U3Z6ZBXxlyHKuclmZi08-YdEKz10Ym2B7nYYjlMnlNmbaxGLlt8VvUxCg
    iNWi373iddH61TfxCCP_DxMwMos4c_H1dO_XOryL8x-o0yLdeVhBzo>
X-ME-Received: <xmr:7jUhaybnvIoQ4JtgWRng8NPrQ9w1qRNj8WS85IbC-xIV6RnNRdGmQH9m4igHYHB-Vz3wUh-nJyOYVVdRgqDbuWsx7I_untDD2Q>
X-ME-Proxy-Cause: dmFkZTEdxvTwW9Kuk+BvKOXbdJVksfV4bO6b85ztXpHAisPQsyRcQyHfl7vvgRI609byxd
    kG5Pj1xX+hC9r6Yb6CaCC9/NTOszK1KjZ+Y0GuL1h7plwa0/hMXzlIHZHT8IcEtgv8Bwp5
    HVo8pDeCnX04Xx7zlBD/udk/xj90gqrGaqz5JqBUiaZkjFXCuiYkTXa2FITIg6a9q8sPns
    COa5P83JrnbuEf+UVWBpFp4vsd0nQBJQpcAcMgYuxUhw0w/hZIrFKJMDWlWuucdGK2lP9t
    /kfrNaJGDlphfb/JpANUkcr1fzTD5w3fpHmz33jsQNyyNikwrmlwfZy17vdG//CoyvS6Z3
    /DqzKAe8cmY2kSWD+mKwl3+80KlU9pJ6WyFlKjb6cVl4w20SKgdTTdG9sJH4fKEBP2Chl2
    qNhbF0fmWMx/Q0XjwgvAZEVINorAkhdHBrp0n6NjFAmlChCBGHxEPKgZG1c+/rpZFXDg6X
    WXNnb+y1peVy8pAE1p4hKTZyfDs8s3QPW5VNcZHTLGnoz+yH2NfpKK1lCidlzTeUY/eUpE
    mVig9AGX7Nr6/PXQ6Z/lL1F2Ifdv54kz0tg/Kv7eJXbPc1xrlIMenE/MHUxaCWazKDeXQs
    5++p/IYxtZJFppYS58Ukl7F72aKpk0owuEWaONFN/mgKxGgr9yReZ732hmxg
X-ME-Proxy: <xmx:7jUha_asC0oW6r-RCjUs6JYvn2rZFWQgkpjDtt17Mpqn4VmAdj1Eug>
    <xmx:7jUhazk3ZPPecZQOtaoU3OfB_E_AO4FZ7Pnbt0Rmao0FFCwaWwQe8g>
    <xmx:7jUhay23jOK5ttc5m1CweIMyZgoxfBseOi-BlBiJ4aDs2XGPLFJQrw>
    <xmx:7jUha728u0g8Xw0e5mkvr1vabZ_T3eKDJy22kp6DXWxSshkUcNhhmg>
    <xmx:7jUha5lo5j012aayehi2Ln-x6xpY_Smd6AJVhUPXkbJ8VHjMLp82EkJp>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 15 Dec 2026 07:43:25 -0500 (EST)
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
Date: Tue, 15 Dec 2026 21:43:24 +0900
Message-ID: <xmqqy09q3eab.fsf@gitster.g>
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
to type than a backquote on various layout of keyboards.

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
