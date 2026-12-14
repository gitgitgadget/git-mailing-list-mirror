Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797267676;
	b=KMdQJ7Sd0V7A4j4K/ASd7FTifxGHQEhR/SxY/FR4cbK5v9li0lq0rAHO/ot1rHhbT6UL
	 38fVzlMW4ddUwJpLSMd6DJd3mR3ktOKEZxHfBwympr83AggVFPU7GN7CoVqgvIkaBnyRu
	 UkNCvD/EnrmWrp4614c4SOjSaktaXY0HO87fukg5Dzek62s2SK7xiSem8PjAIoBPnTqQD
	 xP2QgTYvckEFYONQ69/shyLPfpUyM/Y5sVB+h+sHYfsw4ksvZokEesAelyMM9s2FOJZZS
	 OwAcIr3ZSZvusgPgI8m+BVtZfl3HgB6ow5oTJuUQvZPKChROg4FKyB30yokZ+34zzzQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797267676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=oQM4ZW111a2xRl/ca/YVk7PI+My8QavjUk67vmLueBE=;
	b=Sq4jty97/19E7kPkehQ4P7e5LwCgKH4h5nW5FDvAYAqhnMqB4u2TsijDWjFU/52ZzhCT
	 DqPXKJsr1SQEFJxcrcYtH4E+dXcfOmKkPWDhihZCKTp26vFyzc7KzdOoKr2IwB9Ptv1yB
	 YNvQi4hgnmDw+QYfvi2+8SBnnLj6AwBSYMZGxIH6MljrPGRd1q4pNTvS4/2Z1pmJYq1AV
	 kMj3+Susqo9S2BXfU9HKY36juUptC/C5YMYQi9JJymVampnKQYPVNRIPXthVBwGF9W3UK
	 3GUP77adR03JOO4aQ+Vt+gNr0d6Q66iBzjEiIVtbwAU4apinZK4T4FSeaozlICeHHIQ==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfkznWLC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.50
