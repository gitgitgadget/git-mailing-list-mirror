Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1797243676;
	b=khGQfukVdb9RuFt5HWEmp7ZO+jtERdfwid3Rgrv4nn43V15kHq6tdgj1i7DWtdFOlx8E
	 TqcUBFvVSRpdiCQ9RUZNkEDS/rsSrx52J7BouTYjv4QXuljrq02rSoadJOR7e83JF6/xh
	 hILvepkc01jEuQl/DXJ4vPebrulNVjKvKUs14MwjwVuauvsLuXtqoD2WlkroVx8DurckX
	 L9Z/nefZ+amfxGVc/jJ8BZzq7NHfmpHDR3hJDY0V2p0jUIZooLCPp4YPNDbAXYfqKRNCS
	 vQ09qKwdophg8ownMOabAVHSuo/c7Zks/W+kX5n++Fifcg+zOMEV+XWtNUUSfau9KIQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797243676;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:References:
	 In-Reply-To:From:Date:X-Gm-Features:Message-ID:Subject:To:Cc:
	 Content-Type;
	bh=gg6hbBWzrg+u9u2wcAklqb22G9tsqnFU3bpamvsQqdA=;
	b=pHw5FvqTmgMfzs+2mAHVnyKUWqA6iqnR3gvbXONiiQcp/42z5rRGY3Z5vyZt5K9qko8k
	 ZiW6Z8gy6r2F/TW5HtgGEf+yTWjwIsnHL+CeHv9YU75u05Tz+7UD4MlG1RFpiXSLniCZg
	 Sprd532bAOKHtKa2BDVFt7n/rZbbITbiZMZLfr/elxHpYEltFSD0EJWwuUP1mdwncwqHz
	 0gmGSY0rkEQ4Mh3KTYm9P+HoS4RSAYIZzx5VesmGvy8W0AgOW9IDwZ8vt5tnPOhyU4eFf
	 ZZ/eNFjcW1vjZpj7A66teLqBED9No8vtbFdbdRc9+vsbvYnL9D4zDx1qSm0Q2dXFV/A==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="xfZSLbq/";
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.128.175
Received: from mail-yw1-f175.google.com (mail-yw1-f175.google.com [209.85.128.175])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7C480606A327
	for <git@vger.kernel.org>; Mon, 14 Dec 2026 10:21:16 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7C480606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=xfZSLbq/
