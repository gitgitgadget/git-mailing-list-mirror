Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.218.52
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797330993;
	b=sB7CLLnTGNLmIWq2SAYOZgh9L/Ako0wLLpY1Gcb1yFTvmJ3LSqGxa1psjHJ23P8PICQ0
	 QXPDLe+V6Mx3iRt1OkK1KGVt973I/rcXHpl+do9/sDNbQ3PdBn3S4GN1737HY8FVCOyCt
	 mxVfuZ/4UqdHOpPTBsXd7BInGDHhdlgzOBB9qxTREIV7Bwp3pJduSNTxnCiBETnYkUF2v
	 zvkLtlpDq/EjYtuli1ywxikrS1AwNkf7Bsuid0kNnoumVEaA7j7RqdRfF2fsI+JNRh5Cc
	 Q4KEbx5tj/oGH988TUwr7DxJ+paMLmjfSxWITOmoz6JEk5yCFrFhMPmkCVTqw1I4QiA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797330993;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Type:Content-Transfer-Encoding;
	bh=jkgC3P6EPb1EMpVdc7PglxmlsoenPGTTMbIz+1zLgLo=;
	b=mGKX2xb60U5rcs76MCx8L+xzz41YYmUVyoDVTS9xdTeDt8hzyC6VHfODK8peLMMi//sd
	 3AtK4DFsSTuJEOtXO3XsXkxNxqc3slFtiu1hFqQoOlzAM+U4c9Wm3T9P+9Rtx0ICwHXFC
	 3BrUTKv06Maqv76dIce7NH9CoK2Ni6+IwX3lzP6LI51o9mMR0XWYsnnscHUwtF/c9TIN0
	 Rg3MN6ey4rsAAWgBQN0ye8OI3atTVP8R4Zr8Ypt9giw/BD+NQr3c2o6wxynb/gPZG03Bb
	 i5JIOi5jqzWyv2/vo+mSHIVEBSWaRp7fgM/wxuCLvgm42SM6xMIbZCmvnxWqWD6gI8Q==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGXBViHK;
	arc=none smtp.remote-ip=209.85.218.52
Received: from mail-ej1-f52.google.com (mail-ej1-f52.google.com [209.85.218.52])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 639AD606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 10:36:33 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 639AD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rGXBViHK
Received: by mail-ej1-f52.google.com with SMTP id a640c23a62f3a-c559e9bf774so82398966b.2
        for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:36:33 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1797330992; x=1797935792; darn=vger.kernel.org;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:from:to:cc:subject
         :date:message-id:reply-to:content-type;
        bh=jkgC3P6EPb1EMpVdc7PglxmlsoenPGTTMbIz+1zLgLo=;
        b=rGXBViHKZAM+vUktigAj0XDXcGrrIl3nJNtsUMpT3saqbCx/XstDZT0owzBeZK4JXP
         3rJBxWxi7vyM3+IXdEHjmDcZbwWzzFJ8ZV9DYrvk5EkOwghuZytXm0W3WJs2e7P06DuX
         Y3uUOur/qg2giPkXTbeJHMZPdbN+/7rI55dtLpLlF5UhoavIKSqgEzF6W6/E2L8Fsj8y
         Py35EpfOC75vdlyeoc4dDGj/Tz5mtbe4M4h3jrpNipvmdjafryqzwdylqk2Bt8BavVzK
         yZcPfMBCjCYpgtrD7MA7x+brMFbc1IudpN7gZ/lNi9TUvwMvqfIH4g5sfFShPSQUlgAH
         ZLkA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1797330992; x=1797935792;
        h=content-transfer-encoding:content-type:mime-version:references
         :in-reply-to:message-id:date:subject:cc:to:from:x-gm-gg
         :x-gm-message-state:from:to:cc:subject:date:message-id:reply-to
         :content-type;
        bh=jkgC3P6EPb1EMpVdc7PglxmlsoenPGTTMbIz+1zLgLo=;
        b=tfPxaCXh+wbRsB7tcINs/nSeHvhUW7dBqG0++lRRlGJUDL6nHZ0FCIFVXVLt1RLnMF
         7xNid/ts7vNJhMpy4AtOAKAsOdGoNYAErNP4FoDAFmLLA0slJURpOgjE+efWNuqDe0P+
         ZIUw4lWim6BdP8g5aTPEC0bTvP6WAe0ZALKentZxRvEp0saqJqricum8CkIX0vcHEfKN
         /f3iDytSQ08WI/EBLAOACrDeCr+/jP9Ii4k4mx2NkBymLNuOy5jsuMeRHGCjsn1Yn5KQ
         Hp5nTs7eTSaMDyL9EisSgF1qRO/cWLztQvHZ3JqJBpJiGkvJUGnBOEKPpGzmj3cOPqqh
         FV4A==
