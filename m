Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.154
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797456696;
	b=I85rWJdlFzsTpaIEbSYR+BB9hXUEbJx6oRd6v58qfu6Zn6WbnB4oi5UoFQ24xCr3Xbog
	 MjQSvp5vnfv6IMMXHFL1hiCFWR4zMySRPW7LTqd/5b79ekuO8hWBSehth/qQJExIE8YLX
	 07m3pfbP7FxMMIucbns9vKrb8BmpOOSK5BwPf36tHoE6D+eGTNRY2rBmWNx5Ps4r2h8E0
	 NHI3Fc8mwsEQpHOpeRxDuCSpjNNZTnufZYjvxshtAAa2mmWhF+FNaG632xjag707NEdoY
	 2yXuJh6aGdctwuMClGQLcXdv9DvZrQFmuiwxCTvtZ0NUCr5gtuca1z/SK3aROM9gV0A==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797456696;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=o93xF7YbFk7dKKesG5o7wPaEcl/c5yo8YYr/M/q4Hvs=;
	b=EBYbiZeMx0Fck0YRXDU8VZFiiUyt6Ol5xPqcZipL2iTAenTFqQ61O4R+DFrrfb7oXAXp
	 V01+q3aer2lRcnPI78poXhYLFJ6ab5E4bsgU4eNphsDwUZI6+NlaEqy4NCIKPO4VcxMhd
	 r5pQEbhwoXFdmxNItr5bGp9WtVeVjINTVQ2n/1upmRUpC8QYxKXs7W55F49kiC3XsA90C
	 Kw96vBjSe3Yi+MN6/qesCqNR9uW6ClaNvv+2WVUskarwm9KRjVluHuIw9Mf/c1Uv6bYyH
	 XCh9pB3McCRZ3NuJuJBnj27iEjA9ZtQkezlLMon/u4JScqvsfCgvv1KJ1tU3JH0eC1A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hWCiqyT7;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OPR7KMO9;
	arc=none smtp.remote-ip=202.12.124.154
Received: from fhigh-b3-smtp.messagingengine.com (fhigh-b3-smtp.messagingengine.com [202.12.124.154])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 2505B606A332
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 21:31:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 2505B606A332
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=hWCiqyT7;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=OPR7KMO9
Received: from phl-compute-04.internal (phl-compute-04.internal [10.202.2.44])
	by mailfhigh.stl.internal (Postfix) with ESMTP id 5896F7A00B2
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 16:31:35 -0500 (EST)
Received: from phl-frontend-01 ([10.202.2.160])
  by phl-compute-04.internal (MEProxy); Wed, 16 Dec 2026 16:31:35 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797456694; x=1797543094; bh=o93xF7YbFk
	7dKKesG5o7wPaEcl/c5yo8YYr/M/q4Hvs=; b=hWCiqyT7Eda0QjOwWpAceLXxhB
	bHPdHhpWeNfFeOmBujPloiT6tkuQL4Tfu8ouSFcC2bkoH5ny86OumYoqv8hq399A
	nxHP5EmriFuUIKj066f9Non6NYFminRTOca+JIvXQbUYZvH01TPY0vlAC9EONmUR
	+8W7xEbR/6vKPBz5mE22occ/tmxgOHNqSJT3Ggx+YUMCW7kYtXhhX77G/pVSDt30
	vqBzBZUHHy2H18wfJX1nJ5lX1HBt95k1c6EtQ32ZEWZGYbPlkQbEmB75BmgwKhLF
	ImFqGwgx94C2H7nMk3krOrk5ltfcW6HoNxpMxj1DF3iDe+MjpXJqeVDjpWUA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797456694; x=1797543094; bh=o93xF7YbFk7dKKesG5o7wPaEcl/c5yo8YYr
	/M/q4Hvs=; b=OPR7KMO9sOJTy113/O+6tcrc2OsK0kta0r3WpjrwDtPBtPh0CXT
	wD1i+padh2at+S3DCBH3nHy6Wc/kW6bCsPyhoTQpI+yCUuq2JrfA7uKxXoDVICWr
	HdiuBPQ1Dgy5ZVf59l0omSzGveKWbxgQP2LX+jfdRatagcp0CCMojpT9ttAusy9q
	12rYOqgGL3Ar1HebJ1klgIUyT/e2fqZ6L9AIonaqw8MjoLGVhaowD6rLcKPB0yNi
	SPTF6cJhnW+EbO2AOmwtToezGRYgIQeYQftQf3mHtonzSviqkb4tidRdwTroqbhZ
	M20nrVYEvNFOIi1seyCcrr9RTWgrWV7RrNA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797456694; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:JpxUJY7sxOfAowqZYdmEwpHxlxiRJDzdT0iXo8PqWXXHdLq
	tQrpC1XW0wh94rnhWBRVtt9CWxXf0pNnZbWfMYYftCiqMua3lhpe6y4jObBmdi9J
	cgwbMCvBUpiWJcd7efwIxl0e3WhPhh9hp9u9RY3ifMYS/nncLdnXgwlE7FoepSS3
	jfxwSkqzXbc6YLllwgfp4N2e9uudnwHJwlnjKwuIMjaRcYf+vUrTfG8Bngz/ZxNC
	cwlGOlRbPIxMJQ1pIyAg+f7z7Ttfg+V1OJxTSdsODjbTh1UCiVNRwGpzYLEoPAcn
	0YWavDEKO7PuH/g+aZDBovljkCfj39ZGbbW/bzw==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:OauvNgmHqYdMvVzg/LzE3RXrV9+Z0qxW4KWys0JO78E=:EuavaBLlfigRFVMkXNvPbiU5DwBSGAqJ49+KrulkAZg=;
