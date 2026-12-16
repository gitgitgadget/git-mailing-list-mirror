Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797407859;
	b=Btjhe1eFIaubxE1rvW2i0cfIxFghW2aUeyc2dEyLo+LnXa0Mz81zbPKlKzAiYXqPTDj5
	 8KC3u+A26VRDRm/WBJ5MPL3COJ6Rq9Kw/Htrr6TpMLbsNUARX8OqafXL2Fdo9Z84LP2Hk
	 5Lbfvdx3TbMq0qFnJy4LF3GvzkUiD6e8ZJ1STssHEUc/j+/+nnuQUglCN1VruJZxX2U3B
	 b2Nc7Bsk5YCfaZKoUI3ofSq0MOgIKgXcthBCgOIOvVdpakfMdi1j/QEpSxIAWIdcsJILv
	 SAPUd5Imj1IrXBHhqI7pPkcVCm6n0jJxgccQtmGjnLlNe3DUUANhwNJf26X7/QQJ2RA==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797407859;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:
	 MIME-Version:References:In-Reply-To:From:Date:X-Gm-Features:
	 Message-ID:Subject:To:Cc:Content-Type:Content-Transfer-Encoding;
	bh=MhDoaaIql1XSV+20amYN6j6JRCGBcgBVIh5ekHKkR1w=;
	b=rrHl9Mmry3G4h7L6LnLYv3v9eGJrHUD6N3FTxerm6MfZYwS3zdK65NFQEnIjrHyAYJv1
	 Xip3AYIjjnsLdebqZKpnFXVodZQWaqq0RDu3KkTDuP6DPUedKkUCmNWC3km4USNL7FmWW
	 o3TuvsYWb3ZzhgQhO319EcK5iGjCoisn7K/Z/NJE5nvUs5xCF+sjwZkhj9jyHH26XYIK7
	 iWJuZWGObCjZqlqORrYl8w2QO150tOX/kP3J1UhVkoWJ58M7eV8bubbRDpITmLSvPYv+l
	 FV1r33tkOKuCVeHRmYwsA0/eIqP+qNrPAfM3aXQ8zRLz+Lrs+rlZ1dZl6O2W4gBfIOg==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8G3rC1W;
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 99956606A31D
	for <git@vger.kernel.org>; Wed, 16 Dec 2026 07:57:38 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 99956606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=i8G3rC1W
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-387486ad5abso3076381eec.0
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 23:57:38 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797407858; cv=none;
        d=google.com; s=arc-20260327;
        b=RWlKnsejbuA9bMSUokCq3aPAJ6GvhMSvPpclC75GkFptUw7pHVDlpsk7ZLWe+rAqH9
         eQUKf/iHgCwQVtoFgeeKI3CZ6tr/uz6LuUwNvOw5ydBcXKy9mu7yDvdm1NvTDAGL49RR
         W1lb7/DbHLWzBtfaBTsLcMYM9mHkL8TviiR18DXyjugiI4mB6E9JcRIi9vOecVO+A7hM
         Z8Py7ovfsltnpriWuwND2AENmLPV25RsOr/NSvxlNFFzAWxRY750RF/FbDdcLbbOSjfH
         X2o/+UZwmiR6a1fUC0TU7SD6rzchaoR+ga0hjcfTRlPaJm/K/MUH7i7denpfwP68ZEmX
         lduQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=MhDoaaIql1XSV+20amYN6j6JRCGBcgBVIh5ekHKkR1w=;
        fh=rc3rHBAz3WtYeFqpRF0HHh9xbjtmVGxwFn1uLnVoMic=;
        b=Z1MCwAM8xCLS/Iu6uDTdzPi5a/nV/dL9WcGW1x2Sb4HK2vIQLkBrF3VMMdGPQF4QAW
         qI/hTu9HdwHbA2DwrrSnCkx4moDJhD5l8Z3GRvaJu941uaJWUcNe0P9cptOLG+CLjjgy
         gF0kqm/O5J9HX/nlNganbRaGo0NqxzZDlQQEyoI2nESJlgu7Wcp/xdPJy1EiDIhWhSTQ
         aLTtZk7R64kjFEdtgIaaDVwQMPZkl/nut9XRTmyURQUzGMRnHlXxI/MrB+XIq9OkLoh5
         8VTnx7PtyK7a4gx5SheWgR4CSUvC+AnK5DsqHT4+9G+8wEjjthKkV3JUK+Wgel+ly/+c
         G4xA==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797407858; x=1798012658; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=MhDoaaIql1XSV+20amYN6j6JRCGBcgBVIh5ekHKkR1w=;
        b=i8G3rC1W1o/QLLSONQqV175JY3gbiVtR01JgHPa4GYESCymui4EwnQ30Ncdjg05L7v
         7IP7O13c8JFko9A9C+yiKR+c/y+xhFVxxsXOivYK61a/vBU7jPvEObCQWutOBG99Jyup
         v87+D2+mKBk6oda3z8JEy7o7pKFMaqGB72+0q7ynkDd8wjud1skaOt1hWQf9i3Cp6I7K
         lFM31KBFuhHoe6YfJINqasaYg20W2/G5H97DLp6sLERBMeKpHoYL8JlJKEK5Wjd2tplw
         lslkvET35HvwAll2bnrDg+pXY70xrj6+qxdW48Ghp0WfywC+CaX/htcBULZZYpid7u2Y
         xYew==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797407858; x=1798012658;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=MhDoaaIql1XSV+20amYN6j6JRCGBcgBVIh5ekHKkR1w=;
        b=b+DdUWdBo4jn0bn3+jv/VXiVLy9akq2oAIn9Zz8Lr+PaLeaC3ykLGcaYHDn8Cr12dr
         hWL8eWVg+8MXcUuH1h51XsbMIOyfO4fJX1p98iMFL+tABu7OGppSfUIuzPRaIPdX8otu
         FSYXHqiWUKSBLcbdHwZg8l65Qg2BXGeCXOb1DO8oiKeMYrT99n8wqMq8Q1jjKbQzeHA7
         Fjjf6JfVwD7azc4UhnB6MF/7JhFp0ikuaFLO8V3aJTpk1W8mnaZY4fdun8WroGwFDdc+
         0WivrKlVx3xW4bpQ7VAsay2pWOxF+f0bM20Cd2MwlroyF43ivH5ecazfsVhVpQylw2WP
         aNVQ==
