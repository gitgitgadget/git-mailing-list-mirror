Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.146
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796449643;
	b=qUKmZjZRkXtJ5DuzIAOXm3742/GvxmE6Ew2muoabk0zfvCYv3krh90rgdhZ4BZJ8ldfZ
	 ysoTnN0URd8Mwsp3HNuxf80cKgyulMfdV+FA0pJMMEr3V9d4u/6bDqhPDz3GC2AnX49YD
	 VlDMAh6H5O3/HftGx/znIUTFib2HAjI+sUc93ICt4cgcCNzTQnNz+eGyodWPjQSgcR6Bl
	 klDNI0ReiCbbjURb9e8f64TwPkK/TJfqrFXTbdWSIJzVwmaCZkaSNTg4iaDSi0bdeXu5S
	 X/85cYFDXTBV/osUHSiU2J/yqB7cpKxaWjaqKoH7T+wiByjHXnxwQ4TIVQO06m+sGyw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796449643;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=6kreqIe8FpECVbNF3Tbf86FoX6Jm18EiQYBKE+js3ZY=;
	b=wLFma2nKR13OW+4pbVc71xH29/k34+i8N8xxoYzxGH9VAlNWmXazinzw0CBsBlZNxodS
	 q9YyXGKpGd6LmfWMWkKOGGhzUPjDdwWeKW9PiX3b/amEEnPGlGAWCa3UYJYPAKDFiEX0U
	 kDhVzAWPBg2AhE4mc47XylbzT2uHmqQ9D72Fwyp6SZ+YsQMaPAl1H0/J0M2qyoStqzIPt
	 NsK2yQcCKOAXBPJglpseksJrREm0/OrXYD2wFB22/5s1ej2nIwaKqaGqQhD/1JJofiplE
	 KUxYF5Inz85RwPUQNtgUw8acxDqsOdwW1hVdxfl88lg7XUiXZj5Zg3OgIWZGtqcdMhw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qQTlSxsh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gytD8xBu;
	arc=none smtp.remote-ip=103.168.172.146
Received: from fout-a3-smtp.messagingengine.com (fout-a3-smtp.messagingengine.com [103.168.172.146])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 64676606A322
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 05:47:23 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 64676606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=qQTlSxsh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=gytD8xBu
Received: from phl-compute-10.internal (phl-compute-10.internal [10.202.2.50])
	by mailfout.phl.internal (Postfix) with ESMTP id 5A55BEC0323
	for <git@vger.kernel.org>; Sat,  5 Dec 2026 00:47:22 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-10.internal (MEProxy); Sat, 05 Dec 2026 00:47:22 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1796449642; x=1796536042; bh=6kreqIe8Fp
	ECVbNF3Tbf86FoX6Jm18EiQYBKE+js3ZY=; b=qQTlSxshzv6HGI21K7UaeNEoCv
	ySnBZ7swKmGStflkokYvRLnqKmKuqednuBsQFeX09ylNDrvLwPvOjzTfiD6XlDHp
	f5Df9hCYIKuErqCpdf9rKDa4QKVUh9Q2OL+clfsuf9Shx6LvhLRIaJUc4ue7cNAB
	d74hKdPYp1strDlZ7rdOcIN7sT8x5fwc0Bq3iSJMmIaefFT1T+i/KAKF1m1fpRPn
	7gROBxV+ECMaF8Iw8/C5aA55fwrTITzeBBvr2nmHseH+aeLohju8PsB7iVM1luuG
	zNPc+wwlkwo6SZontIx1xnC06gRStR/95HF/BV99d0D5jSTzOO1/jiclICdA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1796449642; x=1796536042; bh=6kreqIe8FpECVbNF3Tbf86FoX6Jm18EiQYB
	KE+js3ZY=; b=gytD8xBukR2kuabC0LTw1/fBkbccdeXYXaMlYETAGirr+dXgTzr
	rLscdvieN8i0dgcJ1OFW3XZb/phHwPcSZMmjX/F10U47+28JiIZ56MsTQfVJUpLX
	eajz1XSNC9qpDJB0yxvMWMJOrYrcjDsZ46Nhkh//XqHSDeYrs/DG3ysKFEjmx1qI
	KsZaUz/bWCfbl6ELh4vcE19YNuEAW3fz2PgA8tLRAjovaSP0mYcMoiyi5L42WA28
	Pzn2etByvYlZZ8/yfJz1KOkniMzUjn4D2QZzjQOGEH5tkbWyaHW2MlRx20XPpBWn
	X8x6rsusgb6JkfNbM69HYEMUbayFc/qH9jA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1796449642; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:KI6qNAPkXZ9DqFNamHwpgvUewIa4sIggcMFGFbBbajvcnYL
	eVAjIlXWmw2mgWjImUvf9A7KidX3/Af799BlUCcDhx09jXkzhmcWUkn6A6wuIHuK
	hW24ms5mqylXPUFAwK86T24Rp+LEOgkOQb0bzsEslVgSpJg3i6Vbhs6hlDsRlGd+
	Tak6XcOoxrD5X+on/HPnB3nDFZ1r1eY5sUB/dKVPljAtxqKXAUVLAyrFfvGLiB2x
	Hpu83mwhp3tpG1CyaxvrGvxgJc5bOunygpCWYypQsw2B2vobqeWqqH75XDpLZiPO
	F/bSP9lIFRSzLJ4R7vxbbHWJr2jbkDDSuuRi4eA==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:iDisI50E6iFkbRah0IBqa/bX5PUtjgY7kRGoIcHK4yw=:ktpi52ljJ15KQVcvnLP3IKTu8qnFnX9jMtWByUT0Jsg=;
