Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798207939;
	b=KxbKpgJ6jXppnHgGS5m9YTbGtnbjuzhQQH4N6H0XuVleICVPtYaxbDE/QK4nU4hOqgn6
	 uyJ2zFDFTH6bZ8IpJO9s1MhQJltf1j83iNn523+wxjywOr1P6WlD3JNHRN3Xo4Gs+DpVJ
	 WGD7y66OYpzoQ1BSEQpVtfibjrRPEwCes+R5FNGigDpkMU9NAvlrNEjvn0RpPllTafNQO
	 nffLd8WA+EaNSgnDpb63EcySR9yUrDZ8fiU4lExUOA/sZvZw+PyJ7fbuSnpLUm6K5UWE3
	 uHaenDrjMBUKLffDO9vf70+nImAUuJUCRySxyPEgTp+KLB5RXyW7dr6zCOk1PDRGYpg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798207939;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=FjNgJ5MIWH38RuFWGPyrWqDy9jD2vKUvHvkYNA4z4+o=;
	b=f+8Fiwc5gDE5IulzERvS3b+2nETOLX7Tgpa2S4yJRcE+WF5oZpvX1x6XKUIlWDfo40bn
	 Nc+2eBl6r7FAkZqBcGez7B5UbllS8awT7ymRyHqSlozexJj9qtQI7FhhK6SHNUPp6lqx4
	 +jrS6W3mUJpOM45KJHSY+l6yL7wW11EPZl0EGPiY53kNNmyUH1WkQ60r6uyOnTc8wf1g7
	 wwqfu/fPuVCgsedEB3opfrsy1LeskCJ3nDNDUWQFHJKolH/71Lby7u2qXnk2LH3+z71g7
	 H2CvwXUuCkcvj33V3wKduJIXI7/PkAbwmBt784jhYRhPKDVI44W/rLpWGrd80X1EW9Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHryAbXL;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 97DB6606A685
	for <git@vger.kernel.org>; Fri, 25 Dec 2026 14:12:18 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 97DB6606A685
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=jHryAbXL
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c526cd606f0so472662566b.3
        for <git@vger.kernel.org>; Fri, 25 Dec 2026 06:12:18 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798207937; x=1798812737; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=FjNgJ5MIWH38RuFWGPyrWqDy9jD2vKUvHvkYNA4z4+o=;
        b=jHryAbXLTcXMokkOBA1mMBc1TLTWHQu/vLDZIowjDcEl8lI060pIvFQAbG9Gq6AIK/
         CYmkZq3EV9PES/OKV/CxWLOVFFRg234/RNJnl2o8bAv9RynuJRXfV7XI06tH2aOgn2wz
         dI+a+gk8dlXJb/cXrUUpw9S9UhEl6FPW2KcUT1JsgDW+L7p5Tfka9u1nr1cwzJ4NkO3L
         xJqZhFyqvIcpt8Ny01jMZg5kBwk4lCPCRDcheVLySj9Qp53PbifM9AiZGKo98Msbf3LN
         /jM5oz5w7WPaj7IDDENQtwlu/ekKeEO3t1iKd+oi/UQG12/qC9E3DUwBQdbVcBp6ouE2
         WqvQ==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798207937; x=1798812737;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=FjNgJ5MIWH38RuFWGPyrWqDy9jD2vKUvHvkYNA4z4+o=;
        b=rUK4k2jDZ3JkFRTE3FG72oxw1xRNoKTS2x3sBYvZ+fsAtHJxm/A4uyu0sscj3ZzUF3
         dLc90K1bnHjLieUqs7whxBRWpV50CVRKQKMYZhpXAyZ7uFrzDJnORlsGS6f4lJ99hBER
         qHhcC5GrpZ4msjeJpwuJW5BEAjMeY6FyHePy0QY5A5XMWGZvH/MgWZE9hRfdZzttUBQ9
         P06uNub77wREgXTsHlLJgUvA7aHX4TjyiYHlKWFUx3Bomu8LNEXCcHkCg6zkFK61BwxQ
         jEuewEgoI6ykhRIPHSaLJ1sqiFVHtNL3o63oqIK18ASWizqDbw6HeR9+tlrlcfhmgKTE
         KABw==
