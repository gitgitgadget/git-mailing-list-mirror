Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.47
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797522542;
	b=bgl1xJ38+VCpQDpeT67T33FHbDxPfhItXztJ79oC6qZaU96s+OutVUMe8BIJ7QfzD94q
	 F+bjKAa6pD+fVE+HHURuGL3vChLoWsj9y+0eJQ992yiFN/KGo9DVaMpEXTpo+zms9VXG5
	 8pVIS9RvC2VT1DEjpzGbmXDLaBC4PqEThXd+w6cB7fOqLDlMhj5zkdrYt5kF3aqKQGe2D
	 N06iwAgXy76Yn10GdrNekiESOxI1tJVwsTe9AL94qCVcg+eHnzX56GwlG2JGCaR0fu9pY
	 8bTfGhrFMMIfprEubTcbQcapiFMDtsA/6Q1LfytDHHO7Tkp8J8acCnB3r645IqgjRPg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797522542;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Type:Content-Transfer-Encoding;
	bh=5XZ0mU1APYsLv5idM9OatbOYrqcr1CFttMzyIWBCE0c=;
	b=43VHjII4VY0ksj+fPHVHdqKeQjzb0tqGbKxrKVJvJc1WszXX7EpG/VCr9rb5lpcxBTB7
	 hbuWqYDsFnNECP/Vqk+s377Jx6REcWbBrhs8iSCd3QUeIW+6jWblbROQYuvmnvXo1lcXM
	 Gd5aYQm06kSD9r6Xg+To3y2BnGVUvB08sNc/hAhU7Vrcy7rm+pJmJp/vBtpanR321lDcg
	 EndRFfuNxqOOb913TTvfhOTLqiZjYgjb8EOn51LhP/3sXwdbsjW69U5Lhi8iZN8HBaW4Q
	 zlpb78GDgok/ENXCAFZeMu4L65pWeQff4FD1i9yv/f17UnY9lNey45Fbe0bwUahMkGA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uf816w5k;
	arc=none smtp.remote-ip=209.85.128.47
Received: from mail-wm1-f47.google.com (mail-wm1-f47.google.com [209.85.128.47])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 937B2606A31D
	for <git@vger.kernel.org>; Thu, 17 Dec 2026 15:49:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 937B2606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=uf816w5k
Received: by mail-wm1-f47.google.com with SMTP id 5b1f17b1804b1-4bd882d75dcso8885925e9.0
        for <git@vger.kernel.org>; Thu, 17 Dec 2026 07:49:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797522541; x=1798127341; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=5XZ0mU1APYsLv5idM9OatbOYrqcr1CFttMzyIWBCE0c=;
        b=uf816w5khlIIjzkfkvBzsMYpfAR4NjdUhPI2lt4KfbJcqc8gN8trJsHw9ZX8PGwN1X
         vwsnNgAdgrw85R5wtCbGZMSsAGGy3Gb2tLFPZ+VBmj+UkPhMnNt/kf6P3yB/qr1n02VK
         wsXLsg8X3egT964L2luLheWIOhgjwRYNmuYckVfuatM7gluDp496szFIo/Wamb6FpK1L
         uj0KC1xZFk71vwecz6+C10PoxxdcuhuJQOGDE2fFP33DJesbaH0Nt+10B1T91NqczGhD
         p15EvEqdQDKNAxG7M7MDzHtaQWUvGtiKAlVHx7MjFnG981jAd5L95atbhtlIddck3eg1
         um5g==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797522541; x=1798127341;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=5XZ0mU1APYsLv5idM9OatbOYrqcr1CFttMzyIWBCE0c=;
        b=d3L/Q+llZWXt7xXVASIejuQemMzXo82/nRE3zP4giBXsXfKrjD76Hdhva8ijWVlGjl
         l9u5RjK/rwQk3zD63ZPgnV0qW/mijUapdOyqPu1d+V9vVcijcW01pitM93CDPD9JlvDN
         sJSXaFeVLl9wZTQF6ukFbQbpaE96uxZsIImq6uKKZB9p7uRGK+hp2vP9VmGnfoHLUNTt
         1vWyxEZksFKy3CGvXFfoLxxg7PUqHmJQXQBkIMdF+EJd/1Xw0xFIvVjXLOeqVK2/LI4d
         tUE1wc9lqekNqMYIdPVkBCzD1QvJjtb8FiiC3Ge42sz9aIEA5z/NPVR4Tvb3PmBTKRXV
         e6gQ==