X-ME-Sender: <xms:NgMja_fKm1UMkmCajMYgIHbq7ledaVcsX6U0TieuEpBmp8-TM69EiQ>
    <xme:NgMja46W1LADz_dP-tEXnJuEJYeVYr9rwXGSJ3ZBK3jMztcwrI2YaaSckSDZCVPq9
    _TRlr4QjJ7yzMEXYDjRDv4AkU2p_xtT_Bre6QaNfZd8ZGD3qYyMsQg>
X-ME-Received: <xmr:NgMjayUJc4GEgwXny3BI11vIt0DIh7IWi9LiQgby_9qYkAbe4A1L8QLAFMzJRU72gDsQZ2-4a9iKbrG5JB28CDkleDzEftfm0A>
X-ME-Proxy-Cause: dmFkZTFRyt3P34uUPwvo9k1jtjHEikxWultGOHswhww7vlhEKa6oCWxZ5spM8AvUcbDtNH
    nZ8B9mtmlq6TRLed3/bUoWB50lmTYHDR+Dz2TfHrDYwMf4HEp9ySg9WxmrfIgYn+L/mt7m
    sIeN1o+Gj6XLXF9fQdcxU/l3qMQC9URon5EH9o+142YC5N2Nbl0vHmu/p+00Jz6CSj2i7a
    FI+WZj5ILC6yIWxjVcl4tm+NLty7wGwIXacCCjDIG1Eiqx3YZqoA7Mls1ENZaBoh/4iaLv
    V00VCZ2p04paupiXv7M/gLKA9h8FRnQ00Hk7XheL5Iacu8cPbsU3h8CfGa6F1j0E57xjqU
    qnAig6Y0s6dYj9Aa4KrUZ3jcyBxt7nkBjVZ8Mc3AInSgjkMbMaXIiOOE/cfuAr14GE1Du1
    qF0sK1I7Q1U6oimTp7QoJaJeoE4NHCbRkWScihdbzG1muL6oux/oZMRDL4/l49vFNCuCvV
    4+PijANqKuf2tleXpIauZ9nl97Eh5JlhokgKxTM0s5z0t3LKZDR46ksSe7M8P6+RZqZusF
    AnMHZOpeA/+4QOb8S5maW51B1M/wpN1xvrwDQd9mmHHJsaYgU4tULDL7bvK5uirQKRBNS2
    UjdSPnVZM4qf+ht6UMyKk6v/f6aVsqsG4ePavPo4nKXWWbsQpetbGCZQhoPg
X-ME-Proxy: <xmx:NgMja36SO-AIZv2OqKaMKjDH59a7pnOIKfnQGbiK2dMH8peNjSxTdQ>
    <xmx:NgMja9pimLVnptkLx6A4jxLerKwO4KqfveTzAX9f8TE-YTJcNtX2_A>
    <xmx:NgMja6kR2vatMPvPI7CfztN_VXy7botwUfHtnSuDhCUI4jwwUsDt-A>
    <xmx:NgMja5PRi-rrP9qmEVUykqbWcMSeOiiEJo5nJoIS0WMwj_MzKQ6-rA>
    <xmx:NgMja73pKPjRFcPf_K57VrFYjyCh6icG83pnFf5CK0bxYOMy4MugU0QF>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Wed,
 16 Dec 2026 16:31:34 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Couder <christian.couder@gmail.com>
Cc: Adithya Chakilam <achakilam@nvidia.com>,  Adithya Chakilam via
 GitGitGadget <gitgitgadget@gmail.com>,  "git@vger.kernel.org"
 <git@vger.kernel.org>,  Martin Fick <mfick@nvidia.com>
Subject: Re: [PATCH v2 0/2] repack: write filtered-out objects as loose objects
In-Reply-To: <CAP8UFD16=vvkcxpdH9kBjYFZgf_ETmQtSQ8ZkrvH=7OojWni9Q@mail.gmail.com>
	(Christian Couder's message of "Wed, 16 Dec 2026 10:41:09 +0100")
References: <pull.2314.git.1794607911.gitgitgadget@gmail.com>
	<pull.2314.v2.git.1795571091.gitgitgadget@gmail.com>
	<CAP8UFD1Yn5wDpZDeuNrzprFoACBgCn2o=eFOakyUjntQkEqxSg@mail.gmail.com>
	<DS1PR12MB999187EE0AE14CA08F2368CB48C14E2@DS1PR12MB999187.namprd12.prod.outlook.com>
	<CAP8UFD11nF3BA9UVT0GBucRJ=p_cPRLArgidqhpvvQC+j6Taug@mail.gmail.com>
	<xmqqpkv1zj8w.fsf@gitster.g>
	<CAP8UFD16=vvkcxpdH9kBjYFZgf_ETmQtSQ8ZkrvH=7OojWni9Q@mail.gmail.com>
Date: Thu, 17 Dec 2026 06:31:33 +0900
Message-ID: <xmqqpkv0yksq.fsf@gitster.g>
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

Christian Couder <christian.couder@gmail.com> writes:

>> It sounds like --drop-filtered corresponds to "the destination is
>> /dev/null", and --loosen-filtered is "the destination is to explode
>> them as loose objects into the same object store".  Am I reading it
>> correctly?
>
> Yes.
> ...
> I hope this clarifies things.

The primary thing I was confused about was that it sounded like you were
hinting that we should deprecate --pack-filtered, --unpack-filtered, and
--drop-filtered and standardize on --filter-to=<where> with keywords
like 'pack', 'loosen', 'discard', etc., which can be extended to support
keywords with a parameter, e.g., --filter-to=loosedir:../archive may say
"treat ../archive as if it were a Git object directory and create a
bunch of loose object files there".  But you clarified that this is not
where we are going.

Thanks.
