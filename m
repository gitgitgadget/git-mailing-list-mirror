Authentication-Results: smtp.subspace.kernel.org; arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
ARC-Seal: i=2; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=pass;
	t=1796547374;
	b=eHCqtH/wntbTHi9Ol9TRwZ3QU2yJ07nGQE/ojvtAkQQOO27EInZMUZ+rrRDeoTEmYJtI
	 YlOiWutcsJTSHzAYsof2kKj7TjMVMZXQHTIii4XG43ZUKjm+mWbrfo7E2On9WzcfcCz0f
	 u/BgIowmeKTqkVWULAZsc9PX15+v5LN5rwJozUoCkOPrxuKTKoFQaB1Tu8GKrooLYnsk6
	 0ug7E7KeTNLvQUBKglPcUDoleAQDyqq4D/dTJuHcDHfAC5yb1J8KIkCZKgQ55LJUD2D3S
	 59eKNdfgxw/LWQjbGzXxjgvX5rfnszCFwzG1d6iA7gD5GaXCCfHyBtytQtmYiFJLWoQ==
ARC-Message-Signature: i=2; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796547374;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:MIME-Version:From:Date:
	 X-Gm-Features:Message-ID:Subject:To:Cc:Content-Type;
	bh=mQ2D/mOoDvGV/yxUlF4DTwggI5974pANvAXvNldpKJc=;
	b=r/WVSfvMohS0TKHvUzcTik6jTNWq/L2S5jHDfIxIH6QtPISpGBn/gA6MGPjzRgCnRcad
	 OxcgKJkFR5XOwMRSvUWWideu6jwKNc4iBN1XUTaa1kWYVTQS1uJjvcCaLwiVXojFPCQuI
	 /9B3BYxhdTCa3x6rc++bfa6PtJWV50vQvGc2CzvjYdpTjPimLn6g3hTo3vbFNlJ6cw+NF
	 QstYJaYUNfgxpY9bidALaefJeV3HmSMbMZbvDqG/pZjLP7WeTuXo5MRMeaYGOGmYoSgnx
	 3PHMUTx3Apx0q4AbtQHrSVkKWdIuNxss3/bHYXtPdv+OoaiGe6d9KYpMRy6a3u7Iiaw==
ARC-Authentication-Results: i=2; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFylHVAz;
	arc=pass header.oldest-pass=0 smtp.remote-ip=209.85.210.180
Received: from mail-pf1-f180.google.com (mail-pf1-f180.google.com [209.85.210.180])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id A3B76606A321
	for <git@vger.kernel.org>; Sun,  6 Dec 2026 08:56:13 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org A3B76606A321
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=gFylHVAz
Received: by mail-pf1-f180.google.com with SMTP id d2e1a72fcca58-8e1602a5d15so68760b3a.2
        for <git@vger.kernel.org>; Sun, 06 Dec 2026 00:56:13 -0800 (PST)
ARC-Seal: i=1; a=rsa-sha256; t=1796547373; cv=none;
        d=google.com; s=arc-20260327;
        b=lcFha4UIA191Ci+ctxctzeB4aUHfOSXXYYGOq62nD+qJ8t4xZFUadFuwH4b0nzu7D7
         yslXodatxtH7tgjk14Hs2/dmHhJ8NVuAjMOVxeSE5kZ4CF21VOaSR1rluGme9CqrwbE3
         bgcymW+uNJRNzotq0g9ZhBthqSfZIkwcjG4j408AnS+zJ5WDYwjjpNL8Areh6Q28Db24
         2ACIAttFBtHeyL5a1D31Dlae1kXVULLMf1+w1JantqXdlt+vUs5wu29UfjQM2gwRiZxV
         KpyHrUkIEEHvjRZ1yNLrqQSs56mvAlqDYreWSZpc62ZKtd5DNgzVzC1s7Jp12dz4WzIQ
         i3Qw==
