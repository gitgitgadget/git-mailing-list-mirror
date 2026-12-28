Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=195.135.223.130
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798469012;
	b=WH2QY/Mi8l/OUvpiWposnDnNU3BGVXRuLan2qrkWFYDQ4sDdViIOTUR5xIdPxjfJ/xEB
	 xZScFvGKZ8o0D02htk21S8/7N1JsuNGnB3f2AsUGlsEaAnOn08Zwt2cqGnWNkWDR9Z2Qk
	 Mzc4srYqYK8br0BAp2RTU7cMIa+Zowhl9X/4ytSNkNTpl3Q+rKNssbNEtJNV+wW/cskC8
	 35O44k91ZhDNn71MzRHxCbYuVzRa9KSsLpkYkCE/NdQcZQTOXnYYzFJr+V4DO2/xJtBsH
	 GUhAP1rGfmOlHmZwlgV5Aa9oN/gZ9my1VRRSE2+X2A+picVO9uWHa71VcUUBR1VDKjQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798469012;
	h=DMARC-Filter:Received:DKIM-Signature:DKIM-Signature:DKIM-Signature:
	 DKIM-Signature:Date:From:To:Cc:Subject:Message-ID:References:
	 MIME-Version:Content-Type:Content-Disposition:In-Reply-To:
	 X-Spamd-Result:X-Rspamd-Action:X-Rspamd-Server:X-Spam-Score:
	 X-Spam-Level:X-Rspamd-Queue-Id:X-Spam-Flag;
	bh=F0SDtyWiRuBWUqB+H/lZHJ+GY6FD2wOAfxULbhvkdVY=;
	b=nGTXQhhwsW7eVu4WD0Q8xzrz/exSH8DgXr24WCkVsVqhtsjwzwRexSnhk2etKwIApber
	 LVBYWTujyumbB5VjbZhE3tYaFJb76bxWqD/v4War6BxhhEWRbCdQi8JWwTDxnoi4FgKAt
	 OhnEk/U7BkfnLY3SYLoj3eB9ZYO7QXoZVaCvq3fet8eEgQzpdft8GrAnIxpevGXhY+jVK
	 qGpBg6bxVVlVdQTDZLZrx/SKirs0Ps9ojXE8yxrFRn1aqiOroOoPaN4K21dcz9j2wEd+d
	 7b/iO77Ac1OIGADNQ90MWvMqhqkzj6avxHaP4qRSnNtyVRZ7qGo5vZtIt2frk7USjuQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=suse.de;
	spf=pass smtp.mailfrom=suse.de;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vMvVNoy6;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=usJI0GeG;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vMvVNoy6;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=usJI0GeG;
	arc=none smtp.remote-ip=195.135.223.130
Received: from smtp-out1.suse.de (smtp-out1.suse.de [195.135.223.130])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 76F44606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 14:43:31 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 76F44606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=suse.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=suse.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key, unprotected) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vMvVNoy6;
	dkim=pass header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=usJI0GeG;
	dkim=pass (1024-bit key) header.d=suse.de header.i=@suse.de header.a=rsa-sha256 header.s=susede2_rsa header.b=vMvVNoy6;
	dkim=neutral header.d=suse.de header.i=@suse.de header.a=ed25519-sha256 header.s=susede2_ed25519 header.b=usJI0GeG
Received: from kunlun.suse.cz (unknown [IPv6:2a07:de40:b306:2000::2])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature RSA-PSS (4096 bits) server-digest SHA256)
	(No client certificate requested)
	by smtp-out1.suse.de (Postfix) with ESMTPS id 30B8B2230E;
	Mon, 28 Dec 2026 14:43:28 +0000 (UTC)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798469008; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F0SDtyWiRuBWUqB+H/lZHJ+GY6FD2wOAfxULbhvkdVY=;
	b=vMvVNoy6L27riAdHSg/IErPGcSPbkfXGxCMhLK4DkhH2KUf2pkwshQorVsIxi05DAe6i0Q
	dIPG5Cq2kp2PCxzJQKA2Ns2KniuWosdYd1D3orTtbK0qKUvSSKcFr2TsCPSGfpMbpQXbwD
	VkBk9Vec1bf6zPfbEuUmeAXjKo7BPwQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798469008;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F0SDtyWiRuBWUqB+H/lZHJ+GY6FD2wOAfxULbhvkdVY=;
	b=usJI0GeG1RmUlAJGHM7HCoTNHlQJwt6HIdCy4jBLf6iM+OjbbphbENTnFxTPHsnu7TiAkE
	Z1w4UIVpBf1xSdAA==
