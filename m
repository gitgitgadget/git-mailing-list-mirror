Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.167.51
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796837429;
	b=X4gTINjOtg3dVmgjLXK+1ToTHKjn3sNDLksxjB7q+chkDCUcqNK4C7BcpgcsBX4jD+K/
	 QYpbHKHJfSBvc1TW2PRled3TZ/IrMCmvxOmTkNOzDhbtdsRRzs+9Yix8R3K2mcHjFZhme
	 G7MwltPTb1wccD+rq/jyIkftn2zxgDnhe8bo3oxO9cTFdlpvtGGw1fqJZL0O6eaVhwYB8
	 1dYr20mQkMQ03FL8Z72dsxaCOC0csPjL4DvKoS+rHXBk9YKT4fIBzEKwEpBDaMlS0DZWK
	 97eWgyWRuGH+zapQLTRVyynkDbNh1jNAMVw2jtubrLptfwWdw3+GPoTF32Dru0sKdsg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796837429;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Forwarded-Encrypted:X-Gm-Message-State:X-Gm-Gg:X-Received:Received:
	 From:To:Cc:Subject:Date:Message-ID:X-Mailer:In-Reply-To:References:
	 MIME-Version:Content-Transfer-Encoding;
	bh=yl7F9138yhqBYKIgefUyZSrZBIt0yDyUSdbO63K9uYI=;
	b=1wIyYEeqMNOg+5YW2ndwtdnvhGZmq7y9EV2GeJ00kH6iabEXKp3M4ad8Q0EHNYGg8ORL
	 XNG/QZ+E/bTs+dzLMejRLVLC++ixjMxGArSl5GiKNfdn/dH9i38nm7S/4zbnm/QDhHa+X
	 F8a0RSrGHMkl8QedPyw70cieLEZD5aiFyrur0MzSixlRRjC38jCVrx1W5WcWhjXZ077OS
	 Ds2kPOccxDg9bI3QTfjvLSkHqgPbxbIAwyyQQUKO+mCXrKwuJw0VB7eBJywTm68ruAq60
	 D+rXEZoOug0EOvGA5cKqNn8M6zShDiXED/n3gML0aOgqN/vh/cscVcRqoY16Mqv5Jtw==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEPw3wAK;
	arc=none smtp.remote-ip=209.85.167.51
Received: from mail-lf1-f51.google.com (mail-lf1-f51.google.com [209.85.167.51])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 41B3C606A33A
	for <git@vger.kernel.org>; Wed,  9 Dec 2026 17:30:29 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 41B3C606A33A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=rEPw3wAK
Received: by mail-lf1-f51.google.com with SMTP id 2adb3069b0e04-5c3a2476ee5so954996e87.1
        for <git@vger.kernel.org>; Wed, 09 Dec 2026 09:30:29 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1796837427; x=1797442227; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=yl7F9138yhqBYKIgefUyZSrZBIt0yDyUSdbO63K9uYI=;
        b=rEPw3wAKMmEMvK86uI3iyJLUBvnB5MT1MrfaNakfsg0yTYHf7AI0/TqHgS2pyUlT6N
         ClHvgElwU8mriK3G5PD0O9Y21lDUkrmbz0hPoiZmgCmzmn43xarXUbAtOVeFyyYEtUi8
         x+1JvQZ1EakRd23WXyjNtLE7TZS6L1XoHoyvLxL5BXZ9tYsai2AVFHNLGC6do+cnHLuq
         8N3LplzyfJirv7WDuopflY6hSzgczk/svAimd6lwnNCdrVSyK4bLJDAhs8T6jJHwQK9t
         9KMDXp50w1kAAb6aIbG028G/8+GVQfFOmFFCEwGVWknS/3Wo/WSrNiXfvsEzFgB0Fh3t
         3jpg==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1796837427; x=1797442227;
        h=content-transfer-encoding:mime-version:references:in-reply-to
         :message-id:date:subject:cc:to:from:x-gm-gg:x-gm-message-state:from
         :to:cc:subject:date:message-id:reply-to:content-type;
        bh=yl7F9138yhqBYKIgefUyZSrZBIt0yDyUSdbO63K9uYI=;
        b=brrfuS2Z0aezuNmmdDuFk6P0eImJpo/Svn0bsW6eAcmjQCMReyUa8fOcaY5nCoqkn/
         8jL7BRWawnlFSB9fJvIMJfwGimxK4yqfkZVTV2N37CCuJBup27gNwkgMeX3GXXBsiLn0
         ycuVRZ8G7unrIl/PBjSg97hhSsTqMFf5W9H2daH4MOfsDeiCUN5YmWc5smTRsRemuaw1
         1Xdt9l0aQ6X7j/2PeTFC3dxv75LCGjSqnGdWzbWXAir37iPdpYTwK0D88s81x4HOj/MC
         rq4DefReajTYb/ug7hLcDZU+ezsrSlbOLmNSEFvwnb9hrgJCcEcMLVG/Zsj3tHdu/SgX
         Yi6g==