ARC-Message-Signature: i=1; a=rsa-sha256; c=relaxed/relaxed; d=google.com; s=arc-20260327;
        h=cc:to:subject:message-id:date:from:mime-version:dkim-signature;
        bh=mQ2D/mOoDvGV/yxUlF4DTwggI5974pANvAXvNldpKJc=;
        fh=jgc5gTn9PwKOuXATGoTRBGlppP0QKxwc5J1PTJ8s+0Q=;
        b=qS8PLQy5ebw9wIaLcR6BiLrrbzNEnhpVUCo5l/arLLpRl39tr68gWPLqdEpFiHdY3t
         nQFq1DyYI5xmNkRFFJt3WR57TESnwZv85HQHa1tIykrtsx2qmy+DWERT8PArqV12Rc5C
         v8aTn8Y47UItF8JDlTMxPXDT0LLLSlOmNZ/EphB4UQZh3vdTSEMZUBZxVOxp0VvkEwDE
         JQ+drTcP0aJhaGMizywfGanMZaS7guOtpiVQQQB5O4hF0I1mA5gkSjMB9kEhe/gBt3Kh
         W3yNMI7uP5cetoxHS+Rd/f6gpWo990HViOPKjqBeiRJeFsbOOVxM66qos2vouK72XSBY
         0Sqw==;
        darn=vger.kernel.org
ARC-Authentication-Results: i=1; mx.google.com; arc=none
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796547373; x=1797152173; darn=vger.kernel.org;
        h=content-type:cc:to:subject:message-id:date:from:mime-version:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=mQ2D/mOoDvGV/yxUlF4DTwggI5974pANvAXvNldpKJc=;
        b=gFylHVAzBhT2f7rDxgeGqPr2ZMdYptuwyCxZlyi2YpuWA5QweJcjh8Fw5RQstwzW/A
         UhEEDynk3CayRQ9u/U/H1pdKEy6Ff2CbZUxUmvbh8BPK6sodSEZXUSZVgmecgeE92y3I
         F1G7cJoNHYjbI+z3uR3HD5cnUK7h224eo0bNmLfKmyMBpOCDtF2y6ybpGvbNnvlsQ7Rj
         cF/3XvsnjbO1Xd/skI6KZ8+2h2UTqbuYTJxUehNPtPdTKtlDnFrLpF4c5D1FLYKXyhZz
         exSpvn44a4pdL1g58PR3y4kM05/CynbYpCIdmWwzN7QavF2ykCA2vcwLKC5BaKvm2L6S
         skeg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796547373; x=1797152173;
        h=content-type:cc:to:subject:message-id:date:from:mime-version
         :x-gm-gg:x-gm-message-state:from:to:cc:subject:date:message-id
         :reply-to:content-type;
        bh=mQ2D/mOoDvGV/yxUlF4DTwggI5974pANvAXvNldpKJc=;
        b=DgFPZfaLykyZXE2I1YQy9GVg1zibDfAZRVkjlkfpUQR2m+UqiJIKXLE2xFtjpUH+2e
         MjuyElUSC6Gm9PzN2WtsojUmtK+kyFXv+V1eQyvIvbDh4B1y9Dm/vY8mmJh7I8AHh+bn
         PAKXZuyMJEsiw3Os/LnLh9RJVqnWakNFwkuI4HFccyS3UBP3A6wp3Fh3Ypax5uw0Bx4T
         0GNSLpXNfqpQuzpHPVKCW1xukeFcaImjoX60pPQzShVGE+ZBAgfZ5osSw5mh+GZe58zC
         2mPzyZsgcZzBpujsjdD4SAOnnWCPbEVcL/J9cf6D4hG1T2LWL4LgQrCxiwl64OtZ373t
         LSVQ==
X-Gm-Message-State: APuU4Z+t80G8tVWsM3pcxGcMu5JLKpFwiEdhH7s2EpZhVC3syUjpMdrN
	5A2Zh9P3AtgtkBpy8o5qjcfvUYBJ7qaxeyXGP57t4mbFp0ukZI+n7TvJK1Fn4XoUQ3MaDAZ/61r
	Uoq7W6QJB4iWJKbKedTBoq3UOE47wN/jHG5FUIfI=
