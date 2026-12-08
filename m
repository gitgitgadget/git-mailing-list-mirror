Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.43
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796723630;
	b=PQnncLA6uuQAFn9WiAvfYX+SPInwLp+bfpt3cTXYsvpPzClA1FjCyz02V4Pb8Bwx0AFg
	 rmuVIMEO5Lq9s17gjKCdWbTD8S/4b2jPRDr6ch3YSpsmolWqfhkClzkkkzk1SZ8sw6gaR
	 6kWChjxBSVhLaE6vJ03P2zdmPjaLmGB8cyq19BCDo2lMzEBIPrgoZ21rCyz9JOGd70xZc
	 YjXHNSjKHAjCkyISrfgTrVVG0oDO8ZRRyV8fwAlBbCF6j6/MTaZ/LRM6cmKO6CNH2MGR1
	 0j63fqo8Lqg9hv4GdE0iZalratBMcoW3UrvDsFpTxpdyByVhKFZctbhW1u5XNo+2+sQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796723630;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=1DQKk/q2+MIvnEDNCZgd/tlGa8InyZk6wRxdLfUIkcA=;
	b=bL4tAp78ceRmeYbmnJ0UziZkGYwziPgD/U6B1pzs7rvYQQdyw3eRwz6kbHChHWP+E+nM
	 dewc7CdflpHEGbOqspcmjGFpON5FlK3BbNnTyd5sY9T8mgv/1wxWtZOPnvHwaxFXcF6UC
	 I6PrW+G63OUGuHrpQh6IfCCnIbD83gvtGu88xIccV4bTntE2jZ0IpwOdDIXUsutOnLk9t
	 s8SEPptKTXZrSxjfAYK6adY5XhghM4yafXcEguqnoUDrj4e5IXmsy5+RMatYMzTKntZvg
	 lL/N53XyLbASQoEM/BZ7+jOVjMwXasC9pZVY3dJ8SisRsQ7BMHjqtmFgHvnOeKQinZA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fg6AQQ1p;
	arc=none smtp.remote-ip=209.85.128.43
Received: from mail-wm1-f43.google.com (mail-wm1-f43.google.com [209.85.128.43])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0FA2F606A338
	for <git@vger.kernel.org>; Tue,  8 Dec 2026 09:53:49 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0FA2F606A338
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=fg6AQQ1p
Received: by mail-wm1-f43.google.com with SMTP id 5b1f17b1804b1-4a9a8d6cea8so7532285e9.1
        for <git@vger.kernel.org>; Tue, 08 Dec 2026 01:53:49 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796723628; x=1797328428; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=1DQKk/q2+MIvnEDNCZgd/tlGa8InyZk6wRxdLfUIkcA=;
        b=fg6AQQ1p895PgixbiC8Ey0z7MmtcabX8BJbmlwvwyaJwOcJ4Che/csq+Jq6n++52Q3
         AEJNTNVs4HsPW8M+MG8Si1YFG9EzWswQcnUOfK6m6QZxQhOnt7OMThn2/WpTeKKZKeZT
         eDFZ0Pvg/TQKw5I6AQEhLM7EGifynyBzkrOUfp/LnBIz0RStHbD4JOpwCbNs16IuUFCK
         e9XTkR6nACntxTndENeLkusUvCUi9VKVRRAqHk5MTtbRlTqVjrNqYAst2wXzhVO1olxW
         UTDPnSg2snlBqx/3WVBbQR8+0UkweVzp0dKK+n1Kq61jaox5NC1Wtov3M4R4CdBDnTi0
         jhjw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796723628; x=1797328428;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=1DQKk/q2+MIvnEDNCZgd/tlGa8InyZk6wRxdLfUIkcA=;
        b=bH6W4SryJIgsXYtrn88dtsWEcuXsMqpqqT/BOzW1rAP4++vx03xDZnbqb6OJDLnbEJ
         BlnzEFRHxHS6lyfT7keFvZTMCQAb4GKGGB0K+Isuqggg/GUFPQPFKOioAE9f8NHYo82Q
         Qv6uvhS6f0cspDqgJy2Mbvg+2AfdjaYvtzvFbkObmfGsy6+BEsdwnpffkbbmeeFbCVWx
         UbrjoT0gBL+dOlRFI3UeSDPlXJj7CIiPiJfjDrNhSUBZJD1MSkpLwfQVftIO5T/ke9wL
         F02vtp3WqqMvdz5I4z9FF16uJXsn9qx0TGRDyflCTfxheUg0hqEi4IKELmylIeVDSrtR
         Gk2Q==
