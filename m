Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798510647;
	b=giEhsjuCFvoBPAcjqXA7OEu2nfMpFSYO8x8vUM4/01A3AwQyAzOW4qP2ukA3HwdjUi6i
	 3GsOPb9Beu0HwYxRn4hhUZj1zsvvO/Qx3ckddJz0nvX0UWMh44HVjWsE7ZfLUpb46GUDf
	 kWOhY1WYo9reuCStDnLOyby6UBf7FWVyhOz2cu5c9QK7jU+IWl/Mvl/YyiEhuopbbL/TM
	 PjbrBZ2tk4JIZ/AK4S1kMEBa72+P9LUoy1C18wNDh8aiyXCUoYpVKtrp+oCjxMBfyq3fb
	 NEButRusfdOFgkA7KOfVn0GWih+c7ekB0GaYl+XlSVZP0bObxASkWCG2c7VjUkdx5dQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798510647;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=LRVaN9erwXiFmbAi8zc4s6HOuqPzlA/zEve5qZAMkaQ=;
	b=DeSw4pqW3kQy16Zc/o5b9Tf6gnANfhr2qDiZzMsfoFX/1H1abWsC6d9VzfXAC+nB2gqP
	 fWo6RqQtoHiLG2VFQLNXutvnajp2mAyI+pR+u84FVRo16C07vnjw4FOyMrGO+UBelRVwB
	 6j0dMCBylbB511d4CGwX+dAI6DSIkCmmTt1wte5JA29y3oth6R8dDrJbqJBRQL+bmGYRj
	 odbEe+VI/jcqL6TAbs4VjvSygYfWvoGNw2w4e/Ij/DA++88HfE1sz77MdhdDfYqwL4oNY
	 82jrdbFjB5b4zcE1ZTHF2I2xlcf5M3/Jz+2uUrBLbuIiagmF3QPjGYZHkW4mtBD8Tmw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahVYdtxj;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.182