X-Gm-Gg: AZFdTZfcwZ5ihn3rAnz4jYD9bQHxiH9tRfVnkNAPu1ykqZwma0JHCG1aa1ttNAXxFfZ
	nXONC9HPX77fJX4AOma3TqwgS5SUpTc/HVIXlBMzqMQKuMjN/jBDCl3VIrbK4J8ygkMaiqgstu1
	Hkbp4AS3S059SzG6k8O/SHCDvFUbx9y1fiF3NrqaGDvacUBInJMl9kYiCIcTEPFseiEpZ0j83tO
	IorjRLszVP+vpi0fNkO/q8GPjTQECQLp52mulPRL3/SA/vo1hJCDfu4m7hzppnuvWTQjhG3+k7s
	PnVJc0OR3Xn3tQ39xuMOlMh4qNQrjySYQHX8jyBaYC1pMGW7C8n77oNTFddrMACHZ+GNbIHwbFy
	oaUrrihd/vhHqo17Tbx63hV+tt7WrfizxzA/9XcpfWj8mta30rC0Ll0+jVOlAgaGlZj0G0Z3dLH
	wt423vd6q7cAtr+AmMlrdilaPh5XMJ1A5mHE0TZv57lzg9MYDBOa8uq8fZ
X-Received: by 2002:a05:6300:8085:b0:406:7f3f:2feb with SMTP id
 adf61e73a8af0-4156242b530mr5609436637.54.1796547372828; Sun, 06 Dec 2026
 00:56:12 -0800 (PST)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
From: Siddharth Shrimali <r.siddharth.shrimali@gmail.com>
Date: Sun, 6 Dec 2026 14:25:35 +0530
X-Gm-Features: Aa3M54o_-OcwchJn4a4O9uEHmRJ7THSsvb5qbREO6qMoZsFAcjI6yF8cMqEUQsk
Message-ID: <CAGWgyh8cywUwqhDfCXhrD-R63vKxVgpJm-PmXQXT59wqSVHR8w@mail.gmail.com>
Subject: [RFC] repack: design choices for skipping index-referenced blobs in --drop-filtered
To: git@vger.kernel.org
Cc: Christian Couder <christian.couder@gmail.com>, 
	Siddharth Asthana <siddharthasthana31@gmail.com>, 
	Siddharth Shrimali <r.siddharth.shrimali@gmail.com>, Samuel Bronson <naesten@gmail.com>, 
	kongfankaikai <kongfankaikai@foxmail.com>, Patrick Steinhardt <ps@pks.im>
Content-Type: text/plain; charset="UTF-8"

Hello everyone,

this is a follow up on the earlier discussions around `git repack
--drop-filtered`
aborting when a drop candidate is referenced by the current index:

    fatal: cannot drop '<path>' (<oid>): it is referenced by the current index

Samuel [1] and kongfankaikai [2] both ran into this. the die() happens
only after the whole promisor blob enumeration has finished.

A dropped blob referenced by the index would just be lazily fetched
back by the next command that needs it, so I think the right behaviour
is to keep those blobs and drop the rest.

Before I work on a patch, I would like to discuss about a few details:

1. What should --dry-run report?
   a. leave the index-referenced blobs out, so --dry-run
       prints exactly what a real run would delete
   b. keep them in the output in some form (for example on stderr),
       so the user can see which candidates were skipped. this is
       what i suggested in [3]

2. How should the skipped blobs be reported?
   one warning per blob is the most informative, but with
   --filter=blob:limit=0 that means one line for every tracked file.
   A single summary line avoids flooding stderr, though it omits
   the individual file paths.

Samuel also mentioned abount adding progress output to the
enumeration step. I think this is a separate topic, but I would like to
hear on this as well.

Thanks,
Siddharth

[1] https://lore.kernel.org/git/s0vqzjavw8p.fsf@gmail.com/
[2] https://lore.kernel.org/git/tencent_AC7FF23968DCD0078A6B863A42BCB5ED4E05@qq.com/
[3] https://lore.kernel.org/git/CAGWgyh9B=re06aofii9VFB1xOwEeTtxYE=7T14m9WFAx1ORpMg@mail.gmail.com/