X-ME-Sender: <xms:aqUTa3Y1xMAC_5kGYH_Vcb4ue32uhrb-KXN9-2v1GffEmAH6cp1lKw>
    <xme:aqUTa9SthxMeY66Jya7w0gaJ6NVEPw941DgkamHplHkW9mqpqS5SLfPuLuqFjqPwz
    IEws_EqD2aK05g3ijDM7VpJ5nwR_mK4XruF8XNMtU7XOLaOAeA58Q>
X-ME-Received: <xmr:aqUTayQOdPGtixOg87XytxEgzxhCzyHrvOrWJK4NUKlIFH8sYXjiH36zYnWr8XtqqyvYsgdy1awvqr18suQSVYtpw6-BXSpN-Q>
X-ME-Proxy-Cause: dmFkZTGIIHnjbAUuLPzSETPpW1B16U4qQUWOL7UnSv5D5RwJr5S/zFs69Tg4NjnoUBxIpJ
    dFcuxUk9etiMRZ6bthttKS9mkqncSprqNQShHpxnBiWh+UxVoEt4qZI89n/zU2RTU6zSTx
    UBQECKJgPbOF8NeK5ozmOhWFLnnjF4JYz/j4O6vaHLY5ca9+jvprtjqlwAQh1I2brB5PKg
    8rNBP3zI7nVtK0v6uQiBmxkZxHKiV8P7vzHCzljcUak+oa30j5MeBjg1wiMR8Mk5j6CWj9
    JC7ijll7Qk6X8VPngqw1kX8bJwAyz7UqPrEY4hHuDbLAB2IB+qsa5zC5fY+Pi3HlmTaqb4
    ptC4GhKZKdYdbogrgM8FLF3cXpHX3Q2UdZwTrjWgQXF2gO2Igc1LEwgSXndLggE41/GnO0
    uxL5uy5mIE+MTxe7/gfVKzyuXVVpxaC2jwvzyk4IWR3kc4Msfx6qWmiTn4DLStJDJbovdz
    G4Pb9ekayS8uhwXVIQWQFw1rgfGiZeNKTBQ/ennhy0JQkwdjDPpf+Fzqust0sh3+eiZ1Wt
    gkQV9zleisSyyfXX3KYJKYP6sfWb84DsejhiJo1d4ptel5+Xu983lQMXyX+eillqaHGSuZ
    k4nuA5rjsD3yn1m4mI6Z8SP0asOJLj0i1oD6PAVShBvsPjzm4Tv3x1w5dxYA
X-ME-Proxy: <xmx:aqUTa5SH79nx8gWmm4StTSxFzHp37P0alXORtLjw_STF4KZEw6QjHg>
    <xmx:aqUTa_5uUYg235EKNcdpKmMNjeE2IdhlUJOnuPuQ72n81N5RfoDnFw>
    <xmx:aqUTa93PiM4CIPkE8y6vbKCgInSuaT44-mB-7xuJcTgmyCEhQL1sng>
    <xmx:aqUTayBX9nZSxNIx1ODdX3US3QR4ZtJNu9z84bL3gqE41-EZo3ovPQ>
    <xmx:aqUTawOjgf9DLsqRcvMAc2VKKTZ2wy-YvsLMkriJrkeaTpOM4evleNc4>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Sat,
 5 Dec 2026 00:47:21 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: "Xing Xin" <bupt_xingxin@163.com>
Cc: "blanet via GitGitGadget" <gitgitgadget@gmail.com>,
  git@vger.kernel.org,  "Xing Xin" <xingxin.xx@bytedance.com>
Subject: Re: [PATCH v2] read-cache: hash the shared index even with
 index.skipHash
In-Reply-To: <47be148e.6b3d.1a22b6cb367.Coremail.bupt_xingxin@163.com> (Xing
	Xin's message of "Mon, 30 Nov 2026 15:47:53 +0800 (CST)")
References: <pull.2337.git.1795701443098.gitgitgadget@gmail.com>
	<pull.2337.v2.git.1795858039529.gitgitgadget@gmail.com>
	<xmqq7bhwvdle.fsf@gitster.g>
	<47be148e.6b3d.1a22b6cb367.Coremail.bupt_xingxin@163.com>
Date: Sat, 05 Dec 2026 14:47:20 +0900
Message-ID: <xmqq1p7wnus7.fsf@gitster.g>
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

"Xing Xin" <bupt_xingxin@163.com> writes:

>> It is also worth checking how concurrent-update detection behaves when
>> both features are active.  Suppose a repository has both core.splitIndex
>> and index.skipHash enabled, and "git status" reads the split index and
>> later calls repo_verify_index() before writing back.
>> ...
> Yes. read_index_from() reads .git/index into the index_state itself,
> where do_read_index() records its null trailer in istate->oid and its
> stat data in istate->file_stat, and reads the shared index into the
> separate istate->split_index->base. Nothing touches ...
> ...
>> Likewise, "git fsck" runs read_index_from() with verify_index_checksum
>> set, so verify_hdr() accepts the null trailer on .git/index while
>> verifying the real hash on the shared index file.
>
> Right. do_read_index() calls verify_hdr() for both files, and with
> this patch the shared index always has a real trailer, so "git fsck"
> verifies it: flipping a byte in an entry of the shared index makes it
> fail with "bad index file sha1 signature". The split index, like any
> index written with index.skipHash, has no checksum to verify.

Thanks.  Recording some of these things, perhaps in a bit more condensed
form, in the commit log message should help future readers of 'git log'
when they want to find out what thought process brought us to the final
state of the code, I think.

I am still mostly offline, but will be back next week, so please take
your time sending in a (hopefully final) reroll.
