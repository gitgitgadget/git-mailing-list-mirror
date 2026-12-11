Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=74.125.82.170
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797000515;
	b=sjujxUnmHW7aYWdgXkqETEb5pk0YYKOmAKkxCW1/33lETKPui+wCTyZZYPXG5ScqndNv
	 Wrqi4TfYHJAihXvEhmwuW/63Kd97LcBavKXIcTJz6Yg2mRFbNkMscgBYJSA+Vj5xftsDU
	 d2svzYhz0RaqrPDRb1ymqvFSoFpbW99i/i78dZJ4rLLncaKw0OrC5tXzUK3rDC4gzOz37
	 8sqRrRTYwRnuF8ZIgEv1kpLPTkuOH+exFCtJU3pXjmQDMEAnt5e7sD8lOaRtXrmZ7sAT9
	 yDxpeMpRn8vU+dTr2QoJEPStJg3S2KpStsJOfiQQ6HB4Mti+xgecPlcDWC/YBCHWHsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797000515;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:In-Reply-To:References:MIME-Version:
	 Content-Transfer-Encoding;
	bh=GjrFa+8P/dcktfT4uw7k2LP4NvfFQsoCAHUMZ+e/GOA=;
	b=J3HGw3y0QvHGlyHHoAUOIKa/q5wu1k5r/886hteGLuHXOSatwpl80VN5v+ZydmKJnZdg
	 G1zPTVv8CyDPwFNwwhSa2PVE23wWbSwW0fve0xvK5Ag9G0FSyQ2Yc85sM/RWsLzFHL+oN
	 aLqWesAf6JpnZNuVKv4284MsnCFfwkNrj8W4XZViZbmJxiCZMaABWqVh1bB0M0BMCVWBS
	 u/pQrOvrOfzUoi5YrwB1jIp0TnYj2MP2n1POvyt2cZm/FfuCGOIa2+hTezxk8NZ/uoiQd
	 2ulmGObalNN9B5YEQuBcnjURgkKcmewStbMeKATDEh8SGH2O3kwHNvACnnWVi3uXNmA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3+Vf44S;
	arc=none smtp.remote-ip=74.125.82.170
Received: from mail-dy1-f170.google.com (mail-dy1-f170.google.com [74.125.82.170])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 22B46606A686
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 14:48:35 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 22B46606A686
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=R3+Vf44S
Received: by mail-dy1-f170.google.com with SMTP id 5a478bee46e88-385c497bf94so1438284eec.1
        for <git@vger.kernel.org>; Fri, 11 Dec 2026 06:48:35 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797000514; x=1797605314; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=GjrFa+8P/dcktfT4uw7k2LP4NvfFQsoCAHUMZ+e/GOA=;
        b=R3+Vf44SHTYUCvudDVWJOsFEMQNBKpX8rtV/xfa8qpZv+k9WU3bnLIKsOV0bTMphnB
         ZvNCyLI697kdEoKDO9M1JGBiYbuwisRnCnqksbWvQZkTj7yRblm+kOcr3t1QoAJeuPBt
         PUzCfTlGIt4CeYRb72LbvgRBbNY1xvft8cXeU5ZYkZHDYCxCi79Ul0aHR35ZPWfrXwyC
         gzhIQSQKZmMB25R4K2CrjpzZhiMDGZeo2TFiohzigcjx8HhXirejlyykhVQVlKdVC5wG
         pzmlrv3Az7te+FJuL3yG379Fy8X9vzvAQdvs25undmOAPX2bwr+JdsaOC9suGS1rJrv1
         n/sg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797000514; x=1797605314;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=GjrFa+8P/dcktfT4uw7k2LP4NvfFQsoCAHUMZ+e/GOA=;
        b=TdEsypaHct79ojL2zGiJWQLeDCYZCtkx4tU0J5HX//LSB7Kbj/5lawsn6f91tw4Kd8
         07wjsdjXqfo4Q5uxxgeYbK6cip1IhlChqrrB/rVOMoENgJsXZMR/ULQPP3tK5VDh19Tl
         UcrdUPo3oBNeVxRKwVpsMSq6ikmkr5LoRS7FmKP427X87bNLdJgJbblMAwsMnZlBkqgo
         KUDgDIfTDe5C7XgKqlsPBDhkup2qb4orLADFUP2cO2dEBVLdTy/0qL2L3qLN3UXzj2xx
         K9W186pxtyA30Ia4SiLw2Hkb6xT+lJbp1RW67mSrmNGOTYz9qJed2DIWhbIclwnzP0FM
         0KKA==
X-Gm-Message-State: AB4q+uF2o2lX1EOiRtXEKq0tifc+GG7VHn6mBiMbWLguRYNV+5hJAV8Q
	jEPUWvtuu66PTyGEFiyq9+kB8N6H4J3Lnw+OjCBp5Q0L9PFEjMPaN9LytGMjvWav