Received: from mail-dy1-f182.google.com (mail-dy1-f182.google.com [74.125.82.182])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 91856606A335
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 02:17:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 91856606A335
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=ahVYdtxj
Received: by mail-dy1-f182.google.com with SMTP id 5a478bee46e88-38af265f23cso12877108eec.1
        for <git@vger.kernel.org>; Mon, 28 Dec 2026 18:17:26 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798510646; cv=none;
        d=google.com; s=arc-20260327;
        b=TvvR0RUgJtLQrAQ6tcbP2tl16lF9xm1mCtCb1WPS/OgbcllcZmcKRDjR7z2IrNwZKx
         lyxt7e3arQFZjOJ8OriaskAW7ZXxIj9W1B2372nlUJmf1wz0ZfuI5mTOcWvQq4835DQ4
         Cc7/A4/u5d0LBUQyF+QXGC9w9YyxXApqNlzHR/0m5mq/bYgYXK3SwyuVoELR4RE+WKYk
         MWIuQeg9yubVG6HwNIbVDg2o1jtzZtu8nUQvGoC9N5JaZAswYx5eY8jv3BAeRJlke5K4
         apU5oBKJoQurz7AXfpNElu09FDL1Qry+hzbtU6v0VL7gLVG0DyEcpNOSW9iPtpIlokaf
         79Ug==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=LRVaN9erwXiFmbAi8zc4s6HOuqPzlA/zEve5qZAMkaQ=;
        fh=ykRMaW472fzAUVR2HXzkz96Z8C/1lr8QDuggu4dQ3ug=;
        b=fii2oVwA0KtYwkdmKUIa8nKZLCRgWVwD6SJxugQ4y5o4XJ5uQ5HT3pjdsSwFuRosFI
         H10W3NLhmonlkAeqIJqOJBCOG9qAIYN9+LVsN//xkBTbR3BzpNdGbLPVCzZCeEcXbMWS
         QPKCCPI5dnORMVEhiwnmvW42eJi/rIH/ATbyUJGF+YnlgB6JUerggCTh7Uy1z7J3VJtt
         Z4eub7jiSewRui8Pe1hrP6CD/BjQ28nUpm4+wR9Tfxb8l3SM8g/gn6aHMwmPoePjqyma
         TJUCrvJa9IGKRM4EgeVeYa48lS5jkFb8ZDayuVKnXFLpKGSdpmCtiqjWQSVt8eju7zal
         MaUg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798510646; x=1799115446; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=LRVaN9erwXiFmbAi8zc4s6HOuqPzlA/zEve5qZAMkaQ=;
        b=ahVYdtxj8RG/+Kw7OASc9/3Q1mIY24XnF1BxnOnvRGsZ3QdC9pe7fkJAKZWrZa91dN
         HbuGlpT0NIiyUVvcroHIMjOyrAZDGKCVL4DnYB7BxplqZCNc3dnvy19HQb/+DnUGPBNe
         7YqU+v1vrrD0OuGJeO/0NDgPJz7dPsLMowNebPC93beKe+KU6inHhAkELE3pPDWoYESE
         zbS5/UDV04DgtoT5ZgW5q+/Pw4jlPJj5rx6djWmKpPL5kBkt2NMyRtdWJRo7gxdMhvuF
         idh+ehzxj3R4m3IzFs7bd63e9i0ljjhyPQ8JT1nWbr8PmsIGTp6ldaeYhx9hfwxmx0De
         RWyw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798510646; x=1799115446;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=LRVaN9erwXiFmbAi8zc4s6HOuqPzlA/zEve5qZAMkaQ=;
        b=SiB8GI0vgrH5txyiytKVLk9utHZwCyXTRbqh3LsNSIuWjOsI2Yw6BypNCIDW9mMRMN
         qEXGsF2UWH5fMOdKkLksqVWVRFkLGMlosr8Z+79CjSxrdf2z62GlVPS2R4MrJwA8xmlI
         g4D8GytaC2Fls47AW9BS1uNomMjw5f5wDWwZquSb/dqGlrtM2xBMItvIFML/2svBvBNJ
         CyUeO3BBGGEvnVM+JMgQ7gE4yCjUGy7r3O92rlS4IUk3u/G+BJdAQ/yxd6i4kNqA6nNX
         nk1IpZvsMTBzr48SP4qrj2beP1DGSaJzFy0+3QAoYM6NV62UN9TQBZ9Z24vvvp5Btv5D
         FAZA==
X-Gm-Message-State: AB4q+uGfBNUvwLAQeBNQbWuFVcpy7q8HvBIn/hrDhMUv95qJ9XHz5Czp
	2VVS8F6JwKfEq2UKbkKrAuE2p/IuScpiDNoiHp2wnjakQNg+xUTEC7TU9Ky4E2chcZuSQGHskM5
	SuzzIg6imjMC/4I40eFxwtjj+Raf++t8=
X-Gm-Gg: AZFdTZcc0txy96vtYI+CEtSI0dZs10Coh9ukZ40BI4ZfTYM73ITf4vK/4UCRN53ga3Q
	gDQKoN79hPS7rUq+rPw+px4o/MPFDkrqRKs6ElRI22Gc15OifSBtszjIb5xuNgfUwIC9JoaORVA
	MJXRRbO2vSXMDSyuDHKcgOuJtmaH8BycW9HS+MpSw4FFknoLwY8sb8ZiEUKNQ9cIRpOEl7Aj0RV
	uY1SagBh66x8+kRcPB2uhA4dHkYMd9PxvemsE5OZAwQ0gc7gdw2xH3Wfg9A4yMzxFJWJHEF3I2U
	wEkWZvE3vi6Bt8+c6qgeaEihsggmMeRVuZN/vvvC5cCN4FKoDbx7aQB/ILBzCkxOyzClXGT1OLS
	DRjLioJ0uyXqpKxW2XM7u7zv/C+2+PMPvIKswXjf8rCUlDLNA04zy5v2zl4JM0L15ALVfz9+3Tv
	1luFgm9DfFF0NF