Received: by mail-yw1-f175.google.com with SMTP id 00721157ae682-8b4f4095a7aso29007887b3.0
        for <git@vger.kernel.org>; Mon, 14 Dec 2026 02:21:16 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1797243675; cv=none;
        d=google.com; s=arc-20260327;
        b=SwqE05c1irkZ/5dLXy9ogIJBp0iQub2cQQTHN7oM/RNZBtnnItku+ZjgSrXSIyndyg
         CYvRra2kNOaIxMupHNDS3lpO5/U+jyKFtMGoJbJoanwnJG9HWSSdtmLR4nZbBAFfABKw
         3kCkeQAysr1bWUQZ/SMkYHf26ANKEYjLKqwzppJZPdU6RdUkdu+TqLi9bDqNMGMJQpHv
         yJ6ysFY+YVetmZsWevGH6tmCBhhoCx1wYLKZOa5Wams05itKxjS3lH4rQ21FtsA1hAhh
         uGXMu37vfwxH0oMVelFGbQGm4eBjl5rIgvw8eKXVv/QtIEWte9vDcDmuFG9u0x2NlYXL
         5RrQ==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:in-reply-to:references
         :mime-version:dkim-signature;
        bh=gg6hbBWzrg+u9u2wcAklqb22G9tsqnFU3bpamvsQqdA=;
        fh=55I//K7IMbXHQb+TMHpL5egBCMFs4WrMhr0nlS8/64c=;
        b=LF/pZNTMZdaSKuXDYvZWPYynDRFTnrFqyd2wfZxYS9Vph+F5A1PC/QiiARV8x1P8b9
         Rd8hdZzdPqvVwKJvSokfaC1gdlhXgAcsnQIqSBS7+12xvanIbGTRs+/RHnhJHcAjct8r
         b8UPDass+OMbGZwDbPF9wkwKxm4i94qKryQTOoFQaYjIwppm+d576wNlXk6LnM8cJyAl
         gYrktCC2TqGNf+8NeJtyb40qaIXjrQP0rKSoMyi2XVWm7EkpFQuRSo8RW8OXfb4T0IaK
         mXwszKmwgDEBlMSEHhTHEu2Lsj+Rvr6Jb/zpqyVzNxR1vZXKlyyUeMEQmApA6yR3REMh
         v3Sw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797243675; x=1797848475; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=gg6hbBWzrg+u9u2wcAklqb22G9tsqnFU3bpamvsQqdA=;
        b=xfZSLbq/dkpt3XpCz0Y4e2ZkIX9oGCRrtjNFfEKT3trSVFmhoP9EKBYFLZBj/Y18Q1
         WhM4ZwcHvW47tS4IainnTOHw1iOVbf0u0QGGljHlsZ1VS1+pWGsLzjpM1pxtVpgx8WAz
         0rKbDqs44kS3hCbICJbnB+k3a6Wcy9Y0SbUNIzRkAf7D0eSE5DWXYpar/p17FE1c/zKw
         b8NfPKLoMgibW3eWlkmWRFmOncNBPF2W0NMno7PMfmwVrUA8UcedI+1EWmgVeGkEndL8
         gpHtdd+t/ivPl5qsguyrg5Z5egf2wJEJ9RT119gHUnWtwRycdVpgdywzMm1F6yWr9Mp3
         WPlg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797243675; x=1797848475;
        h=content-type:cc:to:subject:message-id:date:from:in-reply-to
         :references:mime-version:x-gm-gg:x-gm-message-state:from:to:cc
         :subject:date:message-id:reply-to:content-type;
        bh=gg6hbBWzrg+u9u2wcAklqb22G9tsqnFU3bpamvsQqdA=;
        b=ud8ESm+n5NhIpHhhVoTG/vIuFeQyx/fQdRtsXUwfUMBOlmvdx7orXym4mwC8uluY6R
         uLQGbOrM5WFOKxrbPlVE621w52fgsbHiI0RTsNMWfoOCtPUgYQmErAYfvzki48dWoS7l
         T8U00yTlmFOgAkeUbw58VEDOQX/wEDqVwHsmRj99sWkCdwmsgFF3G8wuFjiPVpbSkxbT
         uImMMtlCytPvxhnImnDhY/HCVu6irAlGdEElkbni52Zp9oZLXdPRfhen4WGRvPP49mu8
         aGI2qCc5snu2S3+MBxqrxramUs+9+oGSMt4mZj38+k1VO3zhn5a18nouoBBbduRYWwm0
         EwIw==
X-Gm-Message-State: AB4q+uF0lbg3l+l7PynWBzCdsuz4fxrqrHs1Mt6sh+CXqtkblgBooxLP
	ELQl7Uvxu66cCk0IQ4pfZKNJvUpv3pnSUBJJdoa9oWL9URr7qitDN+5EA2mry/zxbh7wgMz7Jdf
	Zj4hKaIKuGdddMYXy7dI91XwaEB14Jvo=
X-Gm-Gg: AZFdTZdfdoWiu9RMRi2LTWRf4gTEU7aWlweKmUekasHcSpFf+W6EN7Lab3f9ENGr9V5
	siy0ZXC0KAQSYJvoLdWiIqZ8nNwwXyuh/afFdqOMrdxzchcBa/sMIZwJwDIw1vsS9cRpe8B1AZx
	0MD8myNAIbgzIdb6nQW4ttYDUtsQPia8tbTx/5S2vW1v7B2TGWJqLzIlMS9Tvu/nl6tOxtl80zj
	TYUtoC0X7U1+x9TovkVqJyx1YCwVgxJ2BJr0dPe5nmSqkhMeoSMwRcdpw6QAKyBWER8ZLovtN61
	t7GWRneUBtURlgyhLUXOM174i3DfbE5S7HpwrkoPmSnLIk43MX3uoofrWIRLO9JnVsCC1gqcnBb
	25NqCmoeJf3kBiRAhQU1uSf+OZN1PgWLij3EqMz9Wu7WwjySyT1YZA4DcxGeABjGQYlici3M=
