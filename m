Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=157.230.60.252
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798085696;
	b=4DOaGS5UDHbrA9k2YzXdV9uNotaIbSFILGg5TQso0e6dMTCPkUGh1MMm03BBTMS26j11
	 +cHRI0BnmAu80IhWIk7EnxThVjz+OhFUp8i5ZMNesa5ovgV0gwV02uSvaXLfyFb17w7j9
	 Xk+vZPGUGa92TVCp/MRICoDaM4Qd1jt8HuIcOeE9CsgDpKobpJ21BUhOFCWFMhmetVaMl
	 SbXq0xsM34Jr9IypEJ9x/gszFbi2NKgVbBg48BNdXnfjkldleuB7I/upz9IIXcYiU5vLt
	 IgOXqf09ZMX7G0GJWcw2kUExHx23xhPTxk1twAE3sPm5CrWhKcFFl+G3V4Wt2WxqdRw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798085696;
	h=DMARC-Filter:DKIM-Signature:Received:Content-Type:Date:Message-Id:
	 Subject:Cc:To:From:Mime-Version:Content-Transfer-Encoding:X-Mailer:
	 References:In-Reply-To;
	bh=c7i/ThlkWwiNHrOZaVmnnLhL8AyzEItnWZiLGufzYYk=;
	b=jFYvm0Bgxofq5qwYRWz9A1inx5y1eFsUMffxQe3IIDg9ksjgGqx8VOWrJkvjxyn413d7
	 HMT+BzvJi0qVeLdsWZzRP9lHlIh+W0z1VD2SondMpTo3dJDXtuVsY7xDH0pWSMhIHOPeO
	 oW1fKqMbbOU6ORIOGqugzlrOnLSjltj1W4x28QzLtyTo8Q+ho6gESIL7jEbjouiPDkbFz
	 8lc/aJeREk6iuSCic2FRQDU4clOZOWwx7paxwhfmpep/+Kgy9sT7A08kLdZ8MTvn6AuYM
	 bnM0MO2AIlHZYl7E6315+J3mKlA8JP8l//UFtjn15BnMepWzkKf3GySD4X3YB0gp/qg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=lfurio.us;
	spf=pass smtp.mailfrom=lfurio.us;
	dkim=pass header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=pwaMBrAt;
	arc=none smtp.remote-ip=157.230.60.252
Received: from mail.normalmode.org (h01.normalmode.org [157.230.60.252])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 425D1606A31A
	for <git@vger.kernel.org>; Thu, 24 Dec 2026 04:14:55 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 425D1606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=lfurio.us
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=lfurio.us
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (1024-bit key) header.d=lfurio.us header.i=@lfurio.us header.a=rsa-sha256 header.s=default header.b=pwaMBrAt
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=lfurio.us; s=default;
	t=1798085695; bh=X37l+O5tvrzl2Z3njIXsXGnQj11Om77UfP4Ajt3dAyQ=;
	h=Date:Subject:Cc:To:From:References:In-Reply-To:From;
	b=pwaMBrAtx7TSS705RoUPff8aRlrb/Qsmy6j0DtxyJAuoHeeSva6bAV501a4e4Lr/9
	 KDBvVoaLnBUSNPERCVaRoBCBmEAsAh/VCTrzDjrtg6Ga9cmYBECCMnCKSoajvZkx1v
	 9neE8AXOuNBQAC4p9Rx9S3OSpwBxgzJo20iVM3/c=
Received: by mail.normalmode.org (Postfix) with ESMTPSA id 216486464E;
	Thu, 24 Dec 2026 04:14:55 +0000 (UTC)
Content-Type: text/plain; charset=UTF-8
Date: Wed, 23 Dec 2026 23:14:37 -0500
Message-Id: <DNSO6CPO7KR5.1YKGF8III85EA@lfurio.us>
Subject: Re: [PATCH v3 2/3] remote: defer remote.<name>.followRemoteHEAD
 validation
Cc: <git@vger.kernel.org>, "Colin Hinton" <colinlewishinton@gmail.com>
To: "Junio C Hamano" <gitster@pobox.com>
From: "Matt Hunter" <m@lfurio.us>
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
X-Mailer: aerc 0.21.0-0-g5549850facc2
References: <20261018235508.848-1-colinlewishinton@gmail.com>
 <20261208022943.3357950-1-m@lfurio.us>
 <20261208022943.3357950-3-m@lfurio.us> <xmqq1p78oj0k.fsf@gitster.g>
In-Reply-To: <xmqq1p78oj0k.fsf@gitster.g>

