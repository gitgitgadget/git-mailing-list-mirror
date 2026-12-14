Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=103.168.172.158
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797257639;
	b=lo/HlZRf9kUo0p8XQZ62PbrHmz9HhNYuAoQ9LhgyUVl0lUMvQAhp5I4W7c6HyS+WmJ56
	 MIzp92cmlKSp3S/wmBwm/Fff2lTsYSsRmSSYDgbAbyE9giTTvWno8R43srYi3qOK6NYr3
	 sjgXQ3/4hhmonFBfVfQpxp9kL3OKxKEv98SbwWerQQYDMeuiyC9CD+fQc1bVVDVuX7F5b
	 btUyFJ7nPLT4JnGUuLnp+Rn4C/3BQ6OpH9Fd7opvhalRe14vhWQZCv26Wr6RTqK/bSKMq
	 kStzcz9RWKW+ZUqKo8idAAv0ZkhoNF0x4dPib0G9j1dt+q17lHOnv+eILOng/lunpTQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797257639;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:Received:From:Subject:Date:Message-Id:MIME-Version:
	 Content-Type:Content-Transfer-Encoding:X-B4-Tracking:X-Change-ID:
	 In-Reply-To:References:To:Cc:X-Mailer;
	bh=q2lv6Zr4jh7+q3sr/aRQnjequPFUlr4WPL1I093KCpA=;
	b=3AghACjcFvJcqQjQJ5b1Oy3fWhRRw39X2Xa5whTdLXnYQGGJ4MrSn9mVWivTvBgoW05i
	 dxBN1UyV5Qk8BE4IEs8CxJVq9bgdiLkFb9a3x127bCyeqa4xaIPTJPKMF8okamDLmQSiD
	 tuCOgT4Cg6JDs4EF0ZqRS7iFGBtZlTEuS9JbS5L0c/HU/th9j4V6p6ZwJKirwvGQbPTUU
	 v9ZBhkXKDi8jxJbIYhgBvR/ZYT1d1yapKsVYORF4ZMvj0Z1y6kptGlKzOgx7T5bRfkRPh
	 8dRAz93R0km3mvqMoO3kJao6Xrnd9oYCokP4uNbW93B4ohqYrQ18R+RRG6tNIscXHFg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pks.im;
	spf=pass smtp.mailfrom=pks.im;
	dkim=pass header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b="Pxbb/CXL";
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lp6knaOm;
	arc=none smtp.remote-ip=103.168.172.158