Received: from mail-dl1-f50.google.com (mail-dl1-f50.google.com [74.125.82.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EFB32606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 17:01:15 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EFB32606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=WfkznWLC
Received: by mail-dl1-f50.google.com with SMTP id a92af1059eb24-1b5ffcf1681so4454123c88.1
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 09:01:15 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797267675; cv=none;
        d=google.com; s=arc-20260327;
        b=bB45dfC4E1+sTcMryTszXSHVaLN7zmhTrmtm8e4lo3gU/OL0XeWBVm1sLI6pbV9EIj
         z0q3UsKlUmLp1KOw/VBmTk9cD0ta1e3eWu8UUb4VafAlnomePb3P1bv8b8uJt3ValmuO
         4piNlbH0W+2atZzTzWyozKjGVFV8p7629MNJ45yt40pHambiLmdTp8c2gRkMZhQBFZuH
         9E2GvAJXqiaRVE0k4FntAH92VWhSEPE9j1hFBTTLgANXtXV0WrUbifaXv2lncxygGKq9
         ZtLNorOJr2T7kxOn5jurv+OcdTzrSlo89VWeMu6VmnWJFtdIliuhbrM4398rXChG0QhG
         vYIQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=oQM4ZW111a2xRl/ca/YVk7PI+My8QavjUk67vmLueBE=;
        fh=ECo3UcqILjzTXTtliXV4AbsM2LR+UKqfeeNUwWeJi8o=;
        b=Tw3mQiJN0i6/nvUMJPaGi5C+6mbG9o5148Omx59dPjwONKJrsLjkSGWxwjg/h3xG+6
         j3gDWVKcEOAxXPWCpmBEdwNQ6xbP9eS5cwSwZyiVqsvzQ2eEoTVc+GNHrZW8ZNmztPLU
         pW91M9VpTN5l/g47uXmuIT5LM3kTuYAWr7joBy/knfN2WsvipGcKRdjcGL9mY2RgxmrN
         Rz2a+dFEWpe9v9lPaVsBevPm/aZ8OZAu3VIMBsKbxNtgh+Zv22jklx3Bv07wrxLop2FD
         Te3P6lUIODlzXDYs1wWGCAvjSbr/0s8QxRbGIdidUKIGV/du+0BSqNFDKfPLazlerZhR
         BaiA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797267675; x=1797872475; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=oQM4ZW111a2xRl/ca/YVk7PI+My8QavjUk67vmLueBE=;
        b=WfkznWLCq8RjA4MA0SdyF2SpIjN6EPK9F+/9Mx9IEfI/+a/rpjtitlZs3OsBC6AVIq
         FjOZMo3mAdzaG5lnrlyNuvHMPfLSVLr35MJQ6V/kPfO/AM7ILLD9/SkRhH/1HLsgwaaB
         jA5yVicm72z5pLgFtyIS0TVncCikEm21XTmC/7QlIV37z5MNmb9n4KyX3J3kiynVVXNP
         SdjtKwJUzxQ6OdlJDRy0n2BuJ86ZVpRDhWkUFuPod1GI6Ltvyv0VLHa0A8GEuMJs24U3
         BMfzRfl+g+9RIyTug3PGuAMbNMA1luCgho2LHwXuHSVRe0tMYyyMwD3BQNvBM7inQjMj
         PRYg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797267675; x=1797872475;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=oQM4ZW111a2xRl/ca/YVk7PI+My8QavjUk67vmLueBE=;
        b=rC9VTwhWIfMOG4xarWO5ZnY2HRgduHeoHxTTq66VVvXracYMvUrECBR1NiBWRfEJP7
         TeDzzvZHCA/pIzDXqt6VwYXX0cbC8mK8FCF6Ssb/hk2xilhCDLACYJVKDaJVcXCSBLJh
         Jv6KdGKMDaxhNhL2kK1oLT0IiXWjRs6YmB0jBXf7UAMSQdTm0oRstg2WDkWdBpqZID4q
         RpYhLj1Bor5bRWeghPzoAuEaAFJUCRnaXwTP6EzbRabTxzABzZMVpD04aJhSDqS2nsKh
         9PcOOpXp+15AHp3uaovbqdpP+0+RE7EePeMyHteS6NMG1llsWIj3KzP7k3E8tl/s/+72
         dkBA==
X-Gm-Message-State: APuU4Z/0eOsl+JwDh1lcwYX2Ue5K+IoHhUx4IaKPI6tQJpoO/sm92Z53
	6ZGrACyMxtBRHMNOMJB+PTwwtMxFZV95oiIWvqNLsm6+fPCZ79gINI0sbRbeOQem6HqowH6/QUa
	4rKVOu1Hw1xb3Eeo+PgDdeMdmAznPWu6HUw==
X-Gm-Gg: AZFdTZen1l/66oxnytlsJ8Ww4emR2FGJcFqSuh5Iz7ATvn9TfEZDrSvrjarNN6+oyyn
	yWfNvpwj/bUoa3qtL+Od2O0YcrBMIal8zb23xqBQLu/x0zZXDz2Hg+yifIPZflsbnCCqJfqhbp5
	Y735XV/TyiYtHRC1OAIkfJfwanVM2GSnMaZI2GFtxvBkX53Uh8dMOHYfaXSTS7dLopjm6/53+S8
	h/vNRZiWiMy0PA5aStjlOSW55OHbCUQx129cdihnhRkOTTRC50Zl00+OeOXbM2BD8ymTC9pUClZ
	X0vt62nwMbB+xE6fmdMibcCVaRHeqFNGbdIaIorueTpAaj7axQTKloM3zKmlzjcBJxvzznMkpHm
	IWPxOdmhGkDl/KaKBvqm8i1BLzsab7TOy0qYm1O4jzrXgT8UC6yZJrPoBMzrgsN9tZ5Ie+xLeE3
	z+DB2jwcKWiRVpS+X9yzf2Zc50Rh2wVivq4vAoCa3u5JHrqUm4dIS0S+UbgBe8dFJih9c0B1UpP
	qrSY3jQRdOjs7fr61po1Y+r
X-Received: by 2002:a05:701b:451c:20b0:1b3:ad63:b9c2 with SMTP id
 a92af1059eb24-1b621baf188mr5370217c88.22.1797267674807; Mon, 14 Dec 2026
 09:01:14 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261117174353.1158905-5-christian.couder@gmail.com> <20261214165047.2377520-4-christian.couder@gmail.com>
In-Reply-To: <20261214165047.2377520-4-christian.couder@gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Mon, 14 Dec 2026 18:01:02 +0100
X-Gm-Features: Aa3M54ot0UaRt0yhcQLGzzdjJVTM-YlqZzWy7u7_o0m5VhEqlOpmCmuu0xaMB_U
Message-ID: <CAP8UFD0tBAis2C5DSo1HuANotAbRt+HUutO5PCYgknqH_oWdVg@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] Allow merges with results over 2 GiB on 64-bit Windows
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>, Tanga Joris <tangajoris@gmail.com>, 
	Elia Pinto <gitter.spiros@gmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 14, 2026 at 5:51=E2=80=AFPM Christian Couder
<christian.couder@gmail.com> wrote:

> ## Overview of the patches
>
>   - Patch 1/2 changes the size argument of `write_buf_to_worktree()`
>     in "notes-merge.c" from `unsigned long` to `size_t`.
>
>   - Patch 2/2 removes the `size > LONG_MAX` check in `xdl_do_merge()`,
>     lets the `t4300` tests that expect a successful big merge run on
>     LLP64 platforms, and removes the test that expected a failure
>     there.

Actually I just found an issue with this, so I will prepare a fix and
send a v3 soon...
