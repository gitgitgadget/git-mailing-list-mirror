Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796054078;
	b=2nSTRbegK4cfsK+HpZ2WQ51YhoqLMfukiMoTn/5FIgf+Xt/Fec6YSv36uGtXLtBb2FFs
	 BtL+MRMEkPhqQK7EZxc2z9GTgzlpbmX+BZ9LS6hugVfXFYE8gKaR8YWBwtGtV38DLUScz
	 gyBFdW0gKdffRIfeEDhxsAGGdn4BNxvsuN28LnKT89fPdbLfK8rlBFlr1DHyhFo3zAmv/
	 1we007h30QpqibvdQpoRZ806ssgxZmnqKoxhF7bjzNcyaVOyP/EA3qr1h4Q8RfEUTh+KD
	 xprWo7/Y9+vcjL6dBR1SN3eXLQvTMEo3sT9xvnk9+omM+oCXAfR/CbRbYXrX6J6sC1Q==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796054078;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=Xn8k47bi9G4N2hWlkXQagVasoHqIUgMVIH8957oWsUE=;
	b=cxQnd8rXy4YMz2lsIEF6XYrsbX4lbnDjxsI8DUB3xben+PCVmKciyVYvpVPENcWuvrve
	 X2arJmefsIQnOXXVnWIhN6/vy5dM/7gS7ndGOV50r0R2zagIZclFB18OuTAnpi87QaJxm
	 0yUe449fInLpQvnGGZLBpFfl3XRrPw/amHkSYcSSh4zrl0ueeujTnu1xEy/92fqIG3o/C
	 vCDVGs/XE9U5lmHZtNDxXWavsASjq+4P/5BsNxSB/SncKreQYKaUsueLJnxurIpCYyeHN
	 4DIyeQfmqgt7SbsnRprLy40/72pq4BK7GBX7Anr8igqSUDZ5LlURrfgiLDcQrLadeQA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6dNpgFG;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.215.179
Received: from mail-pg1-f179.google.com (mail-pg1-f179.google.com [209.85.215.179])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id EE0CB606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 15:54:37 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org EE0CB606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=l6dNpgFG
Received: by mail-pg1-f179.google.com with SMTP id 41be03b00d2f7-cdb684859cbso6174948a12.1
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 07:54:37 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796054077; cv=none;
        d=google.com; s=arc-20260327;
        b=V88s9+++K0gRnCI/Neb6V+6/y15j/ZDo3DkZEy8KDsGstC2GYqE/Z/mB0NFJN9FNlo
         wXwQH94eetKhz/8u5jLP6ObH0DDekXT2Af++7DA/wwCDDCudtiRIAHBvb5sSs2mESRyk
         S6aNHDaZytilWt0ySALezUd99o3yfIX2oKWadYZZvQUv/9P8ml5r3afsIsPeeHGJ66I/
         W4Z/bcglHmmKX229WoAdIvTHjj/dModXOsOX+K35+OiVLghKaakLTZa1DZvkkkYBnlRk
         yiOLMynJlwz/s1XllkOnoCT1wLWDueg5wdqPS62f/g74RFl62JDFUXXf4D2CDORzxhyE
         9pJg==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=Xn8k47bi9G4N2hWlkXQagVasoHqIUgMVIH8957oWsUE=;
        fh=phSBB4Gfy8m+acE4awDfjgHwyCVFHuNo6MV9aQvmtHc=;
        b=UM6i/C7AVk80YpxrS2SYhDyQp0QBZVjUpIUBH6cwMwYQHJ8zNuhvhHP/0Jm+CYyMJF
         6pVNviEt3QBLE3yQd+APlfb5m2nz//dsplzjpR10AYIPyrdqO66Fau3jXWmsl1bs9yo0
         6U+vSaCEtFi5pQvLC4EQiJ0IoQbnN36aI8GRFw24Hw3bQRuEHUatKo/tEHI9xhovIzBa
         jaVV6ajqMwby4HxfU3Qoc8i/45B+7nvKJ78gSGQAgavfuoy4A5KgZcpO1JiipjOjbLbX
         +aQd5+nNZthU/Wa3jEr+r31OtyE7dQ0CQriWM4YUOVCg99gxEbIY8yh/W91z3tC6JRZI
         RFxw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796054077; x=1796658877; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=Xn8k47bi9G4N2hWlkXQagVasoHqIUgMVIH8957oWsUE=;
        b=l6dNpgFGrrPZFXhYYO9SOzXwsWI01dUxo6QlsEORBtCAmvmU8c0XKOOVU/8+DRb5Sa
         yl8rVSrWnTUum55na8LnaFIq47aPubIIyIb/xdkQ2qUdDm7oMvBmSDZacbO5mJNHGx4E
         SbPhmXeYHPWrHPoQoe3+5MMMXwPtgVlrnlEH3zwkF8Ccdes/22h2PbftmO/hg7AAMGxq
         rMunzXMxAzwL3FNqitoMp1frtkqjJDmlOJK6uxYMdRhmSQuuDp5+CurhzKBzqMicutRQ
         mvXxP1mKQdBXsQawemVh53tWVPitGNmuufof60HWGGdQzuqJVi1/yTZXlbUsuMHUC08a
         bHcQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796054077; x=1796658877;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=Xn8k47bi9G4N2hWlkXQagVasoHqIUgMVIH8957oWsUE=;
        b=Cb98AkIskWTqOgjS7v2JE3SFWJcMy+lnaEg58ew218Ey+eQf6nL7+U/MdzIZsFdDCk
         KG1fMjJjNvSWcPHwf0cIedUu3YYtBPq+LVu0ryfx4POLji9F7h5UwlhTHpZXsxeYZB49
         iglhsdEyvBz9DUBaNmlytAVW8z0bkfxJLRKAcv1fQ/N9An03Q4Vd05UpCL/n0iZg8Sul
         5a5FtKy/kMFOaLC2BsWXj/bTMJO1JtEmhCYyyJbC2Dmu8wwEKfRfQog1ZgRKheX2kSbe
         OC1qYAQdVd8qeTgMSlmYn3zJ5CBG6I29s6ZXk/aHmQ0Dv5wR03xbAcl67HFgqXHQ2Q7y
         A1jw==