X-Gm-Message-State: APuU4Z/n5U681C5gDlrIFb8pFflQZYDz5ftubvq58yBR+QtS01IyTjj6
	++3dkjpkDVK2cerTkmalbH/2Zwtr65vyvjLWCqKWvwPmbTKpHcLpspj6n+WFdg==
X-Gm-Gg: AZFdTZcHTeocJ8bVUmhs1Dg6eSljioD1LcpU4CVksiTJDCbmSlqMjXgfuB87JmkbhIS
	Hok62PtTlPGMIUYBxrbtcqOM3e01dEmBMkeqcdKgdxpU+m3m+fxQ9SDPbv1dITmuvAMfTzm1+ws
	X86MJBy62FqvJZs43FqMr4Tmdo0tKllbS+bjzu7ytERTpSp7bkfqIB0W2lQaHWc4E5iQLzTy0G6
	YABlff0D3YQGX0Kn3ll/y1nm7zjyduSLXjCHUR9Ij2Wdxx2qfiGLglXtma5fm+VM0keD75/qkL5
	+JopFxYnW4V6VmOkHMyq4g1fuLCDgLOj2lm6XlGdMJYFfNk5Adsdvfmq0XUbxh21jBPg42rrdyf
	2VRIP06pF7n40AbcVDhGB33/YbW3Mzn6jvBsipYlIUIWdwoRXGxG3j/ymMvN9385UUg9FA1Su+Y
	Os5IU0CnQMrQEZ0F2ILYlVm21EE1NrXCRz77CBtP4IAMvqWJXMq5aYzVzD4uQofyvyw/Z9tTcAK
	4/4D5CD/OjI+7Iu0O99/CFB+C8lESxLVSScXWyMjLDPFXOoC73HcVqcMfgHFV2ScWL4MUpMbNdr
	ORqpexGOk835zcjiyRe7boMRKDTzAkwlR2SnlIV9OppFFLRRaQ==
X-Received: by 2002:a05:600c:4e02:b0:4bb:9457:3c93 with SMTP id 5b1f17b1804b1-4bc06ba034cmr46293905e9.2.1796723628234;
        Tue, 08 Dec 2026 01:53:48 -0800 (PST)
Received: from ubuntu26lts1.example.com ([205.147.30.30])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bc06bf478bsm58178455e9.11.2026.12.08.01.53.46
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 08 Dec 2026 01:53:47 -0800 (PST)
From: Elia Pinto <gitter.spiros@gmail.com>
To: git@vger.kernel.org,
	Phillip Wood <phillip.wood123@gmail.com>
Cc: Patrick Steinhardt <ps@pks.im>,
	Johannes Schindelin <Johannes.Schindelin@gmx.de>,
	Jeff King <peff@peff.net>,
	Junio C Hamano <gitster@pobox.com>,
	Christian Couder <christian.couder@gmail.com>
Subject: Re: [PATCH v3 2/4] diff: use size_t for the allocation size of word-diff buffers
Date: Tue,  8 Dec 2026 10:53:43 +0100
Message-ID: <20261208095343.49833-1-gitter.spiros@gmail.com>
X-Mailer: git-send-email 2.53.0
In-Reply-To: <9ff62027-f0a1-478f-b038-9ece951e6c17@gmail.com>
References: <cover.1793352943.git.gitter.spiros@gmail.com> <cover.1793439137.git.gitter.spiros@gmail.com> <b27ef2a8882c2badb88d257ca28ed38b67c13c1b.1793439137.git.gitter.spiros@gmail.com> <9ff62027-f0a1-478f-b038-9ece951e6c17@gmail.com>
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

On Tue, Nov 24, 2026 at 05:02:57PM +0000, Phillip Wood wrote:
> I've added more context below where you can see that i and j are used as
> offsets into buffer->text, so if we are making alloc a size_t, don't we
> need to do the same for those and also buffer->orig_{nr,alloc}? There is
> a complication though, i and j end up being converted regoff_t which is
> "a signed integer type capable of storing the largest value that can be
> stored in either an ptrdiff_t type or a ssize_t type". I think that
> means they're likely to be bounded to INT_MAX on 32bit platforms which
> makes supporting buffers larger than 2GB on those platforms tricky.

Phillip, about widening i, j, orig_nr/orig_alloc and regoff_t as
well: I don't think it is needed. diff_words_fill() works on text that
has already been through xdi_diff(), which refuses anything above
MAX_XDIFF_SIZE (just under 1GiB). So an "int" is enough to index the
input and count its words, and so is regoff_t even where it is 32
bits. Only the output can get bigger, up to about twice the input, and
that is where alloc_nr() overflows a 32-bit "long" at around 680MiB.
That is the one variable this patch widens.

Thanks,
Elia