Received: from fhigh-a7-smtp.messagingengine.com (fhigh-a7-smtp.messagingengine.com [103.168.172.158])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 59F3C606A31D
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 14:13:59 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 59F3C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=pks.im
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pks.im
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pks.im header.i=@pks.im header.a=rsa-sha256 header.s=fm1 header.b=Pxbb/CXL;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=Lp6knaOm
Received: from phl-compute-02.internal (phl-compute-02.internal [10.202.2.42])
	by mailfhigh.phl.internal (Postfix) with ESMTP id 9A1DB1400272
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:13:58 -0500 (EST)
Received: from phl-frontend-04 ([10.202.2.163])
  by phl-compute-02.internal (MEProxy); Mon, 14 Dec 2026 09:13:58 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pks.im; h=cc:cc
	:content-transfer-encoding:content-type:content-type:date:date
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to; s=fm1; t=1797257638;
	 x=1797344038; bh=q2lv6Zr4jh7+q3sr/aRQnjequPFUlr4WPL1I093KCpA=; b=
	Pxbb/CXLuUYmbZQBM7F2B8Ph3C1zKSAvHjhrQur9xiCMy2MUnPInZmw9Y3NTS/ns
	gavtbZeiZXwMplVUP4Q6D0rZQHtRqrrffWhp6J60Ni8XQncpClgZWr8QM5sP7YLX
	1f3a3zwFqueu2oT0vEysOQ8nE+CJB2vwMijBpfUxyuX0zZfiJR7IRs1iC2c8lcOx
	3+ryFNuyQa+xfDZDVD00q0Xqngd2/bvLH9QA34m0JAlzdS4iDa1JaADY7Nylv/Ho
	ZKC7guH93zCv1SyUzFQ4/VKdSCeo+fZazgbZJM6t9uGh270Jf/w1hfjXuBimP9sH
	gKhXNCfMawgxjD6fVWxd/A==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-transfer-encoding
	:content-type:content-type:date:date:feedback-id:feedback-id
	:from:from:in-reply-to:in-reply-to:message-id:mime-version
	:references:reply-to:subject:subject:to:to:x-me-proxy
	:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=1797257638; x=
	1797344038; bh=q2lv6Zr4jh7+q3sr/aRQnjequPFUlr4WPL1I093KCpA=; b=L
	p6knaOmmvZICgM8RXeuRxtUS71i1gjMS1bjv5fcf79QFccAhtLV60hVuGCnH5gYf
	lt4GVQa7At78NAHsB3a3GWtWkeeJsNTfd0d2mGZRjno247Hgg+TVqHwXo+MmjwWE
	UOE3WsECASGy8ExDE5mU5mW84+dyYJ+TObHolX5mx0OdwnU88fl0lNf5zbkuRC8C
	8JIv72BfTz3/zFsV3iNvxryKPyFc2NLReN7QQKKTQYdSVUJaMOUxcNSryQiowwLz
	oH39hgKipkit2hCrnL9IbVxF5AiXVfOOhfQHXgo9t4i9lY8Wc0Xe5zrnRvIPMbWe
	h0GAyhuMwqS9TQD2hCXmg==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pks.im a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797257638; d=pks.im; mf=PHBzQHBrcy5pbT4=;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:FpaZ8naoJfQIuTTovT125QfnDVNaFUkSbSm7+O98FvdREUx
	L58ncVVag6VNt65HHUToy+gUMxusP3qXfdeiXQCKZVigVSn897NPB0+ks+DYmSYl
	vCBX0eaEkHBVrmZbwnujIglYu1g/+0JppSfGm3gOdfPYB3Gag+tzRxfM+u2c5hzl
	UQo9H1mn6h/nqcgE/N/NZ8pBmvVcZNgUFbEtE7aGR8UqMe78tW2tCgbuQpuH1P0X
	e16bDsJLOxQI1fipLPjaW4vcfZWeN/hddOxHn9idO9P5IyJssxuKAA7VznT22mk2
	7w7pZrjRq9KWJa0x+w1wZjgnUI1AaBz0wW7sqFg==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-transfer-encoding,content-type,date,feedback-id,
	from,in-reply-to,message-id,mime-version,references,subject,to;
Message-Instance: m=1; h=sha256:mrPcVxAi68arOXFZlW3oLGxxqW6zhxJ6bVnSdN+ZueA=:MUVtigQgiO2uCtR/gyx9NMkjk28oNg9VBGpIJAHoib0=;
X-ME-Sender: <xms:pvkfa3iRwzZwF17a2a6qtS4FsFnB32hQFBHPxExRb1gPFWoKs6LTUA>
    <xme:pvkfa7e3aOIbgjbD25PLDvNwjmXiD2dvL8XWAk4jV9mvvwG5N4QsrGWBPOnSYrD3K
    UUt1wJbrDL_pIo20Ntnnor_WBHI0rYoEEXj0_f3Dx9DTjZJyVJD9f8>
