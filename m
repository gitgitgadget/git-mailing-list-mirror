Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1798414186;
	b=tSWprHNFsP2jxSQaK+yvtZ2nnuAXV/qVgMP/eN95J96qMXmhVnEVkP+sjRiavtOyTa7u
	 tE7AzccPDXGQTSaFXdsxeolzs9n3wQlwnXWN6y9huFDN+6jiQoire6xKWHvgg8gTf1Ezw
	 ncNPcoTS0afiknwodL0RgCD1NJk8yuzxu86GznyASNGBIfkwfi+J8XTm3luoTk79O21G0
	 zWT+EaxSwkxSyZwTbeZVPPd6sI4gMMVoAWBYqNd/uYTp8lRihQq3yeiZeU70yWtakGkfz
	 MNElxYWea+/RTstbwyiCOfnInSvicJr0IfajTmSRjz5okM6lHYIsece5l5aeA3bjnrQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798414186;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=rgvKUOydvDLAVNn6XxIrzMMiYXWymoVfHdZsFRpC3cM=;
	b=EZBpw55GbBVaIN+H28crUlDJZpjJGztPL6wzPy3IMsjEEpcENBHKRAmGnmEFnThY/5JD
	 0xgmK1Xstzg1OpDCw1zCEUmmpzn9TCqsG/Zwa7v6mrv/Q6A+OEOCy1oLhBSy4esYOXhH1
	 utgbFOevQsYLntRE//W81KthVPFxtc/paKidLUaxhdziz8M1ElGCr6WG4NU88Hv4VVsF9
	 FsKagyK60EiyJ2g9uxgL/GrsxelBnJAwn/Griq85IK69uygt692YuLy2zqOTgoiB30JpK
	 AGF7l+OcSFV8lL8vWxyKsiIW5O3Vzks9xKmmDu/McMdGLtSPb+Z5JKZxeK8A4KoNkZA==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H41M98cC;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.49
Received: from mail-dl1-f49.google.com (mail-dl1-f49.google.com [74.125.82.49])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 47202606A31F
	for <git@vger.kernel.org>; Sun, 27 Dec 2026 23:29:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 47202606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=H41M98cC
Received: by mail-dl1-f49.google.com with SMTP id a92af1059eb24-1b5ade5e0c1so6825281c88.1
        for <git@vger.kernel.org>; Sun, 27 Dec 2026 15:29:46 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1798414185; cv=none;
        d=google.com; s=arc-20260327;
        b=Y4qJuvfYBF/6u7A7f40M3Mkmj9kbrOqNgLHQhZSYUlrp1zqySCPs/RdJp4g6YWiZF+
         qpSs3Q9vjtgdiDsu1GvqnluvC+9vEo2+RGuKEKVX7LguEdFdBX3JC0cBPVpcYOBpMtAH
         EB3ky6XsFvyLwxq6yOUc+YHCgVsBAbL02Vy0VaAT5UPkayWJWxjW8N5TdWxIzBJqANnP
         ellkTc9M1RxSeurEIzmduqerfy8yAsaBopBc9CEmKPSVua2qmTlSdkfxPlQxkuuMzsMh
         J8vdjopJWCv6CmqwoJk5AjvhnE63xlqNHywYpjnaABBGNCv45Olols4W4ScfNVfRgcim
         EikA==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=rgvKUOydvDLAVNn6XxIrzMMiYXWymoVfHdZsFRpC3cM=;
        fh=ykRMaW472fzAUVR2HXzkz96Z8C/1lr8QDuggu4dQ3ug=;
        b=PJB1EOSJ4oQd0BEdMtMl9tQuJ14S7WEo6CDwqCiJW5aJNNqpRRXHy6FioH3q7Lbdl1
         6tppj/XdsFj6RZngqxr8VNpaZNTcKlEoOj30ZdcW2IvaYO7WkdZchNXnHedRJZz1KZ/8
         fQUzgrWExfe/hKmMD+4YYbquuXo6qzeOmveUjkFn6PFgHigPHIj+2sLdi7widyCkZnW+
         b6wUriH9a6wgI1knmOLSu/+MWK3CGQn+CQBSLQKvLBFQ8X0ihwzciBGOXmft1TUPi9mK
         Sf/6en5F9Vqo4voESXnZiCzhdKaSqqO9p6uVeZh7XJFOPzvpme4QmdLb1DYwCW6rJ0/B
         RlBw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798414185; x=1799018985; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=rgvKUOydvDLAVNn6XxIrzMMiYXWymoVfHdZsFRpC3cM=;
        b=H41M98cCE0+TkZF/uGtu1WYXB+zXUBp8feOCPizhxBdYoyomsqSQXB3eMUcYID1NrO
         fe7OH8vSSZZ9wwkKnxg1iIAkhzf94XFJ+tHEda5JikKWU39LVeyaGr/R/K7sguF9dDYB
         Q4+ItRXVAE+sUMMTqdfHpAsaCWZ+lve0f6Gb9PQTBr+b9R1gbbOnXW/fW/BezWPB0bGd
         xntkp2ieg/LQRWHffr9noSTB2x/KYxEwpLU41woaAXCkS/fjbcWr56DG3q3cEPfPbytg
         RX71lU1Xc2je3co5z98JZ/WtxT62eIExBqiV+/Wms4Tl/4qNxSoLPas8IwG9vuplWY+6
         KfWQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798414185; x=1799018985;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=rgvKUOydvDLAVNn6XxIrzMMiYXWymoVfHdZsFRpC3cM=;
        b=2vY+Yn7SiXKCSmNTZ/ij4PgwADigz0yRz0AuOjyIRT/Nsv1c+j8Ubaw6lZwnMvQW23
         Dip04nTcK8eG/u9MoHvFmfoaLqfK+pyNTL98hdbbgZfO4haNgLgs6wrpldlJHIApUgGp
         lwMGRBwbmtHMMIe0vmazs6sUfW43XyJfr22I2ojMUXkyyzyxtisSuXqBvvWqPwwNcWo9
         Qdo7qheFI4Qp14QFxZe+8DZD9ws6FaqNpaIKjpCW1VD8SkkYvM4pVZCzeC9V4ofCt65x
         /JusV/BeeGwEFjTeb2C21Ev2GW/XMKs0riNqPHEVuWNTIpzuuSJwBjBuSmDZQT+sO34O
         nGrQ==
