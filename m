Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.50
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798549009;
	b=Xr4vKJd96ndZEYC/IT+E99a6EBduzNUv4PkUGDxIUTdle6F6W839/vGcTD1t5MR071oQ
	 vYHLkzYlI47ADlk0VTqOqPf9Td6Bsfcjz7XggcF8ahijDKqkJzrD4M0FI0orRcQ8GM2dF
	 lAIh1SX0h+VM4RaCRhcrN7zc0Ah5z6+tMlagyS2rHZJZTbHBZATbSSnyHBNAkBQpYjSxU
	 ifH1PebcEZXzlWxTKlIyGTeWEdoM3j3mFW1SSD6nDkmQgb6zjCUer6T6n8gZ+lSvsEbTJ
	 3I1Gpxw21/1A18qeRr4Is3mluALegie9cRbRAFxxoraNvXTWzUqWzAKAb1Dtx06mqpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798549009;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=JsdPfy9OHN0mqaVJh8YyMlasy811ZERL2nWutm757ag=;
	b=WyzvZ6GRc7LhmBD6FZmd6NBV5nQ91GyxJjEfSVqfNWgPP3rovKvD6kiHIBoP3NNcBpvl
	 5E2QIr3hW+m8oXkXv/d2T4psbhcP7JeGNDzwDcTzyuFIWQlWqNTvGZWOLgQGq5IvLH1Ik
	 ajjDbHrIDLHnmoEv9FIfu24aR6+ss73bhcr+dyVcNldmljXMgeEuXIbP74uSyp5OweCz2
	 nJNJQsQsj377Qiv+BJ2Mw1qJhaNupD9Mkw8SpZ5wGT7Zaj5sfblfKZ5/hYO3yjvIHLH4e
	 FlS8VfvuSwPLDCtgCp0dT9KdqCFZnlwTC3EpAA8Ck3mQqt6lssdpeiXyvhlvNAaEgjw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kE2XiSxi;
	arc=none smtp.remote-ip=209.85.128.50
Received: from mail-wm1-f50.google.com (mail-wm1-f50.google.com [209.85.128.50])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 574C0606A31F
	for <git@vger.kernel.org>; Tue, 29 Dec 2026 12:56:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 574C0606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=kE2XiSxi
Received: by mail-wm1-f50.google.com with SMTP id 5b1f17b1804b1-4bdb38d83adso44435435e9.3
        for <git@vger.kernel.org>; Tue, 29 Dec 2026 04:56:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798549008; x=1799153808; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=JsdPfy9OHN0mqaVJh8YyMlasy811ZERL2nWutm757ag=;
        b=kE2XiSxijAyQ8qwK2ZEW258dlJR4zpdSq+nt85qGn3WxJWjX/6LR23QfIMz6aocCPT
         KOXJuF0PhS3y8ei376GH+MWj11Ptc+YG2gTp2Nt1G6J8RNKuXCsyYKDMH/cQGsGYwN1v
         izH1cSnQVuRhVgaELDuPpjKp7ifoxnN/kJQ9BnomidO3Z9hA8wwEFBYwTzdVbUTET4aG
         BTldg85wZI1Xry/LF2Th+lOyGZM9PXITDQTdA8CHz7ZJXL5lgfNmqn8KIobKdhOd7qJK
         Nv4IhWe/8UcIySw0Q8QO0Sn/mE0C4S1Hcu7+YmRFM0zVwgHIJbM8CvFN3zL/zK/6bdIJ
         2bSw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798549008; x=1799153808;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=JsdPfy9OHN0mqaVJh8YyMlasy811ZERL2nWutm757ag=;
        b=klcGVP+xCijjubI4KjzibP1v3UEGNRhPkiZf6ETqtIUq+7/CTv3ivHegmZHv2jNeoS
         R2Dya5SgK+S4C//0gwdlcCH5rd1uRBFdSGbPk/Tb4HzViBB6YXbmVlSV15gBSgVJ2GUh
         kj4TFNuT3bJXELm631tp1UgbKji9o/WPmDDOQp6EQX9nMH33U9s170v8bwmqyi0cMqzr
         lrVxCbFhEVXT+8QUSwFHDkM/aLnYsc3KrD/TKR8N2ptnIZ8lvxL3BeLl7cc8hCwHwJ6/
         MMeyJRXxEoTE4QyEGCf0bMlxdW87tyW9lyCw2sivk4DR9NVLvdNQdFEi25W9rosL8N7o
         xaLg==
X-Gm-Message-State: AB4q+uGVP7P1sdcljEQ8mTAAsV8gGiryAskFBFIzkz6fyW8DnWiLU/M3
	9jy5cBeWRDzRk072pS+c05Vvl0rnu7XZK7dInZpnrdbyW20lvOWnmfji
