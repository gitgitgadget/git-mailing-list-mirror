Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=130.232.247.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796075112;
	b=dFjOaEFBFjsiW+opxeHFVp41lL9Piy+laNnzO84aZaAK8ldr+EQ3my5V3d/5TDdBR7/N
	 GUhAvlpoRrqOACwIzEsLVsQn6tdk/sPliVW2+wa+tvOFcTc5GweOX/MDYNNI+Wm40HxWM
	 QLFHmXr8ecI+dz93WuOtQuXEogpPpNTKjY3B9ryAlA+4W8uWCk0/KoE42BQ7AGlDvIHOD
	 Hs8M6VMHPz0O0EvxdnOcN61PCNcXT5BLRMHrDF3BaadaQzAqYLlkmUfXqosdFCOEUuCjJ
	 iqbR0FouEIztA0gaqZ8zhREElbfs1XQqs+rw7vdNmjLbnLC5Wh7iucF8xhH3f5pJb1g==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796075112;
	h=DMARC-Filter:Received:Received:Received:Received:Date:From:To:CC:
	 Subject:Message-ID:In-Reply-To:References:User-Agent:MIME-Version:
	 Content-Type:X-Originating-IP:X-ClientProxiedBy:X-FEAS-BEC-Info:
	 X-FEAS-Client-IP:X-FE-Last-Public-Client-IP:X-FE-Policy-ID:
	 X-FE-Hostname:DKIM-Signature;
	bh=XaXxR/ruwIvOErMLFyahAZiPkfVtgghp+m3ZpRxwp/s=;
	b=rY07IrohqQS4I8NWoZkCoYP9nwEiC7GWrAmBiyXcOWdxjWD/sr+J7CZDeKThEktftn7j
	 5cX/qpFv1or6V9J6Nsh68JtNlGg6rnN0qC/jatuUzYB+XybZbfuyqI8NjXTYehTJbw+/q
	 HRRgH/Gickt6fCw+SmIPe3XhWhnYVl9SHBk3dqJkAOrLzMwMnZC6Zn1Ahp4kg30aCr5PS
	 wY+T60vSw2FtBFsgA6hXtpHAvWLezB8vahCre9cTvCWiPwKCKR/2Wsl72mZDmzU1s6iTN
	 Qwz3rbgyNS0F7+nc2wtBK31PFjOOrdxwMY46Oy7sbdoFOettJGT/pp9Tcy9lA8q/c/w==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=utu.fi;
	spf=pass smtp.mailfrom=utu.fi;
	dkim=pass header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=Tp7L05np;
	arc=none smtp.remote-ip=130.232.247.4