X-Gm-Message-State: AB4q+uH2ODrIt/LmK92vOURlFgYdqku2KikDr6zTV3mpDFtss+wx84GE
	s+1/yLtbCLGMwQtETc3Hu0g/5ELpnCLgPEXEEBuwaauSDQ4BMAzYjRzRqBzPZGNM2YZEE6ktYIC
	H4A4UTO4YelacSCw9aiSNZSqDyOgWU8PLzyLm9x7PZaes
X-Gm-Gg: AZFdTZfEgg/7GT1IU5jvcjYVk52B2pptclose/2t/XGNOQCiawRjPUsO2FgWVTLGIyz
	2um6atCQKaXSIdEBZXWTpdpJK3iXJocx27fANyLkEPgh8dWffjqa8EwXs8H4PvQxcpCiq1IA0o8
	XgC3poXZ7kdZbQ+GXIO9nekagvqL5xX4AiaeutnLozVGcVZRwXAUx0U27Mk/v84k49syyYPvSMo
	tkBpeolweHB0BSGeKlyckBIOdmRTBllzpNr+cG6FRiLNq5Iwng9us1jU7DIOVGFR77Rfc/+WXsH
	TwlPBF9orGN0p/KOOa18A6FukeRWgD/H5hEr8wH8W9qZxvOsmhpI38+kuXT7IqcwezjgIO2FtCK
	xOtPTnF+Shh4hWWyzUET8T5wO5vowU5RDJkyVa+AV0nnAmDdFjWjG5dYJ5AliahhZWfPV2hxsWS
	H5iOLbT6bZ0mlTYQ==
X-Received: by 2002:a05:7301:1e90:b0:38d:3bb6:c2e9 with SMTP id
 5a478bee46e88-38d3bb6c67dmr7826908eec.16.1798414185110; Sun, 27 Dec 2026
 15:29:45 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
In-Reply-To: <pull.2391.git.1797963952483.gitgitgadget@gmail.com>
From: Matheus Tavares Bernardino <matheus.tavb@gmail.com>
Date: Sun, 27 Dec 2026 20:29:41 -0300
X-Gm-Features: Aa3M54q2CvOlI8PnrL8HpYQUq-fwUD-GAHGonT0BcQh3XWTEm-OBRjAo3Tgmjiw
Message-ID: <CAGdrTFho33R4RrSC-9pddQkLxdH-JJQOxFmBndZvKqkbh7bD+w@mail.gmail.com>
Subject: Re: [PATCH] parallel-checkout: skip lstat() for files in newly
 created directories
