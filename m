Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798064215;
	b=jTbjYUuRFJmCnQDiVkxGNYnZLnGLq4PZqugMjeZ/MdFkTvmRhVPRv5+7aKEdksSFbgDX
	 jSkgLVPDBt0zxLwivxtPuFs6jz9nTWUKWGQU15P9db13HA90CWgeQEu7vGP6OR8wVjbTa
	 z5UR0FQ6f+3fNyKsFTUlqMgO0DWZjPHpbZC44gJ3rrTwYjsPMCOcPF7cLF3mVIz89t9f0
	 sbiXdkgIV233zH1TKbcA56D0Qu4pSJS4ht9KInvVCEkMuut6cJKZ/XJIsW3VXIYrdNz0O
	 ofxTLQVOd4piDD6cW1PEh++LcsuDW42oMdJD99kqBcjzj1rsBEQmoGPknkLInC2g8vQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798064215;
	h=DMARC-Filter:DKIM-Signature:Received:Mime-Version:
	 Content-Transfer-Encoding:Content-Type:Date:Message-Id:Subject:Cc:To:
	 From:X-Mailer:References:In-Reply-To;
	bh=mEngbg1aKASIvkfil4Sqt5u688vN8dXRvh8C/uJPAMU=;
	b=dYlMLb5+16qhaNh1Ply5RqbFqoUyQh9LZVAyfw5gBji5iFZI918tjn8fabZLr+Pij0iX
	 yhnXuK1DF8PyYS5snhLq0WptHMplXuf9Lhd9+p7F2uLlJX4cK4/Pn7Ly5DqLtBNLfTI+L
	 VMLs/w5pO6WB52GIs+3QvwRtQsWjFNvBacHJwS0NgsSgVFtoZwgXpjc12BB4MTO1dK5ca
	 4CSBpftL7Wr7PVV081EseyNvVPwou0EEnuGDPfjE/EhKlMceu/hyMLNB9ZmNO0Z2658k+
	 SFFWo7dU9elwGBUUtcWWxeNDfDquq5PXTC+QZpG2sBraYA3GtWlwdmzYXQopZmSsGKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=qHkI8oxm;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 00DE5606A334
	for <git@vger.kernel.org>; Wed, 23 Dec 2026 22:16:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 00DE5606A334
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=qHkI8oxm
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1798064208; bh=L3+n3yjxjCsMjVk6RvwPcWQ9dDy+kRakAQ4r9+cqIaE=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=qHkI8oxmN9REAotmM12ekx70hDVb7oj2rSEISBqFxCe9OndVoSLEt+nr5YWfD70Zg
	 WeXb5kh5AosrAILjvFXAOu29LS9TJfxeAxaK7Q7GdQ4J33rIQdNowxD3K/nb+Ude+X
	 FooZxlQ0mE1V8nHmti4O9d9vD2PEMSj9B1PAy2pg=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 2D24564651;
	Wed, 23 Dec 2026 22:16:48 +0000 (UTC)
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0
Content-Transfer-Encoding: quoted-printable
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 17:16:30 -0500
Message-Id: <DNSGK5NI3GAX.3FY173UXRJFOD@lfurio.us>
Subject: Re: [PATCH v5] gitignore: rewrite wildcard description
Cc: "Windl, Ulrich" <u.windl@ukr.de>
To: "Junio C Hamano" <gitster@pobox.com>, <git@vger.kernel.org>
From: "Matt Hunter" <m@lfurio.us>
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <07b3498d83424cac87221724b371839a@ukr.de>
 <xmqq5wyjxgyn.fsf@gitster.g> <xmqqh5hx4jz3.fsf_-_@gitster.g>
 <xmqqcxrowzjn.fsf_-_@gitster.g> <xmqqy09hztro.fsf@gitster.g>
 <xmqqfqvoh72c.fsf@gitster.g>
In-Reply-To: <xmqqfqvoh72c.fsf@gitster.g>

On Wed Dec 23, 2026 at 12:58 AM EST, Junio C Hamano wrote:
> The documentation for '.gitignore' makes reference to fnmatch(3) and
> FNM_PATHNAME to describe how an asterisk "*" and a question mark "?"
> behave.  Even though it spells out that these wildcard characters do
> not match a slash, it does not say if an asterisk matches an empty
> string (it does).
>
> Rewrite the section so that the readers would get a more complete
> picture without requiring them to know what fnmatch(3) and glob(7)
> say.
>
> Helped-by: Matt Hunter <m@lfurio.us>
> Signed-off-by: Junio C Hamano <gitster@pobox.com>
> ---
>  * The only change is the one we discussed during v4 review thread, to
>    clarify that '*' does not match string with '/' in it, not just a
>    string with a single '/' character in it.

I'm happy with this version.  Thanks!
