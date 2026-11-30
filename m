Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796048043;
	b=OVZvsydgG8k85ecX+F6jbog7OUEzfKxisyzmCeoPBMNzPNxwgPji702rofOpt2Qp2RrN
	 EzDPzK2XNki0Pl6UVfOP3IG4jzBKZ9CxPEmqsKwdNqIxCiJ7qlz05Mz7AJWn8n1xMz/tT
	 ljKnUcEEioKXC4wUezIfIGbmlZhQxXSW4FziOa/0QdTu2YDuIpFNf5hIX7LTw8HeJjwPJ
	 AHtqRB0YsPLNgbK+ZiW9xdTyr/UkT1gkb6pFqpvgxODKndHg5BgpXcgAkl1Od9U1eqr9X
	 05NOt6EnBxiAXl4ToiRDr0NNgRH34168Vda84eo1vR17KfwIHFyKNfHQ3y2ZtojSnMQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796048043;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type:Content-Transfer-Encoding;
	bh=IAjQJm1SSsOlrOTmCy9qBTXjQi0/96KVjlRaQPIy3Zg=;
	b=YKbHEk/tW+PShjD5wJKkklcDtIv5Zyu4XWbDlt5t2zpW7TRVmxxoe+lZTaTSQmNn+mhb
	 lxykolkZ1+JZPrkNN7YfzqKiJAU8/fNCJZrwukQ/pgptGEAQSdEXlj1gPH/KeRSMkuf0L
	 lOuE/+fGYGz9OL7A8jcUlyVhgn3Qa30ubVaQjlazf5HOiRvdJZujCQ6COd0fJMuyDRCAz
	 IPQewTip3g5ykhBj9QPg5D1CC0I/Hz0SVzr1EmLFaxGvVBqv67htq5QXZ0XjGNMJxnnQ0
	 PdNsMPv3VKityTKqHgyqNPXdnArx93/tQCXfKEHdYz4wMZHfX6VwWy+fu++z4kJWW5A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="bH++XQ/w";
	arc=pass header.oldest-pass=0 smtp.remote-ip=74.125.82.54