X-ME-Received: <xmr:pvkfa0er1r7c6kJCMUTWYKYx89giPbzZR0SEydtpMnyO_EHYELDaZA>
X-ME-Proxy-Cause: dmFkZTEzt1GzfxcWrgvz36DhAbbd1u3cZWk0lR1k2zWnBwtBw+ocncecCS5Vd7fc8lkyck
    H3ONRWcPr+XyT1+aDXxlPG3vEKbL+gdkhjr+N8KhN7roZA2UiPt65H61IWvzNBA3+rmW2Y
    Yc5tcsuWvCCCiA3XYxSK3htnmVInTYxCnoKU6fX/AKqAAR4QNIo3+F3ri4r+zTWd7vSeIE
    w1GJZXQnMlaGedCrw3xQ5N9Rrdaiq+hAHqOrX6/WjnhHTCjjjarp6kI11f1thXMQOd5z4H
    V5BNbCnz6LL9dksRoCKTX3X8DsslBTPdgp+7kcoJehyQqoYZGI3ZiqISd/0UNaNwmIUUUl
    oaHrlA0wjwqjUkqrb0O/YjL2V75fkFLYAvpIfb2Ugz81pIS2aGx6lWEIMsHpMpCJOGqAQn
    ZiVtpJmg9iUFq4aE1Q+0MykfVerJyx7dgs8/WWfqcRklVSWa0AAecm1fhcUI8lZEb8P+IR
    IvUtSXeLRyeXHxn/oiMDkdnM5P35JclzsnTwOdHs8Ho0Qakb2pHtatxNXStQo4ISmBqXLZ
    M+PStNk5dORA4aHxTiuVxIvNlv9H99/0JQHYt2z2YSBqCjPu4juapS6iEoE/IsXabfWUCD
    nJP1WDtHqYc4wf8e87ehFwrq4oXlf2t17xo62+fkWQmNJfwgqcvSkCXV0ndw
X-ME-Proxy: <xmx:pvkfa986h3-J-O81MbRyWaKRJcQIEQNuvwg8VlpZ9i4AqvVxDBPQgg>
    <xmx:pvkfa4nmbd3PMloZzJMKlw0u18crCeE_coT--TSEY2yverGVKhEQgA>
    <xmx:pvkfa3-_x2N9GZ3jzSUA-JYr0yLXAiTB2ef8pIdjwol7MCThn6GqzA>
    <xmx:pvkfa-ms_woiSe2vwixyNJA2v1fgmMwvgipk3OLvAL83mh6wD8qrsw>
    <xmx:pvkfa7eMrfGLM4D5WRd_HoFi-DOa5DtuQvf5JZvdEyPteN7_DPXwGsgB>
Feedback-ID: i197146af:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Mon,
 14 Dec 2026 09:13:57 -0500 (EST)
Received: 
	by mail (OpenSMTPD) with ESMTPSA id 42e84d7c (TLSv1.3:TLS_AES_256_GCM_SHA384:256:NO);
	Mon, 14 Dec 2026 14:13:56 +0000 (UTC)
From: Patrick Steinhardt <ps@pks.im>
Subject: [PATCH v3 0/7] fetch-pack: honor fsck config with partial
 fetches/packfile URIs
Date: Mon, 14 Dec 2026 15:13:50 +0100
Message-Id: <20261214-pks-fetch-pack-honor-fsck-v3-0-dc9578082a01@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset="utf-8"
Content-Transfer-Encoding: 7bit
X-B4-Tracking: v=1; b=H4sIAAAAAAAC/42NQQ7CIBBFr9KwFgNoW+rKexgXZToINpYGKtE0v
 btQE+PKuJuX/HlvJgG9xUAOxUw8RhusGxLsNgUB0w4XpLZLTAQTFResoWMfqMYJDB1b6Klxg/N
 Uh3Tyite12JcaVEPS/+hR28fqPp3fHO7qijBlYV4YGybnn2s88rz7pxM5ZbTppGSyBNB1e0zbr
 b2RHIniS8PZL41Imq7CRoLiQiv10SzL8gKCDY4wGAEAAA==
X-Change-ID: 20261209-pks-fetch-pack-honor-fsck-16177245fcb9
In-Reply-To: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
References: <20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im>
To: git@vger.kernel.org
Cc: Justin Tobler <jltobler@gmail.com>, Junio C Hamano <gitster@pobox.com>
X-Mailer: b4 0.15.2

Hi,