X-Forwarded-Encrypted: i=1; AL+hErGwKkTct+kLAUo5YdX7R624WkArQwv0sAYj1/TFHVeBmcM8r1WZvJCMM5TPdOdAAS74lrI=@vger.kernel.org
X-Gm-Message-State: AB4q+uESfgnfOrW33HMcpCE2QlkWhMgyfJXAjx9Repd9NW9ozAnhRt/e
	3SHzOr6hzfok7YkOw8kiR0S732qngaLL3Gu2DJvESLDRAhJYEiMp66tOPKFIJ6z6iUIHkOuv+sW
	zImDsvIhY2hjx18z0ka3xSHcL1w5Ik/bZTFeb
X-Gm-Gg: AZFdTZd7RbtJ6v8PQ3lxMKdDAYC7QuQfgi6GEH5zdyp1L8S8gaDKxyjIDgAHsPN9I0P
	zp8yCFXvf1H6Vtgw9ibObJJcCYSdngsCAC3zge1IoNbnRmkF+iLfOpo+N76MZXZxtUhtlWUx6Od
	Nh3+kvahVOvVAXzFda8MoFN+dlakUCBPJfxXCUDKLtnXqby2NRAzwedcrNFen46HuLXPoJ6kK1+
	cbO244sl0ki+FfY11V1ZqmkjjYa++zSRq+c9PtQpP3h5s5LrnbE6JFaeQKh8jp+GhO50NszTLYe
	79ddJW/zm+r8JJTSgijgkvWHt1Fm79Jy3SQO2e3ZBEpDTv68qxNrQmsn+SaPBNoM0v7s832VbQc
	pdtkxZ4mVC9qISzBZz8ehQLlxLlVdUEohV5Vb5ZpFsKtz4AYqN6SdwMalqi+e0ZqAtZic3x9gtc
	cuTCSl4MIF9MmM4/CWUnp/5u/DFJLpDmUKwlw0+VnWqIG8E2/Wht9udx9fQTw1tuyIHi7yNvzrv
	rcELYJFaxDlBVINDp9GZ26UaIpl23Tqi9KQnwyvnq8t5Z0=
