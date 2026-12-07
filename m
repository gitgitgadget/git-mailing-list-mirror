Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.176
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796667077;
	b=f2cZEQ+KUgNXGuj9QpTH7a4sT9XB9JoGVxnQG0bLCl2Zlp6/vAmMcpbcW7OzcpLj5Cpd
	 mmZ/fCp+5QM4c7HD1zQCYxqRcmw/SsVCrERwrnoljQ30FdgEP5097CELTOsPkxsqlpwzr
	 axS8B1DBwWFapGnpTrH4GossthVtqM5tUw1EQafSosnGw7u1eXh6uWwuYCxuw2cff0igG
	 nnz5kyfIuO2wVti96uIki/yP5Hw/6JmoAqtZxCycAGmFvFxHm9Pj2UhsBRL5G2MHsJg8T
	 jp8Q/pMVco7pyHQbB1DbG63bbA5UB5UBLB3VZLP31hwRo/VQxZ6hhuVb5ILGm5+8/WA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796667077;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-Id:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=/a+hrIkFxtjQqNoIW8//dwT99IMHmSr7vFeQZMEE1pg=;
	b=5k6kMeUIkDXAmSL7KdIjobBh4hkObeUAzoA5YnSdo+RpAj5DsTHhUgIws7Dk3JtmLTPu
	 4+831P7IH55G+F7x9hKTuriIPLH20nzPCuVYEdDhp73yJr5+OJLSeKVPoKlm1VKozJFb9
	 0BgmaaSFwU9+s1lpYEgUtvdYkQp8sOtVTW4h5pKZXmXNNONhrqoYBaxchAToVA1P4nCAu
	 Z2srQiLS/83SaXuDsRtBMD3REzXPJM4gTgXhMtQsxD3Fd3S6EdR2/N3BwF3oDIa46vhkG
	 UnAfSgs5ZNtrFRErvsYB93nEBfLLmGw98xFA78AT1kUDKRP+CqE9GDlPMIfyYhrl8sw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPNVY3X0;
	arc=none smtp.remote-ip=74.125.82.176
Received: from mail-dy1-f176.google.com (mail-dy1-f176.google.com [74.125.82.176])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 9F286606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 18:11:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 9F286606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=vPNVY3X0
Received: by mail-dy1-f176.google.com with SMTP id 5a478bee46e88-386c336eab8so144604eec.0
        for <git@vger.kernel.org>; Mon, 07 Dec 2026 10:11:16 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796667076; x=1797271876; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=/a+hrIkFxtjQqNoIW8//dwT99IMHmSr7vFeQZMEE1pg=;
        b=vPNVY3X0hxsAUZq1eDOxRgzYv5UqCX8rokc0pYPFs5bOJaEuXiJro7uy8bm0mKjbGf
         11eLPcJ6KaFVG6+i1UB0tVScPf4DllSLbPBiGpKQwG7UW4e3NqMtbDThGwgPOpUxysKC
         9RZsQ8pPoqzGQI+hR9g50kHXPfmxwXiNi8K8nFIqCqgwsDNkmTI26dyEexlBBbqVONfe
         RFksxZplBZUGpuDfv1LpEiPMVxNJXs2m2IFJqzQtWK/6hi9H3g3VEKCycYcy0JP6WjUB
         McHbNupeJYVD2/xDf1FdzxxX4sUhE/sFpCcXrryRrFzSNCz5YCokRtSS2Z7xav1+nlKT
         /KOQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796667076; x=1797271876;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=/a+hrIkFxtjQqNoIW8//dwT99IMHmSr7vFeQZMEE1pg=;
        b=o3dBrhsoZ6mx0dJaKCT8Bxb+mckv8wv9NicoY8P9B7Ain38clnoyZiBNCRnVx6r6yd
         17kfMfRGZaJ4svGIIDVnoz6AkrzHs7TvukW+kS29dCPxwxFPB4XD+EX+i9U+4JQKvaEi
         uLaHr9juWHV0o7G/ZP9onpm84CsxPAT+hGdexQuuV1L7dE9lxQnEoavyI87qu+BGu4cD
         Nv0eL/F//RMKk/iDbH4XiJGwteZr67/FmGAMaKnqWhe8+Ejf1b2f8a7PG5aZSgipOumY
         MEH53s4CdIjA6jtU++d4FvlmnnpwYSnqQgW/Or2Pyc0TDaUBDtUVY2HaNusSs5Ku90xV
         Fe8g==