On Tue Dec 22, 2026 at 8:58 PM EST, Junio C Hamano wrote:
>> Git emits a warning for an invalid remote followRemoteHEAD value during
>> any command that loads the remote's configuration, such as 'git push' or
>> 'git remote -v', even though only 'git fetch' ever consults the value.
>
> A later paragraph notes that "git remote set-head" also reads this
> setting, so saying "even though only 'git fetch' (and 'git remote
> set-head') ever consult the value" avoids contradicting yourself later.
>
> It may also be worth mentioning two other effects of this change.
>
>  (1) remote.c:handle_config() used to pass 'value' directly to strcmp(),
>      which would dereference NULL on a valueless boolean config entry
>      like "[remote \"origin\"] followRemoteHEAD".  Storing it via
>      xstrdup_or_null() and deferring validation to
>      get_follow_remote_head() turns that into a clean "missing value for
>      '%s'" error, and only when "git fetch" actually needs the setting.
>
>  (2) when remote.<name>.followRemoteHEAD is set to an unrecognized value
>      while fetch.followRemoteHEAD is also configured, the code used to
>      leave '.follow_remote_head' as FOLLOW_REMOTE_UNCONFIGURED (0) and
>      do_fetch() fell back to fetch.followRemoteHEAD.  Now
>      '.follow_remote_head_seen' is set, so get_follow_remote_head()
>      warns and returns BUILTIN_FOLLOW_REMOTE_HEAD_DFLT (create),
>      matching normal last-wins overriding semantics.

Agreed (especially on point 2).  I'll update this message with the
additional details and remove the contradiction.

>
> We can see that the variable 'key' is used as a dual-purpose variable,
> in that its value is *only* needed in only two cases (either !setting,
> or the setting is unrecognized), yet its non-NULL ness is used as a sign
> that an error exists.

'key' being non-NULL is a sign that _some_ value was configured, and
therefore parsing of some kind needs done.  Although (in the interest of
what you say below), we can avoid the need for this aspect of 'key' by
keeping the 'else return ret;' from the first patch when selecting which
raw input to use.

> The variable is heap-allocated on every fetch
> with followRemoteHEAD configured, which feels wasteful.  I wonder if we
> can lazily do this, perhaps after we see we need it in an error message?
> Remember which of remote.*.followRemoteHEAD or remote.followRemoteHEAD
> needs to be reported in the early part, and use that as a substitute
> for the NULL-ness of the key, or something?

Yes.  How about we repurpose the 'key' variable to record the source of
the setting in a different way?  eg: point to the name of the remote
(from transport->remote), or NULL if using 'fetch.followRemoteHEAD'?
Below the variable is renamed to 'remote'.

With the heap allocations dropped, the main if/else chain that does the
value parsing can revert to using early returns instead of needing a
'ret' variable.

What do you think of this implementation?


static enum follow_remote_head_settings get_follow_remote_head(
		const struct transport *transport, const struct fetch_config *config,
		const char **no_warn_branch)
{
	const char *setting =3D NULL;
	const char *remote =3D NULL;

	if (transport->remote->follow_remote_head_seen) {
		setting =3D transport->remote->follow_remote_head_raw;
		remote =3D transport->remote->name;
	} else if (config->follow_remote_head_seen) {
		setting =3D config->follow_remote_head_raw;
		no_warn_branch =3D NULL;
	} else {
		return BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
	}

	if (!setting) {
		if (remote)
			die(_("missing value for 'remote.%s.followRemoteHEAD'"), remote);
		else
			die(_("missing value for 'fetch.followRemoteHEAD'"));
	}

	if (!strcmp(setting, "never"))
		return FOLLOW_REMOTE_NEVER;
	else if (!strcmp(setting, "create"))
		return FOLLOW_REMOTE_CREATE;
	else if (!strcmp(setting, "warn"))
		return FOLLOW_REMOTE_WARN;
	else if (no_warn_branch &&
			skip_prefix(setting, "warn-if-not-", no_warn_branch))
		return FOLLOW_REMOTE_WARN;
	else if (!strcmp(setting, "always"))
		return FOLLOW_REMOTE_ALWAYS;

	if (remote)
		warning(_("unrecognized remote.%s.followRemoteHEAD value '%s' ignored"),
				remote, setting);
	else
		warning(_("unrecognized fetch.followRemoteHEAD value '%s' ignored"),
				setting);

	return BUILTIN_FOLLOW_REMOTE_HEAD_DFLT;
}