X-Forwarded-Encrypted: i=1; AL+hErHHhX4uQbtUhjj0xOdlk+KsbnY9RbLdbj9o0NFh7vHuykvKmO7LOFK7976tVVz3iwQ5a+Q=@vger.kernel.org
X-Gm-Message-State: AB4q+uGKmHquIdiUWWTp3T7/tRJ7VlUwuvppViUuWzDB/6aUaHkd3rw4
	/9LiWqzaqWErJBMhZvzS+PWs3O7lAnTEfsgMQ3HJ+dyto4VWXBhw3+CfyOvtR0Xw
X-Gm-Gg: AZFdTZclnxV1KzqCXcJ1hs78iNjnMM9rpLBh9XPQgyX5xit2VsUHMA6qz7NHVKUtcCy
	5+vjFRdOxQy2XBTVFv+0RBPuagZ70w5nPiNoTpciONdZEUF7opIQY/Y9zChWbJZCiCyr8XduHQG
	LqrQcqfRF/i8qvxxKcOmgSG5IzYOpV4ODTRffq9j2lfwuyodAq1VcCzMt/33RC8SpOvKgMXhsRo
	hLuQaDAOsCKJ5k6XAmD4eQ0iTdqAMGK0CwlCvmTqdKjQ7b/mGTZuPvVdcGV+EgeNp0TKzNTpsVE
	mrkdfHb7T4w1UkxTzeFdFz0/HSiVnmxGhq0EJdS+Nu6edvdQDwcKDcjNq2It9tZKYfTYKFDoGol
	mRCM2S5Q1F3f+sd2kaS6wYJeX8FHi5AyaNPkCz55L670qmwnO7MLsWj6jU4YJ0Hr/nXqt5x7qqR
	W1jV83RsCsDI+mKlVbG/Km06rMOOYK+96MIO9tuFeOL3Dv18H3MNSS62VcsThzkI2SpNKQfAcie
	3OhTgDsgeC8VMaSev7BndaOshsxSMrpbR5K5bP7MDTB2iFZg9vCJUW9bdXUJj2vsdKAg/mdJohP
	XNdIgK4d6Mglq80ThZYp+q/YAcl5oaJdxVF5EUl3l++FLMWN/2+kkH9WQZPz03swpS7AQCaCZt2
	pcwZXzu/GMXJKCZ6hjjvi1cM=
X-Received: by 2002:a17:907:3e9a:b0:c59:e0a0:54dd with SMTP id a640c23a62f3a-c59ea5e30cfmr752109366b.7.1798207936751;
        Fri, 25 Dec 2026 06:12:16 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a65ec36sm530633366b.75.2026.12.25.06.12.15
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 25 Dec 2026 06:12:16 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Jasper Mayone <me@jaspermayone.com>
Cc: Matthias Urlichs <matthias@urlichs.de>,
	git@vger.kernel.org,
	iayaou@groupbees.fr,
	avarab@gmail.com,
	gitster@pobox.com,
	ps@pks.im,
	stolee@gmail.com
Subject: Re: [PATCH 3/3] worktree remove: accept submodules unless something would be lost
Date: Fri, 25 Dec 2026 15:12:14 +0100
Message-ID: <20261225141214.40123-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.432.gb1f93576b3
In-Reply-To: <20261223160053.82621-1-me@jaspermayone.com>
References: <20261223153621.3834-1-matthias@urlichs.de> <20261223153621.3834-4-matthias@urlichs.de> <20261223160053.82621-1-me@jaspermayone.com>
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

Jasper Mayone <me@jaspermayone.com> writes:

> Also a heads-up, Cc'ing Harald. In the --delete-integrated thread he
> proposes "git worktree remove --delete-merged <upstream>" and
> "--delete-integrated <upstream>", which remove every linked worktree
> whose branch has landed and keep the ones "git worktree remove" would
> refuse [1]. His current text says worktrees with submodules are kept.
> With this series a clean, pushed submodule no longer blocks removal,
> so those worktrees would go too. I think that is the right result,
> but it would be good if the two series agree on it.

Thanks for the heads-up. The pattern options can follow what this series
does for submodules.