X-Forwarded-Encrypted: i=1; AL+hErFSxua0B6KQuaB1zOH6rooMbCTgc45TiNcW2X9Cfxmzdri5ccclpVFQIC7wGokVhSo7s00=@vger.kernel.org
X-Gm-Message-State: AB4q+uHgu2Oz3S5gO+Z68h5CQbeDrzuRWmkrMbNXynmKQiAUxOsmNb0j
	GKDaqBSr7/Kybf5gCmEvRhEta+WMAuyOGg8NqZn71/RO7TlMEImz9jHZ
X-Gm-Gg: AZFdTZc8zuLeUQ0HhqGtA1fcx1RSc29eCyHCYgxCgf0CySXWmUkZI4XGAtUYJfjVi+E
	hGKufUlxBFiFiqU1R1Lu1sU9lybjT+KDp9o4I5Y7aOR6eXS7PrPJeXIwAueQ21vy9XUKaMokuQ/
	qPPumdn4FTbgU5/acjZPgGubSND6RlzQIiyHggNzC2ai/VRZTLrTv4EYZj1JLpGqNCmbb9wzpGQ
	vvolfJlvTMGOtdy2cEo/EqboHAwpKjSDMunckfuMkytgoI7ECjOAzap9WbA3kUtctywzYFWCP4t
	fu6/SnMBOzDG496NOQNv6KlFgh8oPXutRFsi8k2oPf0clRWVu8pV6mUNMEaM36sezVjzXErFrdm
	wWx7tmyxF4CROK0qWeDt7aCnSNEh+t21X7R21umXt96R6GJTWgp4e+b1oa6gQeiC5o8Ks8HY6qp
	xgyyH2AxKEg4B64chrmNaPSuMSqRxl2WZMUJe35HcGgYQECRZbAI/kuctafPYFB5TK6wJ9tg2mt
	wPLZqBW2KTYw8pKJ2xrmc00Gao4Ri6V0Trsgf4x0BjbFCfzSGy73ETJ3OZIUn9z2qVYo/4vSDO+
	0ck/iCtetpy6UuyTirKDCcRvGt3ZC7c1yXkkjvg03LRZ4byEn3Q87Krw/ALbvwMpX6XH7MFAG2n
	16sp4q5hGW6HNvD2jgZuZq0I=
X-Received: by 2002:a17:907:7b86:b0:c51:268c:a129 with SMTP id a640c23a62f3a-c55f3981842mr643589966b.25.1797330991684;
        Tue, 15 Dec 2026 02:36:31 -0800 (PST)
Received: from Haralds-Air.localdomain (h-85-24-230-197.A753.priv.bahnhof.se. [85.24.230.197])
        by smtp.gmail.com with ESMTPSA id a640c23a62f3a-c56577f908bsm43288166b.27.2026.12.15.02.36.30
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Tue, 15 Dec 2026 02:36:30 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: phillip.wood@dunelm.org.uk
Cc: Harald Nordgren via GitGitGadget <gitgitgadget@gmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH] branch: let --delete-merged default to every upstream
Date: Tue, 15 Dec 2026 11:36:28 +0100
Message-ID: <20261215103628.15797-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc1.373.g010a217769
In-Reply-To: <ae47baff-daaa-4b78-97e9-94faebb8e694@gmail.com>
References: <pull.2428.git.git.1790960147943.gitgitgadget@gmail.com> <ae47baff-daaa-4b78-97e9-94faebb8e694@gmail.com>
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

> PARSE_OPT_LASTARG_DEFAULT is a usability footgun that I think it is best
> to avoid.

OK, let's abandon this patch.


Harald