X-Received: by 2002:a05:7300:bc10:b0:389:ad60:9c8e with SMTP id
 5a478bee46e88-38a540bcd96mr2752947eec.9.1797407857491; Tue, 15 Dec 2026
 23:57:37 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <pull.2314.git.1794607911.gitgitgadget@gmail.com>
 <pull.2314.v2.git.1795571091.gitgitgadget@gmail.com> <CAP8UFD1Yn5wDpZDeuNrzprFoACBgCn2o=eFOakyUjntQkEqxSg@mail.gmail.com>
 <DS1PR12MB999187EE0AE14CA08F2368CB48C14E2@DS1PR12MB999187.namprd12.prod.outlook.com>
In-Reply-To: <DS1PR12MB999187EE0AE14CA08F2368CB48C14E2@DS1PR12MB999187.namprd12.prod.outlook.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Wed, 16 Dec 2026 08:57:25 +0100
X-Gm-Features: Aa3M54pxCpjHhzvjcssB-TnbU84_fUz9zktBPx0ZDmcLRjA5dXXnTlSSQRafNwg
Message-ID: <CAP8UFD11nF3BA9UVT0GBucRJ=p_cPRLArgidqhpvvQC+j6Taug@mail.gmail.com>
Subject: Re: [PATCH v2 0/2] repack: write filtered-out objects as loose objects
To: Adithya Chakilam <achakilam@nvidia.com>
Cc: Adithya Chakilam via GitGitGadget <gitgitgadget@gmail.com>, "git@vger.kernel.org" <git@vger.kernel.org>, 
	Martin Fick <mfick@nvidia.com>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Mon, Nov 30, 2026 at 7:33=E2=80=AFAM Adithya Chakilam <achakilam@nvidia.=
com> wrote:
>
> > > This series adds --filter-to-loose=3Ddir to git repack, allowing filt=
ered-out
> > > objects to be written directly as loose objects into another object
> > > directory.
> >
> > What if someone wants to write the filtered-out objects as loose
> > objects into the repository's own "<gitdir>/objects/" directory? (Also
> > it looks like in patch 2, passing the repository's own
> > "<gitdir>/objects/" directory to `--filter-to-loose` might currently
> > cause data loss when combined with `-d`.)
> >
> > It might be more coherent with how `--filter=3D<filter-spec>` and
> > `--drop-filtered` work to separate *how* filtered-out objects are
> > handled from *where* they are written. For example, with an option
> > like `--unpack-filtered` (or `--loosen-filtered`) alongside
> > `--filter=3D<filter-spec>` defaulting to "<gitdir>/objects/".
> >
> > One issue with reusing `--filter-to` for the external destination is
> > that, despite the documentation calling it `--filter-to=3D<dir>`, it
> > currently takes a pack path prefix (e.g. ".../objects/pack/pack")
> > rather than an object directory. So its meaning might differ between
> > pack mode and loose mode. Still this seems worth thinking through
> > before going for `--filter-to-loose=3D<dir>`.
>
> I like splitting how from where. My use case is writing the
> filtered-out objects as loose objects into a different object
> directory (one an alternate or a large-object promisor can read), not
> only into <gitdir>/objects/.
>
> With something like --loosen-filtered, how should that directory be
> given ? It seems fine for --filter-to=3D<dir> to mean a pack prefix
> normally and an object directory with --loosen-filtered, as long as
> we document it ? Or would you rather have an optional argument, e.g.
> --loosen-filtered[=3D<directory>], defaulting to <gitdir>/objects/ ?

Sorry for the late answer.

Yeah, I think the cleanest would be for `--filter-to=3D<dir>` to mean a
pack prefix normally and an object directory with `--loosen-filtered`.

I don't like `--loosen-filtered[=3D<directory>]` because I think it
would be best to keep the following design:

 - `--filter=3D<filter-spec>` always specifies the filter,
 - `--drop-filtered` and `--loosen-filtered` specifies how
filtered-out objects are handled (defaulting to "pack"),
 - `--filter-to=3D...` specifies where the filtered out objects go
(otherwise they go to the default location)

Note that `--filter-to=3D...` could be improved so that it could also
accept a <dir> in the default mode. (The same should likely be done to
`--expire-to=3D...` in the same series, along with improving the docs
for both these options.)

> Also, My idea was not to support the repository's own object directory,
> to avoid handling all the cases that come up with -d. Is it okay to
> leave that for later ?

I am fine with that as long as:

-  it's properly documented in the code, commit message, etc, and
- `--loosen-filtered` without `--filter-to` die()s with a message like
"--loosen-filtered into the repo's own objects/ directory is not
implemented yet. Please use `--filter-to=3D<dir>`."

Thanks.