X-Received: by 2002:a05:7300:1888:b0:389:c27a:e550 with SMTP id
 5a478bee46e88-38b27835666mr32478361eec.25.1798510645622; Mon, 28 Dec 2026
 18:17:25 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com> <pull.2391.v2.git.1798503522258.gitgitgadget@gmail.com>
In-Reply-To: <pull.2391.v2.git.1798503522258.gitgitgadget@gmail.com>
From: Matheus Tavares Bernardino <matheus.tavb@gmail.com>
Date: Mon, 28 Dec 2026 23:17:23 -0300
X-Gm-Features: Aa3M54q4PRB3qWUH8MUjn7DWR-62w5cs-qf51_Aa6xb9V6l2nNAsllfaXz6RS_w
Message-ID: <CAGdrTFgCoVOob0B_s46TV2bKNx-sFTCU99v4u6Uu3qefQJeXGg@mail.gmail.com>
Subject: Re: [PATCH v2] parallel-checkout: skip lstat() for files in newly
 created directories
To: Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Dec 28, 2026 at 9:18=E2=80=AFPM Alexandre Zollinger Chohfi via
GitGitGadget <gitgitgadget@gmail.com> wrote:
>
> From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
> [...]
>
> +void parallel_checkout_add_new_dir(const char *path, size_t len)
> +{
> +       struct strbuf dir =3D STRBUF_INIT;
> +
> +       if (parallel_checkout.status !=3D PC_ACCEPTING_ENTRIES)
> +               return;
> +       strbuf_add(&dir, path, len);
> +       strset_add(&parallel_checkout.new_dirs, dir.buf);
> +       strbuf_release(&dir);
> +}

create_directories() already NUL-terminates path, so we can skip the
strbuf here.

> [...]
> diff --git a/t/t2081-parallel-checkout-collisions.sh b/t/t2081-parallel-c=
heckout-collisions.sh
> index db45f5f30f..ca06d75836 100755
> --- a/t/t2081-parallel-checkout-collisions.sh
> +++ b/t/t2081-parallel-checkout-collisions.sh
> +
> +test_expect_success 'worker detects a foreign file in a directory create=
d by the checkout' '
> +       test_when_finished "rm -rf foreign" &&
> +       git init foreign &&
> +       (
> +               cd foreign &&
> +               mkdir d &&
> +               echo a >d/a &&
> +               echo b >d/b &&
> +               echo "d/a filter=3Ddrop" >.gitattributes &&
> +               git add . &&
> +               git commit -m files &&
> +
> +               # "d/a" is written right away because of its filter, whic=
h
> +               # stands in for another process that creates "d/b" before
> +               # the worker does.
> +               #
> +               write_script drop.sh <<-\EOF &&
> +               cat && echo foreign >d/b
> +               EOF
> +               git config filter.drop.smudge "./drop.sh" &&
> +               git config checkout.workers 2 &&

Even though checkout.workers =3D=3D 2, only one file is eligible for
parallel-checkout, so we fall back to sequential checkout here, no? I
think we should create another file to really exercise the parallel
workers here. Also add a test_workers_in_event_trace call to ensure
parallelism.

> +               git config checkout.thresholdForParallelism 0 &&
> +
> +               rm -rf d &&
> +               GIT_TRACE2_EVENT=3D"$(pwd)/trace" git checkout-index -a -=
f &&
> +               test_grep "collision/basename.*d/b" trace &&
> +               echo b >expect &&
> +               test_cmp expect d/b &&
> +
> +               rm -rf d &&
> +               test_must_fail git checkout-index -a 2>err &&
> +               test_grep "d/b already exists, no checkout" err &&
> +               echo foreign >expect &&
> +               test_cmp expect d/b
> +       )
> +'

Perhaps we could also test something like `git checkout-index -f D/x d
D/y`, where d is a symlink, to exercise the added
parallel_checkout_forget_new_dirs().

Other than these comments, LGTM
