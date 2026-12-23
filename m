Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.54
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798021109;
	b=KnxHuenVVAMhy3c1qbnuamAGwUmR7t/Trja5peTZ6l/NoxDvBtqE8j6Bp2/iwNx1q80W
	 qseiCruATOnMi+1JyHe8E3zif8MqHGLmAxL9XB2E9x3hJP6ZKP22txY+MulI/SnM906nW
	 kwXzUWDXiq5frqnWTOSdo5us2FKSpdvStvaeYTYRNrqZ0C6EenNY70wht/tdwiXTGRoJT
	 6TpJ7Iah/0yzEimM2otCKPPpzAfGsKbO4sptsxDBCFQyZ5zxtAeru0XZ+VmJckYCTQFDu
	 x/ggitdUwKaL7Z3MuFMEoK46YSDB+ZI+wdC/2UOuAlsxdzdzLLcmrFPxaMGXERpdlpA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798021109;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=OqFw38bpO/K5XMRda1HIR0KyhnupyCDiARXFuUjiLmQ=;
	b=MMeXZoC39Hy0EsTPZOmSZlXQwe98Pydwu/XtgESK+FqosScRDCcP8NJ/xraazwqDWa7i
	 Li+FREuOfOUWxjHyknEvLApGtrz1P/ci7cCS4T1za9klfoWhCpcAg0WNaFZQ+3KZKyYDs
	 Z9OnvTs459kuh2cWg0zvtUdBQnLNtf+6Q97xeBha6MFehLU3ksEepVoGSNFbfYD39rsqc
	 5SFFlGxPDTCDENpqc4AduGUc5NAsYsPQAnRBUNN1HIqZdCD7dUkHR3YSKJqUC0Z/pXo+P
	 TS1SAcqFTJ8K8AxujFM+TX8HrdW88N83awsFi0ojgN/8M5PuIIYz187VRjSXGsP/60A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eaDh33OX;
	arc=none smtp.remote-ip=209.85.218.54
Received: from mail-ej1-f54.google.com (mail-ej1-f54.google.com [209.85.218.54])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id D906C606A31A
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 10:18:28 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org D906C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=eaDh33OX
Received: by mail-ej1-f54.google.com with SMTP id a640c23a62f3a-c56bf0629c1so332315966b.1
        for <git@vger.kernel.org>; Wed, 23 Dec 2026 02:18:28 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798021107; x=1798625907; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=OqFw38bpO/K5XMRda1HIR0KyhnupyCDiARXFuUjiLmQ=;
        b=eaDh33OXKo1kTPTKn5T+THEOs0WPzvwKPBvJQo+Tcd2lZTji6FaUegfTRrMvKk+Mp/
         TyTPgAauLQ2jKdXwjH3WcSWdm7nxKISAffEJWaeRTUcntX5Teki/4geRxnyk1C+VNzFV
         Ahi6mIo2wXCZoyZBkmDpIHHN1V3h1sEGf//VeQw7uBIrtsWtUjlSXfvcvkXo8xQuOU7v
         MBaTh4frupQi0C0Cze3X/03PuT4gbTEBNlXCiomPa+a1alIEdUvQeGvdkRkLSnqC4rw4
         qWldr2czzYt2vh33Ef7ZiXGjuWaXCvJJjTTh5KkvAj9nTocomqSUyM6u0jznOQQFQNy5
         LjYw==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798021107; x=1798625907;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=OqFw38bpO/K5XMRda1HIR0KyhnupyCDiARXFuUjiLmQ=;
        b=ruhabOeKbshcmDi/D8Y/+7mLEUzdvOC7FQ3B4BLaoBMARyBjM7S8hQMmTP4SKoFrSH
         zj4qKx8pRwZkXChYawOm71DzAzJfRJCFG9NximJlSL0SmKqBYMtTc+4sjAtnG7D8/s05
         bd5z2kwZQ4UTfNkPxIDIYUaK4x1+/1stNDAZs6PIzy9/jadw6AUApibv8E4AmcKLxacc
         Co/SV0KZQNVhmSYhE50id5UXWh8uQbFWEPi7tObKhpuaZ7COgk0hZnyMG/lwXIM2jNVY
         A1BFHYATdte46/8FjG0A/fatmb+RBgWtLafK7Ve+vLm4YGXV3pjqCps0eihuCVpZLoQv
         p7EQ==