X-Gm-Message-State: AB4q+uGBImCVBHZQUXpSn+Xfzl1C8+MlSIEt55faLqYE/dlI+am3KezT
	p1053+SbCQf9pMcrdYvHNUy/z1QcwWwe4yWBZWG0zayvPgs2ZIoRZRhM
X-Gm-Gg: AZFdTZfXEtaDlMmW8CeFAy4YjupiurMIR8fThQhkgRHJLcfME/0nUw8NNc/iUgOH5fO
	7rv/eiAJWk8eOCi/q5/RC0tD+D+fnL3wOqMQD0DV0pODB0kis9GO2JwSLtiox62uF1lqICOgL0S
	iIBwTsEDsNcOTUz+puTkaN011NDWBM4PMPGONaoP6/w1nb+BPO4e7+bJsJCl9JAtto1f+7Fyu9X
	XHf4geYBeetV+gG/Sr0/oehpoggY9MBopCQANB90LraLwTfWq2H92fEN66Lej8Xljh6lW1CIz4E
	iFlPO78v2qDP6QbO21GnGjBrNc6gFLtpCXhxqWr6iQghGjLDeGW3RlLJ6y9xIV0y+7X/1Aq/oX1
	vuF9Ws+ZvxWqBw+3Qws9US4leCd3Q8W7OW+qEv7xkhlappm0Iq/BAknSU8zrn6id1WGkfIUDHyo
	/E7nsag18Z98BS73ai49r5VAaDR0oR3o6gaJJs2dNYngvYAfA5U23kSohzIHrGUoavH1gRLevdM
	N8QitGbmv1NYMnRLpzw3OnKdoc6ZJeXRfQqrcFcl265gItuVdjKP8TEBVecHoY82wMK72fF5yAt
	d1NLm75CJO+b+EPhefJn0K1kaoP2zbd0bp2nM3ktSvO6aG/4xlfKNgK/BTbZRxlBjdDKvPlk3Kn
	JhTfh89TxztBKDA/V3PdMurxEnlTkZmA8p74Mp4EVtFg=
X-Received: by 2002:a05:7301:e0c6:b0:386:b8a7:a195 with SMTP id 5a478bee46e88-389abcca2fdmr279836eec.2.1796667075650;
        Mon, 07 Dec 2026 10:11:15 -0800 (PST)
Received: from localhost.localdomain ([2601:645:8100:18e8:644a:899:33c4:f73b])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-387521f1360sm43854587eec.20.2026.12.07.10.11.14
        (version=TLS1_3 cipher=TLS_CHACHA20_POLY1305_SHA256 bits=256/256);
        Mon, 07 Dec 2026 10:11:15 -0800 (PST)
From: Aman Ganapathy <amanganapathy@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Aman Ganapathy <amanganapathy@gmail.com>
Subject: Re: [PATCH] mktree, bisect, remote: load the default config
Date: Mon,  7 Dec 2026 10:11:10 -0800
Message-Id: <20261207181110.85223-1-amanganapathy@gmail.com>
X-Mailer: git-send-email 2.39.5 (Apple Git-154)
In-Reply-To: <axZeYz9qftExVjIA@pks.im>
References: <axZeYz9qftExVjIA@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Transfer-Encoding: 8bit

On Mon, Dec 07, 2026 at 08:21:07AM +0100, Patrick Steinhardt wrote:
> Almost makes me wonder whether we should just unconditionally read the
> Git configuration in every Git command.

Maybe this is naive of me, but yeah, why not just read the config by
default? I didn't want to suggest it in my first patch because it seemed
like a very broad change. Even "git init" and "git clone" read the
default config, so as far as I can tell you'd always want it. It may
result in behavior changes, but as a general principle, would we ever
want a command to ignore a config setting unless it was explicitly
overridden?

> Can we use `test_trace2_data` instead? Maybe not though, as Junio
> rightfully points out that alternative backends may end up with
> different flush counters.
>
> It might be helpful to introduce a helper that extracts the value of a
> specific key from trace2 data instead.

test_trace2_data() only matches data events ("key" and "value"), and
the flush count is a counter event ("name" and "count"), so it can't
find it. So I added a test_trace2_counter() next to it that works the
same way:

    test_trace2_counter fsync hardware-flush 1 <trace2.txt

It's in v3 of the symref series, since that's where the third copy of
check_fsync_events() came from, and I'll switch these tests over once
it's in.