X-Received: by 2002:a05:690c:fd5:b0:8b2:e27b:95db with SMTP id
 00721157ae682-8b77260fa0emr40488997b3.2.1797243675516; Mon, 14 Dec 2026
 02:21:15 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
References: <20261213120151.202114-1-jim.carreer@gmail.com> <xmqq5wwwfmx6.fsf@gitster.g>
In-Reply-To: <xmqq5wwwfmx6.fsf@gitster.g>
From: Jim Carreer <jim.carreer@gmail.com>
Date: Mon, 14 Dec 2026 05:21:04 -0500
X-Gm-Features: Aa3M54oY6dP7wFwm9orMoBwHp2SWH0knOCWUS49qMacFXbF7y5sBQps7pAPV4is
Message-ID: <CAM+z4zzqWOccrCo_5MpLe=YWfHKxPVi8gZf=JFBFHe2_U=L0+w@mail.gmail.com>
Subject: Re: [PATCH] sideband: sanitize split lines as a whole
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org, Johannes Schindelin <johannes.schindelin@gmx.de>, 
	=?UTF-8?Q?Mantas_Mikul=C4=97nas?= <grawity@gmail.com>, 
	Thomas Bachem <mail@thomasbachem.com>
Content-Type: text/plain; charset="UTF-8"

Junio C Hamano <gitster@pobox.com> writes:

> Do you want to record "Jim Carreer" as the author name and sign the
> patch off under the name?

Yes, please. Sorry for missing that; v2 will record me as the author
and carry my Signed-off-by correctly.

> "in place, without copying" -> "without making an extra copy", probably,
> as a single-packet line is still copied into scratch and then santized,
> right?

Right; I will use your wording in v2.

> Widening these indices and offsets from 'int' to 'size_t' is
> unnecessarily distracting from the primary change of the patch.  I
> wonder it it would become easier to read and review if you split it into
> a separate preliminary patch?

Will do: v2 will start with a patch that does only the widening.

> We may read a packet, chomp it at line boundaries and process one at a
> time, but would we accumulate an unbounded number of bytes in the
> reader->scratch buffer with a crafted input that does not complete a
> line, ever?

If I am reading the code right, yes, but I do not think that is new:
before this patch, the unterminated part of each band-2 packet already
seems to be appended to scratch, sanitized, until a newline arrives.
The patch would then hold the same bytes, only raw instead of
sanitized. Please correct me if I have missed something.

> Hmph, so does that mean that the answer to my earlier "are we now
> holding an unbounded number of bytes?" is "not really"?  And if we do
> not exceed 64kB, do we still need to convert 'int' to 'size_t'?

My understanding is that scratch is only emptied on a flush, EOF or an
error, so a remote could keep sending band-2 packets without a newline
and a single line could grow past 64kB. As the patch sanitizes that
whole line at once, I believe the widening is still needed.

> This will not help against deliberate attempts to attack, but can't you
> notice the end of an escape sequence, long before we see the end of the
> line, and process it?

I am quite rusty at C and have been working on this with an AI
assistant, so I would prefer to keep the patch minimal, as long as it
is correct, rather than take on something I cannot confidently review
myself.

> Hmph, if scratch is still unallocated and an empty band#2 packet comes,
> this will now make it allocate, which is probably OK, but is a behaviour
> change.

Good catch; v2 will keep the "if (*b)" guard, so it does not.

I will wait a day or so for other comments before sending v2. When I
do, should I send it as a reply in this thread, or start a new one?

Thanks for the review.