when performing a partial fetch or a fetch that involves packfile URIs
we don't honor "fetch.fsck.*". This small patch series fixes that.

Changes in v2:
  - I've now added a bunch of commits to also refactor how we parse the
    fsck configuration in the first place. This gets rid of some awkward
    global state, and surfaces another bug in how bundle URIs didn't
    respect "fetch.fsck.*" either.
  - A new fix to also respect configuration when unbundling bundle URIs.
  - Link to v1: https://patch.msgid.link/20261209-pks-fetch-pack-honor-fsck-v1-0-9d88085ccf7a@pks.im

Changes in v3:
  - The usual commit message polishing.
  - Fix the return value of `fetch_pack_fsck_objects()`.
  - Link to v2: https://patch.msgid.link/20261210-pks-fetch-pack-honor-fsck-v2-0-d6e98cb12fbb@pks.im

Thanks!

Patrick

---
Patrick Steinhardt (7):
      fetch-pack: inline `fetch_pack_config()`
      fetch-pack: split up concerns of `fetch_pack_setup()`
      fetch-pack: turn `fetch_pack_fsck_config()` into a config callback
      fetch-pack: de-globalize handling of fsck config
      fetch-pack: respect fsck config when checking only objects
      fetch-pack: respect fsck config for deferred checks with packfile URIs
      bundle-uri: respect fsck config when unbundling

 bundle-uri.c                    |  10 +++-
 fetch-pack.c                    | 102 ++++++++++++++++++++++------------------
 fetch-pack.h                    |  16 ++-----
 t/t5504-fetch-receive-strict.sh |  21 +++++++++
 t/t5558-clone-bundle-uri.sh     |  27 +++++++++++
 t/t5702-protocol-v2.sh          |  32 +++++++++++++
 transport.c                     |  23 ++-------
 7 files changed, 151 insertions(+), 80 deletions(-)

Range-diff versus v2:

1:  c90ebabb640 = 1:  2f0a4f8e6e1 fetch-pack: inline `fetch_pack_config()`
2:  1dfd52a2f45 ! 2:  38c175ecdcd fetch-pack: split up concerns of `fetch_pack_setup()`
    @@ Commit message
             `fetch_refs_from_bundle()` and `unbundle_from_file()`, but these
             callers don't care about general fetch-pack-related configuration.
     
    -    Note that this change requires us also reset `fsck_msg_types` before
    +    Note that this change requires us to also reset `fsck_msg_types` before
         parsing the configuration, as we'd otherwise potentially append the
         configured consistency checks multiple times. This is quite ugly as it
         is a non-obvious interaction, but this wart will go away in a subsequent
3:  6732a4c5ab1 = 3:  0557b4d4bfb fetch-pack: turn `fetch_pack_fsck_config()` into a config callback
4:  b121b39a77d ! 4:  c9b5fcbddc8 fetch-pack: de-globalize handling of fsck config
    @@ fetch-pack.c: static const struct object_id *iterate_ref_map(void *cb_data)
      
      	if (fetch_fsck_objects >= 0)
      		return fetch_fsck_objects;
    + 	if (transfer_fsck_objects >= 0)
    + 		return transfer_fsck_objects;
    +-	return 0;
    ++	return false;
    + }
    + 
    + struct ref *fetch_pack(struct fetch_pack_args *args,
     
      ## fetch-pack.h ##
     @@ fetch-pack.h: void negotiate_using_fetch(const struct oid_array *negotiation_restrict_tips,
5:  34703cd9d2a = 5:  e07e540db54 fetch-pack: respect fsck config when checking only objects
6:  32ec181b30a = 6:  76bf802a6c8 fetch-pack: respect fsck config for deferred checks with packfile URIs
7:  c8d972d5913 = 7:  71c9d84c61e bundle-uri: respect fsck config when unbundling

---
base-commit: dbf0ae4b031f87a2770f0f1c1d9c7db24354236f
change-id: 20261209-pks-fetch-pack-honor-fsck-16177245fcb9