Received: from mail-dl1-f54.google.com (mail-dl1-f54.google.com [74.125.82.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 6506C606A31C
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 14:14:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 6506C606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=bH++XQ/w
Received: by mail-dl1-f54.google.com with SMTP id a92af1059eb24-1b5b93bdc2dso398090c88.0
        for <git@vger.kernel.org>; Mon, 30 Nov 2026 06:14:03 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796048042; cv=none;
        d=google.com; s=arc-20260327;
        b=FCfVEICmCEXnWy193Z8CQXAfUBsKGc/+7bA3DXLj04CkBXPUrsb2G65mMBhBN6dZX5
         6A+RD0GA/Zow3k5/ZCz1HtaHCr+SgECH8la1Dsv4HXKNLfpzQ+ge05vbeNkXRC09Ggyv
         B/NcAyw0M8BTUHri9ztOdgwvindYBwLgM7tJfnKbWjizIWaQxwwcD08vyjO7W9oK4yPN
         PVDNbHjNRW55IwgfigIt9UmVumjXsmHGF6IlL6prCFopE9EwCBMy9hna47r8nYL2x2dr
         x+kQZJhMJFv4LhhuYzAXXzYQxaF00DjDgyfqEEEnhNblttqC9Xak7RwH9IeOho7ZoDvn
         rg0Q==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=content-transfer-encoding:cc:to:subject:message-id:date:from
         :in-reply-to:references:mime-version:dkim-signature;
        bh=IAjQJm1SSsOlrOTmCy9qBTXjQi0/96KVjlRaQPIy3Zg=;
        fh=IlT1XuPZ17vC4UxFpc73tDcz2vFGmMA4AluYUro87G4=;
        b=UwfagYtjE7J4hbY/tJnJGtOGKZOMgCT/N8Ja6of8lcpoE4A56uxaKSCmG3N6Earrsl
         9QGctbJ8xf0WPbLUKPiySVZbLxwzOgIt1jZuvZzPxWbBBDUHcb53vQ54C7UGeKJi5tgO
         MnN+EzMdki2Jfv29AqlQLx9oltkBqWsqRZL2jw2uxb6BlPZd3zlwOi2WLGN28Q5F4/X0
         TdpH1UCfbCgql5sVclR/LmAYIu8JK+d1cumH2w5mjBUQgnEBZvASoYf+T3s5Ygbd3GUt
         IvLLwAe8t/DkeTQZQKLLGNrXbiijhERlAWOrO7oqjc2DWAw9jkh91y5YA3PvNEEvmiYz
         qCKg==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796048042; x=1796652842; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=IAjQJm1SSsOlrOTmCy9qBTXjQi0/96KVjlRaQPIy3Zg=;
        b=bH++XQ/wSZmwRGuc09sDBJmhN4HGIdzf2Gt+d0tionulk7KTBNUWVJKiwytCSu8BTT
         CbHKl6NL6RVHaI6xH60n64O+BuEZDP7+/qWRyQ9iMKPY57i/R1J8lYD5aHCooUAifxge
         xkZZ28umHIG4MAs1MfyDS6nWt4SF3odjJ+ImXkI/wCEnRHMiB180CHDfwDBJJ1++NHBP
         TNarnUlbq4RDU8Nn8pfPfvI9B5+GP+UWVSBvjdoqq6c8DfD9PLSinzT7WSoz/bSd/xzc
         +41Yow/Yozgs26kd9lYRBl5GQXMZJv2y0eh5Sn/Vx2CZPknJLOCMfenedEzrfL6jX1af
         RVWg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796048042; x=1796652842;
        h=content-transfer-encoding:content-type:cc:to:subject:message-id
         :date:from:in-reply-to:references:mime-version:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=IAjQJm1SSsOlrOTmCy9qBTXjQi0/96KVjlRaQPIy3Zg=;
        b=Bvufvv72f6jNui+z3BL1sru2jacptEL4uZLEcxWqRtrXGQDk79kT38BlNBIv10wKxU
         3QeXEgWQzghqFoDruCfsADFE94Ak7+JP9vvIPfLcqnI7lMPH4aB/BsYQHO1saLfp+IV0
         xXpieri/VzEaouBlBK8FIBojRLUWHOcK2DMwa8FrHOCvG6aZd+OzouAuSo8GrV7Q9Y2j
         cbd3ExGI0msk29U5+0CaC8IqqsqUCL6t8I/QaxylZC5qf3t4Q59z2Qex4Tj5GJzuJW5I
         saB/4EJSmCVKlNv5Y4cjdvuaWWSOj3WutoFrC/p9gcxDjpZfVhs3GwwZ4Dc9xZpovOcH
         uG1w==
X-Gm-Message-State: APuU4Z+abgO0gNchcsRM0lesds75Had6DKrhbdLgj7vvu1T6FLalhPXi
	EMkvtbG2wUTmSY743yj+6pTrgTl7Uw/2Jom7TTiKKhk3Si9siReBiHWrKeznrl2WiIRTssxrDBT
	YysyHg9sIG5s3pRliV70PWAfFbRqghB0=
X-Gm-Gg: AZFdTZc5WPwv4GXHgCylqUG7sCpnzShRGP+8rwInJQZtkbE91rrRRrTyg8aRdnzPhfM
	TQGrj9IGyD9eH/GnyOs3Cu4w3idEAb78uOidtFtMmzKGCSGmmSdD/jwWo4Q2/7Qsp7ql/L0oYh8
	nQCKJT4Mdei0uqiPYfelgv5vtPK5jxh0tttMi6NVbDeOEoqBiiEoPa+dxCje+lI5u8pm4CxdB44
	i+iEHsxIIWPuxibkzYJC24vKK6qR6nj+KkGlX8/A0r9+B0QJMu8wBlF0TKOZa3oUVJMWgx/SJoE
	/d4twggSH/MrQGrLb7E6EnmgGLErB3Kb1oGZb+IltVw6MKt9i3nKlttC3vWkyEbrr71h/Ea4UyG
	oEdtuhgTy7GR5iaPag9sd3BHwqQDw+p2JsRw33qeEOfUNPskoX5F+qDuxVXPJg1x8O742W6oNEI
	IsoupcW9mEpsh7dPh5yOGh4fHNmcYO/2cKNAipdOCbodqlBnRMY6t8DiY9NAr5FWToXzixOh6sq
	bLt2VWg0VY92HUDu3//hV30
X-Received: by 2002:a05:7022:1587:b0:1b5:a243:198a with SMTP id
 a92af1059eb24-1b5a24319bamr10460288c88.18.1796048042256; Mon, 30 Nov 2026
 06:14:02 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261128-ks-ci-long-test-hang-fix-v4-0-f117badd2e13@gmail.com> <20261128-ks-ci-long-test-hang-fix-v4-1-f117badd2e13@gmail.com>
In-Reply-To: <20261128-ks-ci-long-test-hang-fix-v4-1-f117badd2e13@gmail.com>
From: Christian Couder <christian.couder@gmail.com>
Date: Mon, 30 Nov 2026 15:13:50 +0100
X-Gm-Features: Aa3M54pHzmHGqbvbSy23KsQPnhN20xKdSkK5xmrXsrE_-NOfb-Z3TRFP_02pPg0
Message-ID: <CAP8UFD3V8hb+uHzCeEP1Tx8+kPi3rWyrTP7d_4QerJ6XPn+CtQ@mail.gmail.com>
Subject: Re: [PATCH v4 1/2] test-lib: run EXPENSIVE tests one at a time
To: Kaartic Sivaraam <kaartic.sivaraam@gmail.com>
Cc: Git mailing list <git@vger.kernel.org>, Harald Nordgren <haraldnordgren@gmail.com>, 
	Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"
Content-Transfer-Encoding: quoted-printable

On Sat, Nov 28, 2026 at 3:59=E2=80=AFPM Kaartic Sivaraam
<kaartic.sivaraam@gmail.com> wrote:

[...]

> Take a lock shared by all test scripts around each EXPENSIVE test, so
> only one of them runs at a time. Cheap tests in the same scripts keep
> running in parallel. Only the expensive ones wait for each other.

This looks good to me and we might want to merge this soon to unblock
CI, but here are still some optional suggestions for a v5 or a
separate hardening or polishing series.

> +# This function takes care of cleaning up the lock we
> +# acquire in acquire_expensive_lock_. It is defined
> +# up here as we refer to it in die().
> +release_expensive_lock_ () {
> +       test -n "$have_expensive_lock_" || return 0
> +       rm -f "$expensive_lock_"
> +       have_expensive_lock_=3D
> +}

Something like the following would check whose lock it is before releasing =
it:

------------

# Remove the lock only if it still names $1 as its owner, so that
# a lock someone else has just taken is left alone.
remove_expensive_lock_owned_by_ () {
       test "$(cat "$expensive_lock_" 2>/dev/null)" =3D "$1" &&
       rm -f "$expensive_lock_"
}

release_expensive_lock_ () {
       test -n "$have_expensive_lock_" || return 0
       remove_expensive_lock_owned_by_ $$
       have_expensive_lock_=3D
}

------------

This would limit the damage in the case (mentioned in the commit
message) where two waiters clearing the same stale lock at once let
two expensive tests run together:

- waiters A and B both see a stale lock,
- A removes it and takes the lock, then B, which re-checked before A
removed it, removes A's lock and takes it too,
- both run, and when A finishes it deletes B's lock, so C starts while
B is still running.

With the ownership check, A leaves B's lock alone, so the damage stays
at two tests instead of growing.

[...]

> +acquire_expensive_lock_ () {
> +       local owner waited=3D tmp=3D"$expensive_lock_.$$" misses=3D0
> +       mkdir -p "$TEST_RESULTS_DIR" ||
> +       { expensive_lock_unavailable_; return 0; }
> +       # The lock is a hard link to a file that already holds our PID, s=
o
> +       # it never exists without its owner recorded in it. Remove any
> +       # $tmp left by a dead process with our PID first: it may still be
> +       # linked to that process's lock, which writing to it would empty.
> +       rm -f "$tmp"
> +       echo $$ >"$tmp" ||
> +       { expensive_lock_unavailable_; return 0; }
> +       while ! ln "$tmp" "$expensive_lock_" 2>/dev/null
> +       do
> +               if ! test -f "$expensive_lock_"
> +               then
> +                       # Nobody holds the lock, yet we cannot create it =
(no
> +                       # hard links, disk full, ...). Retry in case it w=
as
> +                       # just released, then run anyway rather than wait
> +                       # forever.
> +                       misses=3D$((misses + 1))
> +                       test $misses -lt 3 && continue
> +                       expensive_lock_unavailable_
> +                       return 0
> +               fi
> +               misses=3D0
> +               owner=3D$(cat "$expensive_lock_" 2>/dev/null)
> +               # A lock carrying our own PID was left by a dead holder w=
hose
> +               # PID we were given again; we know we do not hold it.
> +               if test -n "$owner" &&
> +                  { test "$owner" =3D $$ || ! kill -0 "$owner" 2>/dev/nu=
ll; }
> +               then
> +                       # The holder was killed without releasing the loc=
k.
> +                       #
> +                       # Another waiter may have taken it over since we
> +                       # looked, so only remove it if it is still the sa=
me.
> +                       if test "$(cat "$expensive_lock_" 2>/dev/null)" =
=3D "$owner"
> +                       then
> +                               rm -f "$expensive_lock_"
> +                       fi

Here we could both reuse the remove_expensive_lock_owned_by_() helper
and be a bit more verbose, for example:

       # Another waiter may have taken it over since we
       # looked, so only remove it if it is still the same.
       if remove_expensive_lock_owned_by_ "$owner"
       then
              say >&3 "removing stale EXPENSIVE lock left by PID $owner"
       fi

The extra message might help when reading the logs of a run where a
script was killed.

> +                       continue
> +               fi
> +               if test -z "$waited"
> +               then
> +                       say >&3 "waiting for another EXPENSIVE test to fi=
nish"

This and the message in expensive_lock_unavailable_() use `say >&3`
which prints to /dev/null when `-v` or `--verbose-log` is not passed.

This is not an issue for CI runs as `--verbose-log` is used then. But
someone running tests locally without `-v` might wonder why their
local run is stuck.

With Meson, or when running scripts or `prove` directly, nothing
cleans test-results/. So a lock left behind by SIGKILL (including the
OOM killer) can still be there days later. The same PID could then be
reused by a long-running process of the same user. This would result
in the script silently waiting forever.

In such a case, printing something even if `-v` or `--verbose-log` is
not used, would likely make it much easier to understand what's going
on.

So I would suggest sending this message, as well as the "running
anyway" and "removing stale" messages, to stderr instead. There are
only a few dozen EXPENSIVE tests, so this should not add much output.
The subtests in 2/2 that go through the stale lock removal would then
need to expect that message on stderr though.

The message would also help even more if it included the holder's PID,
for example like "waiting for EXPENSIVE lock held by PID 1234".

> +                       waited=3Dt
> +               fi
> +               sleep 1
> +       done
> +       have_expensive_lock_=3Dt
> +       rm -f "$tmp"
> +}

Thanks.
