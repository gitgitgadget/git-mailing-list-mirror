Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797791509;
	b=zW4zbcYQfE4NrDT3l1nK/0wGuGIb6skmc/I8ktow++NrTudRTc+3bx40G1BxteTevmko
	 UUUlwfzMqq7yvOMNlDMiYEaC3eEeufOOHlAILViGaDVunC4xP1Le00PKPsQ9REESg5KEO
	 /SZ7VhyCfrcTkqAMBa+teJkqwI9k8wbLfer7XwokeOyLVPK04GNFCrrw5/toY1pEO4RX4
	 1JvueOjfuTPxPATbMpG0exVtaEaESXyySS+A7SDaQYgKmufn5n+72Lb8kXuTfE5IoYZZ/
	 OrfwThHtQ6V0pHrtemK/6Bi1BsGn2MONz83oigvtlc0qeMkR/mZcjyk/10N6Kr22OGQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797791509;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=JPkAPChwcK7OobelaKs5bIipfxvnoeTdR+DD0EgpAx0=;
	b=O8v+KZWhJwXeM0VysPnxCKTjrj1NpjUeQy+tmfO+N+RwAJVjssjtcuNNDsPbjBcfzshZ
	 GuMYPumBszxs141qwMQ168w0CNrRWgbfV2Gj8/J8CnxekhCui+4Bna0ViZs86KMmPzfWM
	 dqb1cPFdzPeVFISX7Td64KrT6RLjLqyUekpp1Z6hNc16iCkViQkvwQ7J5XnBiTQAsCDNI
	 Mqd7UiG2lCIC+7LeAC/YtXPUVbdpRXZMtx86zP0oSACRR/07fp4O0wVWFwLw8+p9yuIOq
	 YokScrHIGvCI6vFoEXFbDy4RTbzZbVbONBY7zZjDGgSdXNU2IzAz5TADa9ANqYnQDlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=XPTM0I0B;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 8620E606A31A
	for <git@vger.kernel.org>; Sun, 20 Dec 2026 18:31:48 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 8620E606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=XPTM0I0B
Received: (qmail 9584 invoked by uid 106); 20 Dec 2026 18:31:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=4EKWdLluVAHI9v+ML65i2MLWxiRwCX+SaVtX0thqSF4=; b=XPTM0I0BlowBvksZbRPl2Kh08u0FYJ18/nA0EtFm1t1AEYJH7FsUHrAS2S+NUWt92EEBur7iEX33nmtLaGZuVCK/zcuznGViTJsca2juCAWf895HOlFsSSsagA8evP1N7LITLgh8fBX5BK/nn7VesNiLBURDViLk8FILYVJJY46NdT2BA5czzU3af0JU2IoQ0NKygOMEVO4wjyyIBqOGzBkYRWxdpWWRz1PONslagjbHdKSgVATZ4S9DjiFm+ZtSqK4yXltKyjRBh/mhzHibD99fzX1nPt3obYWapAAo6OuFjzEh38ckOm+B+gUdSOZPQc0GlqOlv2uO4Rt5Qi+alg==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Sun, 20 Dec 2026 18:31:47 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 90475 invoked by uid 103); 20 Dec 2026 18:31:47 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Sun, 20 Dec 2026 13:31:47 -0500
Authentication-Results: peff.net; auth=none
Date: Sun, 20 Dec 2026 13:31:46 -0500
From: Jeff King <peff@peff.net>
To: unlinkedbyte via GitGitGadget <gitgitgadget@gmail.com>
Cc: git@vger.kernel.org, M Hickford <mirth.hickford@gmail.com>,
	Junio C Hamano <gitster@pobox.com>,
	unlinkedbyte <ygm03@protonmail.com>
Subject: Re: [PATCH v3] credential-cache: do not return expired credentials
Message-ID: <20261220183146.GD2782574@coredump.intra.peff.net>
References: <pull.2522.git.git.1797274999747.gitgitgadget@gmail.com>
 <pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=utf-8
Content-Disposition: inline
In-Reply-To: <pull.2522.v3.git.git.1797717339639.gitgitgadget@gmail.com>

On Sat, Dec 19, 2026 at 09:55:39PM +0000, unlinkedbyte via GitGitGadget wrote:

> git-credential-cache keeps each credential in memory for a limited
> window of time and relies on the daemon to forget it once that time
> has passed. Each entry's expiration time is computed from the wall
> clock, but poll() (which acts as the expiry timer) measures its
> timeout against the monotonic clock. On Linux, that clock does not
> advance while the machine is suspended, so a suspend/resume cycle
> pauses the expiry countdown, and a credential that should have been
> dropped while the machine slept survives.
> 
> After resume, a new connection wakes poll() before its timeout runs
> out, the daemon serves that client before calling check_expirations()
> again, and lookup_credential() only checks whether an entry matches,
> not whether it has expired. A cached credential can, therefore, stay
> available well past the timeout the user configured.

Interesting. I think this is an indication that poll() is the wrong
alarm mechanism to use for our expirations (which are wall-clock based).
But it is probably not worth the effort to try to have a separate timer.
If we avoid returning an expired entry (as this patch does), the worst
case is holding it in memory a little longer than expected across a
suspend/resume.

> Make lookup_credential() skip expired entries, using the same
> comparison as check_expirations(), so that lookups check every entry
> against the current wall-clock time and do not return one that is no
> longer valid. The skipped entries are removed by check_expirations()
> on the next iteration of serve_cache_loop(), right after the current
> client has been served.

I think that will give the correct behavior, but my first impulse was:
should we just check expirations before serving the credentials (after
waking up)?

Something like this (totally untested):

diff --git a/builtin/credential-cache--daemon.c b/builtin/credential-cache--daemon.c
index 65cc619bec..97a3a3521d 100644
--- a/builtin/credential-cache--daemon.c
+++ b/builtin/credential-cache--daemon.c
@@ -221,6 +221,7 @@ static int serve_cache_loop(int fd)
 
 		in = xfdopen(client, "r");
 		out = xfdopen(client2, "w");
+		check_expirations(); /* in case poll() was slow */
 		serve_one_client(in, out);
 		fclose(in);
 		fclose(out);

I guess we'd still need the existing call to remain, though. It computes
the next wakeup, and we need to take into account any new entries that a
client gives us. So we'd end up checking expiration twice. Probably not
a big deal in practice, but I'm not sure if it is more or less ugly than
having to manually check expiration in lookup_credential().

> diff --git a/builtin/credential-cache--daemon.c b/builtin/credential-cache--daemon.c
> index 65cc619bec..4e37260cfb 100644
> --- a/builtin/credential-cache--daemon.c
> +++ b/builtin/credential-cache--daemon.c
> @@ -35,9 +35,12 @@ static void cache_credential(struct credential *c, int timeout)
>  
>  static struct credential_cache_entry *lookup_credential(const struct credential *c)
>  {
> +	timestamp_t now = time(NULL);
>  	int i;
>  	for (i = 0; i < entries_nr; i++) {
>  		struct credential *e = &entries[i].item;
> +		if (entries[i].expiration <= now)
> +			continue;
>  		if (credential_match(c, e, 0))
>  			return &entries[i];
>  	}

This looks obviously correct. There's no test, but I can't imagine how
we would reliably get the wall-clock and monotonic clocks out of sync in
the test environment.

-Peff