Authentication-Results: smtp-out1.suse.de;
	dkim=pass header.d=suse.de header.s=susede2_rsa header.b=vMvVNoy6;
	dkim=pass header.d=suse.de header.s=susede2_ed25519 header.b=usJI0GeG
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=suse.de; s=susede2_rsa;
	t=1798469008; h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F0SDtyWiRuBWUqB+H/lZHJ+GY6FD2wOAfxULbhvkdVY=;
	b=vMvVNoy6L27riAdHSg/IErPGcSPbkfXGxCMhLK4DkhH2KUf2pkwshQorVsIxi05DAe6i0Q
	dIPG5Cq2kp2PCxzJQKA2Ns2KniuWosdYd1D3orTtbK0qKUvSSKcFr2TsCPSGfpMbpQXbwD
	VkBk9Vec1bf6zPfbEuUmeAXjKo7BPwQ=
DKIM-Signature: v=1; a=ed25519-sha256; c=relaxed/relaxed; d=suse.de;
	s=susede2_ed25519; t=1798469008;
	h=from:from:reply-to:date:date:message-id:message-id:to:to:cc:cc:
	 mime-version:mime-version:content-type:content-type:
	 in-reply-to:in-reply-to:references:references;
	bh=F0SDtyWiRuBWUqB+H/lZHJ+GY6FD2wOAfxULbhvkdVY=;
	b=usJI0GeG1RmUlAJGHM7HCoTNHlQJwt6HIdCy4jBLf6iM+OjbbphbENTnFxTPHsnu7TiAkE
	Z1w4UIVpBf1xSdAA==
Date: Mon, 28 Dec 2026 15:43:26 +0100
From: Michal =?iso-8859-1?Q?Such=E1nek?= <msuchanek@suse.de>
To: Oswald Buddenhagen <oswald.buddenhagen@gmx.de>
Cc: Alejandro Colomar <alx+git@kernel.org>, git@vger.kernel.org
Subject: Re: [bug] git-blame(1) shows author date instead of commit date
Message-ID: <azJ1jp4dd6lsDrkZ@kunlun.suse.cz>
References: <azJknePGPM0Bpn3s@devuan>
 <azJvehatLCvkmvZ4@ugly.lan>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=us-ascii
Content-Disposition: inline
In-Reply-To: <azJvehatLCvkmvZ4@ugly.lan>
X-Spamd-Result: default: False [-7.51 / 50.00];
	SUSE_INTERNAL_BYPASS(-9.00)[];
	BAYES_HAM(-3.00)[100.00%];
	HFILTER_HOSTNAME_UNKNOWN(2.50)[];
	ONCE_RECEIVED(1.20)[];
	RDNS_NONE(1.00)[];
	HFILTER_HELO_IP_A(1.00)[kunlun.suse.cz];
	NEURAL_HAM_LONG(-1.00)[-1.000];
	HFILTER_HELO_NORES_A_OR_MX(0.30)[kunlun.suse.cz];
	NEURAL_HAM_SHORT(-0.20)[-1.000];
	R_DKIM_ALLOW(-0.20)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	MIME_GOOD(-0.10)[text/plain];
	MX_GOOD(-0.01)[];
	TO_MATCH_ENVRCPT_ALL(0.00)[];
	MIME_TRACE(0.00)[0:+];
	ARC_NA(0.00)[];
	FREEMAIL_TO(0.00)[gmx.de];
	DKIM_SIGNED(0.00)[suse.de:s=susede2_rsa,suse.de:s=susede2_ed25519];
	FREEMAIL_ENVRCPT(0.00)[gmx.de];
	RCPT_COUNT_THREE(0.00)[3];
	DNSWL_BLOCKED(0.00)[2a07:de40:b306:2000::2:from];
	FROM_EQ_ENVFROM(0.00)[];
	FROM_HAS_DN(0.00)[];
	DKIM_TRACE(0.00)[suse.de:+];
	RCVD_COUNT_ZERO(0.00)[0];
	MISSING_XM_UA(0.00)[];
	TAGGED_RCPT(0.00)[git];
	TO_DN_SOME(0.00)[];
	DBL_BLOCKED_OPENRESOLVER(0.00)[suse.de:dkim]
X-Rspamd-Action: no action
X-Rspamd-Server: rspamd2.dmz-prg2.suse.org
X-Spam-Score: -7.51
X-Spam-Level: 
X-Rspamd-Queue-Id: 30B8B2230E
X-Spam-Flag: NO

On Mon, Dec 28, 2026 at 03:17:30PM +0100, Oswald Buddenhagen wrote:
> On Mon, Dec 28, 2026 at 02:46:38PM +0100, Alejandro Colomar wrote:
> > git-blame(1) should be showing the commit date, as that's the relevant
> > date when walking the chain of commits.
> > 
> i would generalize that, and therefore link back to https://lore.kernel.org/all/CAP9es6tyaGwfTguz5zgBmE5xN7MLDN3-rxRfo_JJBf79RCNzgg@mail.gmail.com/T/#u
> (yes, again).

I think you do not want the dates but the commit order here. Dates are
just some metadata that can be filled in arbirtarily. Yes, in most
workflows it is advised to use a date sometime between when the change
was authored and when it landed in the git tree but that's only advisory.

And there is no well-defined commit order either in repositories that
have merges. If you use rebase workflow to have no merge commits then at
least the order of the commits is well-defined, and you could have that
shown to see the order you wanted.

Thanks

Michal