X-Gm-Message-State: APuU4Z/HVqOwqQsAEMlzH2BGpoMkKssv42YpFIDTDrOwfJCjD8pNAg/W
	aAwkzhyrl7Ej06+v8iuHquA/S8UVHtEEnDR2wNoYwrcNBmxg1E16AHOTKgR8VcCXF5NogIZwpD4
	HYBHrWcBOu/R4lkIrt/nGP0W3fBjebiIye7qH
X-Gm-Gg: AZFdTZfqRtcD2BrpmIOebzUke8fonL5eWnafE/dDLNaT6gZDYShStsGRd4hZ09owUtd
	nBXhfYpfr5EDSsdIK8lOG6hbtZrCzt4e+NCGyEoMLJLvX2eTKIA0f/gJ6IoTBsgJPe/e5HvR4Oc
	6n1BgzJT53GlFJqyzC6/xdAq4srWAJ75RvhtTrkuFlnbGAN7MhQPIA1yth3E1gR/8tjxjQuMiOl
	K/fcxVfzMU6du06ZunSd8f6LLyG5UzswbHjvLIL8eQLag9U2uIuPHO2THzjWDyTaiefCg81AU+/
	3qQPFqjuNVRwSaTbkEn+NxUgHUVFCaPl82s9LMs3RYdT4L9Yy3yJrUbGT1q15cGKieXbOxlLSBp
	8V2iL2eUOOeg53imXXCuVgOAqo2nzkgYKN09RmFMd64M/OOmejK0bd5SplPPVJdUkcXdDWPRMm9
	d2bnLrLhmjfz7rUyCHXggKmV6YXYJT1SaAx+KpZO+lWRfhDT4gvcbfnOau6ebeBIw9
X-Received: by 2002:a17:90b:57cc:b0:3a8:185:cf40 with SMTP id
 98e67ed59e1d1-3b41c9b2d2emr36346168a91.10.1796054077366; Mon, 30 Nov 2026
 07:54:37 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2509.git.git.1795774880142.gitgitgadget@gmail.com>
 <pull.2509.v4.git.git.1795884822.gitgitgadget@gmail.com> <b09e8501ed8c6d29b75e021b72dccad81a03cfbd.1795884822.git.gitgitgadget@gmail.com>
In-Reply-To: <b09e8501ed8c6d29b75e021b72dccad81a03cfbd.1795884822.git.gitgitgadget@gmail.com>
From: "D. Ben Knoble" <ben.knoble@gmail.com>
Date: Mon, 30 Nov 2026 10:54:26 -0500
X-Gm-Features: Aa3M54rQrXLK877c0eR172_VcvCoZWB2Co2mqBmLKnH5E3z0j8dkaO-UZVmHs8o
Message-ID: <CALnO6CCP1=G0eF_GTgCkc4MxiK-zXS7yk_q_v5sMxOxVC6afTQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/3] submodule: move URL helpers into submodule.c
To: Alessio Attilio via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Alessio Attilio <attilio.alessio@protonmail.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

Hi Alessio,

On Sat, Nov 28, 2026 at 11:53=E2=80=AFAM Alessio Attilio via GitGitGadget
<gitgitgadget@gmail.com> wrote:
>
> From: Alessio Attilio <attilio.alessio@protonmail.com>
>
> Move the relative submodule URL resolver and the helper that
> computes the path back to the superproject from
> builtin/submodule--helper.c to submodule.c. This lets other
> callers reuse the helpers.
>
> Return non-relative URLs unchanged before consulting remote
> configuration, so the resolver handles every URL form itself.
> Keep the repository parameter change for the next patch.

This comment applies to [2/3] also: it is normal to explain a
preparatory commit by discussing what it prepares for ("lets other
callers reuse the helpers"), but I find the sentence "Keep the
repository parameter change for the next patch" very unusual.

A future reader must wonder: what change? (And why "the change"?) The
answers only make sense in context of prior iterations, not
necessarily in context of the final commits upstream.

I would rephrase (or drop that line altogether):

    We also want to make these helpers repository-aware, but do that
in a later step to make it easy to see the code movement.

perhaps?

--=20
D. Ben Knoble