X-Forwarded-Encrypted: i=1; AL+hErFSw54i89BtGZNnySvPMF2WDEqPKUm4XgV9kgRxcVPgTnYPTxAFk0jW+DZ2+DQJdefo10w=@vger.kernel.org
X-Gm-Message-State: AB4q+uFL17ru/s8KyhIB5NZk2XZAr3VK7B+N8OVYehbCEtUSivkL9Ouq
	/uraA6+VPvEZEg2KOFlFlkDDHWXYSmvGcGpoHQBfpJkaagT75TS4Xj0J
X-Gm-Gg: AZFdTZdJXV5j8TQjSLehWj1cLCyPlbOZCIQc6jWQDJmzH8BHGHNDIViVQGdwpkBrD3h
	CeU3MIc0DZywmDrl9562zp7JfcE9esa+f4KmHrZwK4gO2hho8M8gZJcUhY6JgRzENRAXY1L0cxt
	x0A6us+0RWXWi6wOmx5k74F3DVJJoGyUwSyTVeEQWmGbHw9VCfm3n6QQRMGsGacWN26E6iPoAPp
	jaFlUDXCh/MEtbMsXc0ibIA0yxORSqTfpxPyfvNKBHm3NMHFYp2FP+X52723RPUFh++6pC/9p/B
	A3xIlfMbqIlV/EsnT8kJpbxtScVB4inEB2EOcJFQGnYlQ6utbTL4YUbHlsu4ie7Sl23cdubbYV6
	MXjG6DdwPDYtrAqNbm70CxAjNp1oZsa3AtqT4qeB3TAl7k7ePUlOLv3aZhtNHDPz8dqQ/8C0axp
	c3+0eXD/Vy2QU/EtjUubk4Ok+CYTdfRVgzoDFH8WSy4h4cVOTeV0WaZEN1Ol56EpAaaHfDHHRSs
	hed13B/nAEz7pTuOMA1sVFA7ehP1M6/AXvfMsHMZXaDIjd3/j1Vi7qvQE4mh0C20ihZAL9TVM24
	/mDhhgUI7ukpMWzNl30BpS2znzvQDY0hc9YIB3k56i2vPNMRzqzFaBYJ5ltxYsqFV3DY4l2XSuz
	P5sGyw1qZRfR5dVqhZb4rxA45
X-Received: by 2002:a05:6512:acc:b0:5c3:b255:61d9 with SMTP id 2adb3069b0e04-5c3b4c99c20mr864192e87.51.1796837427422;
        Wed, 09 Dec 2026 09:30:27 -0800 (PST)
Received: from Haralds-Air.localdomain (h-85-24-230-197.A753.priv.bahnhof.se. [85.24.230.197])
        by smtp.gmail.com with ESMTPSA id 2adb3069b0e04-5c3b4596322sm673680e87.14.2026.12.09.09.30.26
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Wed, 09 Dec 2026 09:30:26 -0800 (PST)
From: Harald Nordgren <haraldnordgren@gmail.com>
To: Phillip Wood <phillip.wood123@gmail.com>
Cc: Alessio Attilio <attilio.alessio@protonmail.com>,
	git@vger.kernel.org
Subject: Re: [PATCH 0/2] ci: make Ubuntu container dependency setup reliable
Date: Wed,  9 Dec 2026 18:30:26 +0100
Message-ID: <20261209173026.240-1-haraldnordgren@gmail.com>
X-Mailer: git-send-email 2.98.0.rc0.306.g8256d84032
In-Reply-To: <7b6fda0e-f666-49d0-b1ab-55089c7b4a48@gmail.com>
References: <7b6fda0e-f666-49d0-b1ab-55089c7b4a48@gmail.com>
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

On 09/12/2026 14:39, Phillip Wood wrote:
> I'm confused by this. The jobs that use the Ubuntu rolling images seem
> to be installing packages just fine (see [1] for example). What problem
> is this patch series trying to solve?

Today linux-meson, linux-breaking-changes and linux-feature-testbed failed for me while installing dependencies, with a 404 for libcups2t64 from security.ubuntu.com:

https://github.com/git/git/actions/runs/48330935581

So it would be good to get a fix for this merged soon.