X-Gm-Message-State: AB4q+uEURHo04n5L4wpbNP7b8SPqdMcagNojHQ/k4fvqhOYQW2nlMF+T
	pOD96865pI3t2e2tSQhfJ8Uxde8gJ6HFWC2Upow+Zm3dM8REHaW6Fiv6
X-Gm-Gg: AZFdTZfxFr2jR/cKOa6VOQChsj2C+R7gAB15vTElAloIoWZPdBYwt70JOcdaYTzwHuT
	syCSXrpDUPN1POwgxFFtp1Jf1Sh2yzAWpuIyI/+X9Xf8pkDrnbNuZ3PS8Jpog/1tlkKlpfzwhTL
	Tg0rUt6OW4JPIxXSpc8IO5bbWOJVLH6Rbk+J2Pxp4Wl8D1kxdgP0yGzMEWq00HRqxKkfh23Fl0c
	n9nineav84cSyaCHO9toROIkmpy7PYYtwRqpX5qW5IHhMpzVN8FOGCMtPzY0mNQX/2FbsEglsKH
	VgGkroE/q2lZVPCXfbMLqEJKeF+r0d9fF9C5XjuSjViCR4OErqCdId6gqnF7ys6Ii0nf7fTRr4f
	URGNAM7WlYaF4y0ZEaRvMqusxebmeph+ZCVB5sfcb8W1hq5hXY0XXBe+9+yz5OZEB1v6i7yASmg
	GvWMwUJ9PLJ0lqaziEbWs5jfMKjLgALfs7U+ZBxTIa/9YZwuiWp2nOjb9CMLzDEbsllRpWju1+9
	JU6P2XSj/e3LXQJgoBhmtJDrmpj2iM8gDojtd11IW4ZY+o5r/sqLoTixLs925TpAbgbvaYlT/sy
	IW4p0GwGTk4sEzWt5fQo6ehUpTQP2xYQKS206zaEEiiGHGogGoraEUeHYYtjSQk1OM/86L25tZr
	flCHN74FxPJSjcSdJlqW8
X-Received: by 2002:a05:600c:c4a7:b0:4bd:84ee:f6d4 with SMTP id 5b1f17b1804b1-4bd9e12a8d4mr35093405e9.16.1797522540689;
        Thu, 17 Dec 2026 07:49:00 -0800 (PST)
Received: from center.. ([131.189.143.225])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bd99a03314sm66614545e9.3.2026.12.17.07.48.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 17 Dec 2026 07:49:00 -0800 (PST)
From: Orgad Shaneh <orgads@gmail.com>
To: Patrick Steinhardt <ps@pks.im>
Cc: git@vger.kernel.org,
	Junio C Hamano <gitster@pobox.com>,
	Jeff King <peff@peff.net>,
	Karthik Nayak <karthik.188@gmail.com>,
	=?UTF-8?q?=C3=86var=20Arnfj=C3=B6r=C3=B0=20Bjarmason?= <avarab@gmail.com>
Subject: Re: [PATCH v4 2/2] fetch: document that --prune-tags needs --force to update tags
Date: Thu, 17 Dec 2026 15:48:59 +0000
Message-ID: <20261217154859.2402363-1-orgads@gmail.com>
X-Mailer: git-send-email 2.47.3
In-Reply-To: <ayP5HCAVvzW49E-D@pks.im>
References: <cover.1797497491.git.orgads@gmail.com> <ccb192c0d09cf71b67ad809442dce064ae375fd1.1797497491.git.orgads@gmail.com> <ayP5HCAVvzW49E-D@pks.im>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: 8bit

On Thu, Dec 17, 2026 at 04:00:44PM +0100, Patrick Steinhardt wrote:
> The "also" is inaccurate

Right, dropped it.

> The last two sentences read quite weird to me.

Reworded:

  This was true when --prune-tags was added in 97716d217c (fetch: add a
  --prune-tags option and fetch.pruneTags config, 2018-02-09), because
  fetch always clobbered changed tags back then. 0bc8d71b99 (fetch: stop
  clobbering existing tags without --force, 2018-08-31) made every tag
  update require "+" or --force, including with --prune-tags, but the
  docs were not updated.

> I would have rather added this new note about "--force" to the end.

Agreed, moved it.

> Should this test maybe be extended to verify that "--prune-tags --force"

Good idea, the test now also deletes a tag on the remote and checks
that it is pruned.

Will send v5.

- Orgad