X-Gm-Gg: AZFdTZesKTIBhzL5bh6lfa3BLjuFzK4NP3npYFAPy4+ylkZUSd1MB4Kw5CsfvCrJboR
	WhByKf/sclkDSme31ySCP3QY736/Sk8By3bHL0NE9gM87i1ZzzGTn2KsYx/9tIjlj0MDa8HZtx4
	epbQCFO4MANoqy5CP31ebZOgX8M6bMGc9KVZqT9n42Oy0PQxbLbMxoy6TQlKjpdkBvfgW2e42W2
	fDETvS5S6vfEgU4KPSCgjqPxlszMPTezYZ9KeYWEoiJybyIesjb72ChaY9yIB/ueP4QvusKQduq
	0OPK2NaAt2el2YLSYZJdZCnUSKTVtNNUsbuIRuCB3RV8JRoEMPZPiyYTg+o7ILALvy80d9rMe/Z
	RQbBqLhFYfXUkx0aRIN5GmWxeYAGGIRYBnI+BHAIay0M62Kdi2oR34NhlfeQBO24LmPKaIw0Zrn
	BZ1cisjKQLKbLyhON5scKuTU//NyDKkPDjlgr1JhqA9WbyQG/frqEV2CTRQ443WVH7vCBXrNgmf
	urLJ16BaOqKb7k7BwM6Kk7PNV+kLY735P3iHlI8SRXoQHDzkOCE4hSUrj+LknwCzblks/0Dz4gj
	JWNDLNIRMP66dXdQBpQuPTD9U7kDiWX9WxfKVCXYKebfJqbS7yDigpM57+qYGdYG0dmupgeCzBx
	a34O+hPWXYFeSo8jhl3/a+kTTQ834YeRcr3+AUQQCMRU=
X-Received: by 2002:a05:600c:4e45:b0:4bd:c09f:8d76 with SMTP id 5b1f17b1804b1-4bdcf8d6febmr373869035e9.24.1798549007465;
        Tue, 29 Dec 2026 04:56:47 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bda3a8ccb2sm535226435e9.1.2026.12.29.04.56.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 29 Dec 2026 04:56:46 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org,
	Jeff King <peff@peff.net>,
	=?utf-8?Q?Ren=C3=A9?= Scharfe <l.s.r@web.de>
Subject: Re: [PATCH] pretty: add %(body:trailers=<bool>)
Date: Tue, 29 Dec 2026 12:52:56 +0000
Message-ID: <20261229125256.3401-1-andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.0
In-Reply-To: <xmqqse0qlyuk.fsf@gitster.g>
References: <4e6e2c256ef7d13dfc31cf0235f6163cc1509fca.1795153464.git.andy.koppe@gmail.com> <xmqqse0qlyuk.fsf@gitster.g>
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

Junio C Hamano wrote:
> Andy Koppe <andy.koppe@gmail.com> writes:
>> +	opts.no_divider = 1;
>> +	trailer_block = parse_trailers(&opts, msg, &trailers);
>> +	trailer_start = msg + trailer_block_start(trailer_block);
>> +	trailer_end = msg + trailer_block_end(trailer_block);
>> +	trailer_block_release(trailer_block);
>> +	free_trailers(&trailers);
>
> Calling parse_trailers() with '.no_divider' set to 1 at the subject
> offset mirrors format_commit_one()'s %(trailers) branch, so both agree
> on where the trailer block starts and ends.  It does populate and
> immediately free the trailer list, which looks a bit curious.  I guess
> this is because trailer_block_get() is file-local to trailer.c, which is
> not available to us here.  We could expose it as a helper function if we
> wanted to, but the trade off there is unclear.  I'd say we can leave it
> as-is at least for now.

I had looked into that, but decided not to entangle this change with
trailer API design (and documentation improvements). In my measurements,
trailer_block_get() accounted for about 75% of the time spent in
parse_trailers(), so available gains are limited.

Nevertheless, I do have a small follow-up that makes the third argument
of parse_trailers() optional, so callers can pass NULL to skip building
the trailers list. That would be used here and in the fast path of
format_trailers_from_commit(). I can send it separately once this one
has settled.

>> +	if (trailer_start > body) {
>> +		/* Include the preceding blank line in the chunk to cut. */
>> +		while (--trailer_start > body && trailer_start[-1] != '\n')
>> +			; /* back to the start of the line */
>> +	}
>
> Do we need an "else" clause here, IOW, can trailer_start be less than
> body at this point?
>
> The caller in format_commit_one() does
>
>> +			format_body_without_trailers(sb, msg + c->subject_off,
>> +						     msg + c->body_off);
>
> where msg+c->subject_off is "msg" and msg+c->body_off is "body" for us.
> IOW, "msg" is the first line of the first paragraph in the commit object
> body (which is taken as "commit subject"), and "body" is the first line
> of the second paragraph, with each paragraph separated by blank lines.
>
> trailer.c:find_trailer_block_start() clearly says that the first
> paragraph cannot be trailers and skips it, so we should be safe.  There
> is no need for an "else" clause there.

Right. The if() itself is still needed for when the body consists only
of trailers. The blank line before the trailer block is then the one
separating it from the subject, which isn't part of the body, so
stepping back to it would make trailer_start go before body.

>> +test_expect_success '%(body:trailers=no) ignores Conflicts: section' '
>> +	test_when_finished "git reset --hard HEAD^" &&
>
> This is not quite right way to set up test_when_finished.  You are
> assuming that at least up to your "git commit" things will not break and
> you will successfully create one commit, hence HEAD^ is the right place
> to go back to.  If you fail before managing to create the commit, then
> the following tests will run in a repository with one commit before
> where this test started.

Good point. I changed to using commit-tree in v2, to avoid moving HEAD.

> It might also be nice to exercise "trailers=no,trailers=yes" and an
> invalid boolean value such as "%(body:trailers=bogus)".

Done.

> Overall this looks nicely done, except for these minor nits in the
> tests.

Thanks!
Andy