Received: from fortymile.utu.fi (fortymile.utu.fi [130.232.247.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B3903606A327
	for <git@vger.kernel.org>; Mon, 30 Nov 2026 21:45:10 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B3903606A327
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=utu.fi
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=utu.fi
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=utu.fi header.i=@utu.fi header.a=rsa-sha256 header.s=out-utu-v3 header.b=Tp7L05np
Received: from smtp-04.utu.fi (smtp-04.utu.fi [130.232.207.47])
	by fortymile.utu.fi  with ESMTPS id 6AULiwQI028127-6AULiwQK028127
	(version=TLSv1.3 cipher=TLS_AES_256_GCM_SHA384 bits=256 verify=NO);
	Mon, 30 Nov 2026 23:44:58 +0200
Received: from ex19-06.utu.fi ([130.232.247.46])
	by smtp-04.utu.fi with esmtps  (TLS1.2) tls TLS_ECDHE_ECDSA_WITH_AES_256_GCM_SHA384
	(Exim 4.95)
	(envelope-from <taahol@utu.fi>)
	id 1xY9BC-000Jx9-He;
	Mon, 30 Nov 2026 23:44:58 +0200
Received: from localhost (86.50.95.90) by ex19-06.utu.fi (130.232.247.46) with
 Microsoft SMTP Server (version=TLS1_2,
 cipher=TLS_ECDHE_RSA_WITH_AES_256_GCM_SHA384) id 15.2.2562.57; Mon, 30 Nov
 2026 23:44:58 +0200
Received: from localhost (localhost [local])
	by localhost (OpenSMTPD) with ESMTPA id 7dea1a23;
	Mon, 30 Nov 2026 21:44:58 +0000 (UTC)
Date: Mon, 30 Nov 2026 23:44:58 +0200
From: Tuomas Ahola <taahol@utu.fi>
To: Tuomas Ahola <taahol@utu.fi>
CC: <git@vger.kernel.org>, Junio C Hamano <gitster@pobox.com>, Julia Evans
	<julia@jvns.ca>, Kristoffer Haugsbakk <code@khaugsbakk.name>
Subject: Re: [PATCH v5 1/2] command-list.txt: add gitformat-loose(5) and
 gitpacking(7)
Message-ID: <20261130214458.ktopD%taahol@utu.fi>
In-Reply-To: <20261130162257.24770-2-taahol@utu.fi>
References: <20260909052501.8448-1-taahol@utu.fi>
 <20261130162257.24770-1-taahol@utu.fi> <20261130162257.24770-2-taahol@utu.fi>
User-Agent: s-nail v14.9.22
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain
X-ClientProxiedBy: ex19-14.utu.fi (130.232.247.54) To ex19-06.utu.fi
 (130.232.247.46)
X-FEAS-BEC-Info: WlpIGw0aAQkEARIJHAEHBlJSCRoLAAEeDUhZUEhYSFhIWkhZXkguLT4lWFxYWFhYWFBeUVxfSFhISFlbSBwJCQAHBCgdHB1GDgFIWUhZW0gCHQQBCSgCHgYbRgsJSFhI
 WkhZXEhZW1hGWltaRlpYX0ZcX0hQSFhIWEhcSFhIWEhYSFpYSAsHDA0oAwAJHQ8bCgkDA0YGCQUNSFhIWVFIDwEcKB4PDRpGAw0aBg0ERgcaD0hYSFlfSA8BHBscDRoo
 GAcKBxBGCwcFSFhIWVtIAh0EAQkoAh4GG0YLCUhY
X-FEAS-Client-IP: 130.232.207.47
X-FE-Last-Public-Client-IP: 130.232.207.47
X-FE-Policy-ID: 3:5:2:SYSTEM
X-FE-Hostname: fortymile.utu.fi
DKIM-Signature: v=1; a=rsa-sha256; q=dns/txt; d=utu.fi; s=out-utu-v3; c=relaxed/relaxed;
 h=date:from:to:cc:subject:message-id:references:mime-version:content-type;
 bh=XaXxR/ruwIvOErMLFyahAZiPkfVtgghp+m3ZpRxwp/s=;
 b=Tp7L05npTIydN1YGzdllZzhpJA8zHV3wuRiPWigFlVJ8w3bCXlk80uNLatMY1rVbKJyn/0BNdEnU
	j1F867cVDuiR5jG1xri2e5yzxqT7LOfyXFaxf0rn5tFRlHQjyDUGhj3UQ0QeN5RBmKu2KQJv7nRO
	gIhRVyNo7i9CJEhJxYRB3NFhgbhSLdNLq1S0vbXJ+Hzj/13SruzCmGTG4RYFIZmwlXqUxHg+DPJf
	Hd65+doec1/lnGBX+ZTH4U6B1kxIDdADspdpQ9pdLC2v0uyNAp9CKqbDbSLLnL3cV042VxhEJv7V
	kM4MtG9m4ZvaHZ/rbD/4BZlYnNztsxGcr3dbnQ==

Tuomas Ahola <taahol@utu.fi> wrote:

> Four manpages from sections 5 and 7 are not featured in
> command-list.txt as concept guides or interface manuals.
> 
> Two of those omissions are intentional: gittutorial(7) is a mere stub

s/gittutorial/gittutorial-2/ -- d'oh!

> since bfae357a46 (doc: remove gittutorial-2, 2026-10-26), and listing
> gitweb.conf(5) was explicitly decided against in [1].
> 
> The other two cases, however, are genuine documentation bugs.  Fix the
> gaps by adding gitformat-loose(5) to 'developerinterfaces', and by
> marking gitpacking(7) as a 'guide'.
> 
> Links:
>   1. <pull.691.v3.git.1596590347.gitgitgadget@gmail.com>
> 
> Signed-off-by: Tuomas Ahola <taahol@utu.fi>
> ---