X-Gm-Gg: AZFdTZffZCyd5Tm8AMRVxWc5PV6S6oH3H8M8lRTJhkDqec+Csp1taH9uwn72MbdPi0m
	csA4QCvcI65rlfFe16kUBSxTiOVxO4WJftWzrRGk4mVIZlVQUZEWTL421uNevGFHZXEsvScw6OE
	t71Vt+Zs1mc9NmnT75hcUgn7ZMc1V2rN+wNiESfc8Nmq6uO/UUZQPfM6xQ8/PIBw1pfBa7P89Gn
	FO9oZ38nSZRfdgnaw+rJP3zx18oSYPuKleXKq4ar7uOhmXxxJWCIZeHBcJR1/xs3+H2I4SXBM73
	SagtlzPQiIqKriwGrmkIN/D0oqPqrzWphJuZ7qTm/JJkKITCzEQJgzvVULXogkaC+74cJuVwxON
	ClHjzxBPd7jmQ8K0H0ROPuF6M3ch/3CDKr7Lq/gdjvEZKOX9DzfCh8ONQKbvlMyYZc9Nvnh8QtT
	HZg27jvDY1pzkVAbrlUR2r1h8e3fgI0BNCD4aolm0IQOOfZAD4P1LiLvxFmsnNk2CvqNgVFxSuY
	qmRFoDIJc2MUL1rdFK7E5eQdOfZft5zIC1FFkXYgJs1bPWdbH26n2BMw0Y75QtJirBgcMQnj5+6
	0VChXiGFFanarVSRRWWNO34UuA/6ckPttbnn9tVZ9fyqtTdKMdVDq0LGwyhlzSYPEpJyQTA=
X-Received: by 2002:a05:7300:1911:b0:387:5be7:7a7 with SMTP id 5a478bee46e88-389e35e39d7mr2924314eec.12.1797000514280;
        Fri, 11 Dec 2026 06:48:34 -0800 (PST)
Received: from aeron-host ([103.177.178.109])
        by smtp.gmail.com with ESMTPSA id 5a478bee46e88-389e773d18bsm8237581eec.5.2026.12.11.06.48.31
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Fri, 11 Dec 2026 06:48:33 -0800 (PST)
From: Abhishek Agarwal <agab0323@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Patrick Steinhardt <ps@pks.im>,
	Jacob Keller <jacob.keller@gmail.com>,
	Adrian Ratiu <adrian.ratiu@collabora.com>
Subject: Re: [PATCH v2 1/4] parse-options: add OPT_JOBS()
Date: Fri, 11 Dec 2026 20:18:09 +0530
Message-ID: <20261211144809.33419-1-agab0323@gmail.com>
X-Mailer: git-send-email 2.56.0
In-Reply-To: <xmqq33s3dhuu.fsf@gitster.g>
References: <20261202171328.805150-1-agab0323@gmail.com> <20261210143938.1453845-1-agab0323@gmail.com> <20261210143938.1453845-2-agab0323@gmail.com> <axrDhIrBgtqSUD1k@pks.im> <20261210172001.9910-1-agab0323@gmail.com> <axuzn2wyOznasIuC@pks.im> <xmqq33s3dhuu.fsf@gitster.g>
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

Junio C Hamano <gitster@pobox.com> writes:

> I would not bet that '--jobs=1k' will stay ridiculous for more than
> several years, but at the same time I am indifferent.  Whichever makes
> it easier to reuse existing code is fine (meaning, if sharing code with
> OPT_INTEGER() parsing is easier than writing your own, it is OK if users
> do not get an error message against '--jobs=1k', and vice versa).

v3 reuses strtol_i() to parse the number, so "--jobs=1k" becomes an
error, but "--jobs=1024" still works.

> When an internal variable for the maximum number of jobs is -1, we use
> that as a sentinel for "anything reasonable on the system" and default
> to online_cpus().  Whether it is 0 or 1, the code probably should do the
> same non-threaded mode, instead of erroring out on '--jobs=0'.  It may
> be logically correct if --jobs=0 and --no-jobs barfed, but what would we
> gain by forbidding them?  Doing so would only leave the door open to do
> something more sensible than "limit to 1" later, and I am not sure what
> that would be anyway.

If I read the code right, it is the other way around for the commands
in this series. In clone and fetch, -1 only means that --jobs was not
given, so submodule.fetchJobs or fetch.parallel is used instead, and
both default to 1. It is 0 that gives online_cpus(), in clone, fetch
and "submodule update" alike. Their manual pages and both
configuration variables document 0 as "some reasonable default", and
c39952b925 (fetch: choose a sensible default with --jobs=0 again,
2023-02-20) brought that back for fetch after "--jobs=0" had started
to fail with a BUG(). Of the --jobs options, it is "git hook run" that
takes -1 for the number of CPUs; there, 0 falls back to hook.jobs.

So v3 leaves "--jobs=0" as it is, and makes "--no-jobs" the same as
"--jobs=1". Neither of them errors out.

I will send v3 tomorrow, unless you would rather have "--jobs=0"
changed as well.

Thanks,
Abhishek