X-Forwarded-Encrypted: i=1; AL+hErE0OT5rB6fcEpJaINAw6HRRBywBvKsL1LdmxHaFwdf9UAN7S6Xo+UuupVJkWFAAL0NUmGg=@vger.kernel.org
X-Gm-Message-State: AB4q+uFufLesj1m174EXPblJcCs8Laf+BjwljyXjZR16B9Llsyto0fhd
	OlkXNEDnjPcS6REhC9ZOgyhPnCJl3KOZwjfTP+Sv9fu6Vk1eQrkGOBLx
X-Gm-Gg: AZFdTZfNAstxRXtyXEm5Tv+lu4vI0MFWVoHc63d/YHGDikuEUktBkJ7upMeu4GYxDs7
	3m20j9zXxUwbicfEg/o+Io/mkeBxuab6njJshITnteuDNDRWEepUqkIhyG/DF5Q3JjADusGfO9s
	Mwp19ai5yLBRzjJfjiWGFVbdzZgaya6R7Lmpp+BNTN2D1pspcdBNUSobMDYKpvVA+nqs36wnRz1
	TgR2v41cOU52KiceL4f08YffGCaUVrBY2AEyzCHsFlnmLIVkbyNVR/fxGd8odxkskwHIPA7XNSb
	ntw9qFaRNflIOjKWuvuAANSen8wLd2mb2M0OqoiG/bgTvfN3yESVLbGrRzhcpg+D0C0hwyWCwZJ
	BrS6VMZ04nEudhm2dTFcEdnCzrHVKhRIdbjI2303Uj9fxLtEZ7QHj5yYfK8oXBUuMlCfYiVFORJ
	rLjWRyDOzSxkUggiqzrySmekJhQcbzN3PR3roE+ixMJS2DNWWz8mggGubVn89zlZS3Z+ad25Zsk
	51OK/bvaGYK9CY7xzC8XHvDZhC6OnKtknmV0ez9MIJX57+drD1OiLczFIhP2Fdp14r5OPSFOpFt
	7CKhSM/JkpLvdPjlf3qSshzQvEXBtY0bBtJ9ZR29bLz4EuQB2XTFJ/sFj0IA2wDlqyeX/Wf80qj
	kAn+P3Ayt5H6z1H7dkew340M=
X-Received: by 2002:a17:906:4fd6:b0:c2e:7fe7:2898 with SMTP id a640c23a62f3a-c59ea7f8730mr314485866b.12.1798021107112;
        Wed, 23 Dec 2026 02:18:27 -0800 (PST)
Received: from Haralds-Air (82-183-58-214.customers.ownit.se. [82.183.58.214])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c599a6374basm318455066b.63.2026.12.23.02.18.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 23 Dec 2026 02:18:26 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Junio C Hamano <gitster@pobox.com>
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org,
	Aniket Gupta <aniketgupta3001@gmail.com>
Subject: Re: [PATCH v2 4/7] push: do not take a push of another branch for the current one
Date: Wed, 23 Dec 2026 11:18:24 +0100
Message-ID: <20261223101824.84995-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.13.g892ba88f26
In-Reply-To: <xmqqy09gfkmk.fsf@gitster.g>
References: <pull.2437.git.git.1791270504.gitgitgadget@gmail.com> <pull.2437.v2.git.git.1797980313.gitgitgadget@gmail.com> <8ebc1b2cbae1e61c59706ba08cffb7340353401e.1797980313.git.gitgitgadget@gmail.com> <xmqqy09gfkmk.fsf@gitster.g>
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

> Pushing "@:topic" leaves peer_ref->name as "@", so it is treated like
> another ref rather than HEAD, which seems to be one of many fallouts
> of giving unnecessary synonym "@" to "HEAD".  Not a new issue introduced
> by this patch, though.

parse_refspec() turns a lone "@" into "HEAD" before the refs are
matched, so "git push origin @:topic" is reported as "HEAD -> topic"
and gets the hint for the current branch.


Harald