To: Alexandre Zollinger Chohfi via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, Alexandre Zollinger Chohfi <alzollin@microsoft.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Tue, Dec 22, 2026 at 3:25=E2=80=AFPM Alexandre Zollinger Chohfi via
GitGitGadget <gitgitgadget@gmail.com> wrote:
>
> From: Alexandre Zollinger Chohfi <alzollin@microsoft.com>
>
> [...]
> diff --git a/entry.c b/entry.c
> index 03959a6c2d..3a1c9ba6e1 100644
> --- a/entry.c
> +++ b/entry.c
> @@ -439,6 +442,22 @@ static int check_path(const char *path, int len, str=
uct stat *st, int skiplen)
>         return lstat(path, st);
>  }
>
> +/*
> + * Is the path in a directory that this checkout created, and that is st=
ill a
> + * directory? Then nothing but other entries of this checkout can be the=
re.
> + */
> +static int in_new_dir(const char *path, int len, const struct checkout *=
state)
> +{
> +       const char *slash =3D path + len;
> +
> +       while (path < slash && *slash !=3D '/')
> +               slash--;
> +       if (slash - path <=3D state->base_dir_len)
> +               return 0;
> +       return parallel_checkout_is_new_dir(path, slash - path) &&
> +              has_dirs_only_path(path, slash - path, state->base_dir_len=
);

Initially I was worried this change could cause something similar to
CVE-2021-21300 [1], but since we call has_dirs_only_path() here, which
uses the lstat-cache that is invalidated on rmdir(), I think there
should be no harm here.

> +}
> +
>  static void mark_colliding_entries(const struct checkout *state,
>                                    struct cache_entry *ce, struct stat *s=
t)
>  {
> @@ -510,6 +529,22 @@ int checkout_entry_ca(struct cache_entry *ce, struct=
 conv_attrs *ca,
>         strbuf_add(&path, state->base_dir, state->base_dir_len);
>         strbuf_add(&path, ce->name, ce_namelen(ce));
>
> +       /*
> +        * A file going into a directory that this checkout created can o=
nly
> +        * collide with another entry of this checkout. Queue it without =
the
> +        * lstat(): the worker opens it with O_EXCL, and a collision brin=
gs it
> +        * back here, after the queue is written, to take the path below.
> +        */
> +       if (S_ISREG(ce->ce_mode) && !state->not_new &&
> +           in_new_dir(path.buf, path.len, state)) {

Should we also check `parallel_checkout.status =3D=3D
PC_ACCEPTING_ENTRIES` to fast-track the fallback path?

> +               if (!ca) {
> +                       convert_attrs(state->istate, &ca_buf, ce->name);
> +                       ca =3D &ca_buf;
> +               }
> +               if (!enqueue_checkout(ce, ca, nr_checkouts))
> +                       return 0;
> +       }

Nit: maybe we use a goto or extract this to a function to avoid the
code repetition?

>         if (!check_path(path.buf, path.len, &st, state->base_dir_len)) {
>                 const struct submodule *sub;
>                 unsigned changed =3D ie_match_stat(state->istate, ce, &st=
,
> diff --git a/parallel-checkout.c b/parallel-checkout.c
> index a0dddfd0bf..54666c6197 100644
> --- a/parallel-checkout.c
> +++ b/parallel-checkout.c
> @@ -13,6 +13,7 @@
>  #include "read-cache-ll.h"
>  #include "run-command.h"
>  #include "sigchain.h"
> +#include "strmap.h"
>  #include "odb/streaming.h"
>  #include "symlinks.h"
>  #include "thread-utils.h"
> @@ -29,6 +30,7 @@ struct parallel_checkout {
>         size_t nr, alloc;
>         struct progress *progress;
>         unsigned int *progress_cnt;
> +       struct strset new_dirs; /* Directories created by this checkout. =
*/

Should we clear this on lstat_cache_aware_rmdir(), just to be on the
safe side? It shouldn't matter much for the current implementation,
but I think it's a good measure for future-proofing.

>  };

Thanks,
Matheus

[1]: https://nvd.nist.gov/vuln/detail/cve-2021-21300
