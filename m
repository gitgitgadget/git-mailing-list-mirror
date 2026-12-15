Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797301975;
	b=o41DSjKae08SV0igkvRdCx9Hpo2QGJJYy/kqqoMuHAYJlVUBdz5h5edE7oxpG8GGavE/
	 j73eCUrkobALQxwk3qol0Ce43fxLdy016YNuMsT3h3k1QWrSIHcuPvV6bLd8qFT7TJQq3
	 e/Nrmk4Agtzp0I0cntfk1i+Xg3OHvcH+U9QVK/whLBpsIj/evvQcVU98uK0gy10exe9rV
	 lhCkUMJHeKa9wb5q4H+oyRaUhNvLgyvK4k9kGsSv5C3P0lXsRMiqwKz3T7PLWjD6od8VQ
	 yEG6NSXy4UVrHXSj8P9Uw2boQB5ybfBmZVNjW1katM9YcAtU4jJJphEn8OG+Wax7iGg==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797301975;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Cc:Subject:Message-ID:References:MIME-Version:Content-Type:
	 Content-Disposition:In-Reply-To;
	bh=93IpWO310fNsZaAUZLV33t9kdeWRXFimWJ2odhpdrHY=;
	b=FHmkAlgGkEGx6ziFLzwq0VuRpfojDNtT4P3OymBHps5kWvdrPKo1vdJ3FjF/9zpgtcmI
	 f/AbBzP7Ten1JEmy/1gM6/Xbs+tuOPWDe64QlIgoKo5zYCIZ/28hU+TLBwo4S/aUff7Zs
	 vXwH2ILLI8mf6+Ka6rPW5rwO6ZncC/wRAMC764s7oB2Eds6QtLQhBRKP31Ue6n7wQwwsG
	 GTqoLRY5ep5/Z4mjzuZFM+9IbYXNv9VJMa36l7+KKfG/GW8fbC6VQ7IJn0lOUqibrf0QE
	 krI85gexwfcKlWg92N0k3GKyWltt0pJwZmMO+h7NFCY1QUTkZup0KkXtpDDr4qHKafg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=ZAdRAlmq;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 73DA5606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 02:32:54 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 73DA5606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=ZAdRAlmq
Received: (qmail 88141 invoked by uid 106); 15 Dec 2026 02:32:47 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:cc:subject:message-id:references:mime-version:content-type:in-reply-to; s=20240930; bh=lSn80uoi9JHN4iLOAcP7sD18C+Bw/kUqSepFEkpuwK0=; b=ZAdRAlmqnk+8JTqV123WEL8M7BsaOpTCmzXiSVmaxXXB27+iOGVyWsQhGUzsllP4B1NtHCcDG0e02/3pAbodg1Xt+wl3OxTLSFhB2Z4sgrSVzJkS9FUlEZ/omhN2dhkSDyuPLZ63rHT5GXXebSwcvKRhy5cKBKkCr5MfD+Pd+VdN2etpAhJbB7r3rOHuELRdv6bsO8vQ7KESee18Y3a1jxpFJjLUoi2t1Shb9PxKeewsvabod93c02Jy8bMEeTP3gyNG9T4vNQVbh0U4jNTCEpKCrsKNKmLVkUeE6oTZF7gPeZ22jUY85OGjwUMe5KJehAgVKgd9N7riXDMVYks+CQ==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Tue, 15 Dec 2026 02:32:47 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 110318 invoked by uid 103); 15 Dec 2026 02:32:47 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Mon, 14 Dec 2026 21:32:47 -0500
Authentication-Results: peff.net; auth=none
Date: Mon, 14 Dec 2026 21:32:47 -0500
From: Jeff King <peff@peff.net>
To: Junio C Hamano <gitster@pobox.com>
Cc: git@vger.kernel.org
Subject: [PATCH v2] fast-import: drop support for "option git
 allow-unsafe-features"
Message-ID: <20261215023247.GA1531991@coredump.intra.peff.net>
References: <20261211182001.GA179983@coredump.intra.peff.net>
 <xmqqjylchboa.fsf@gitster.g>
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
In-Reply-To: <xmqqjylchboa.fsf@gitster.g>

On Mon, Dec 14, 2026 at 10:51:33AM +0900, Junio C Hamano wrote:

> This description may have been accurate back when 68061e3470 was
> written, but builtin/fast-import.c has changed since then.  In
> 863937696e (fast-import: use parse_options() for command line options,
> 2026-08-11), Christian changed parse_argv() to use parse_options():
> 
>     static void parse_argv(struct fast_import_state *state)
>     {
>             int argc = parse_options(state->argc, state->argv, state->prefix,
>                                      state->option, fast_import_usage,
>                                      PARSE_OPT_KEEP_ARGV0);
> 
> Now parse_argv() handles --allow-unsafe-features through
> fast_import_options[] and no longer calls parse_one_option().  The only
> caller of parse_one_option() is parse_option(), which is only invoked
> for "option git <opts>" lines from the input stream.

Ah, thanks, I hadn't been following that. Looks like that builds on top
of c2b4099f84 (fast-import: use early_scan_options() for
--allow-unsafe-features, 2026-11-02) to handle the hacky double-scan
case.

> > @@ -3888,6 +3888,7 @@ static int parse_one_option(struct fast_import_state *state, const char *option)
> >  	} else if (!strcmp(option, "stats")) {
> >  		show_stats = 1;
> >  	} else if (!strcmp(option, "allow-unsafe-features")) {
> > +		check_unsafe_option(state, "allow-unsafe-features");
> >  		; /* already handled during early option parsing */
> >  	} else {
> >  		return 0;
> 
> If this is not called from parse_argv() anymore, do we still need this
> stub?

Right, I think we should get rid of it.

> I guess we want to silently ignore "option git allow-unsafe" in a
> malicious input stream, rather than erroring out with "no, that option
> is not supported"?  Other options like 'import-marks' are explicitly
> rejected with die(), instead of being silently ignored, thanks to not
> being listed in parse_one_option() here, and a slight inconsistency in
> the behavior is a bit annoying, but at least this way we won't break
> existing streams that have malicious "option git allow-unsafe", which we
> can argue is a merit?  I dunno.

I don't think we need to care about malicious input streams. Dropping it
and letting Git say "I don't know about that in-stream option" seems
like a positive to me.

It's possible, of course, that some non-malicious stream includes it for
no good reason (it never did anything!) but I find that rather unlikely.

Here's a v2 patch that drops it and explains the current situation.

-- >8 --
Subject: fast-import: drop support for "option git allow-unsafe-features"

We would not ever want to recognize "allow-unsafe-features" inside a
fast-import stream. The whole point of the flag is that the stream is
untrusted by default, and that option (from the command line) marks it
as trusted. So declaring it inside the stream defeats the purpose; it
either does nothing (because we already allow all options) or it is
forbidden (because by enabling other unsafe options, it is itself
unsafe).

However, parse_one_option() recognizes it but treats it as a silent
noop. This is due to historical reasons. Back when we added
--allow-unsafe-features in 68061e3470 (fast-import: disallow "feature
export-marks" by default, 2019-08-29), this function was used as part of
both command-line parsing and in-stream processing. Due to ordering
constraints discussed in that commit message, we had to parse
--allow-unsafe-features separately up front, before we looked at the
stream at all. It was added to parse_one_option() as a stub so that we
can flag it as recognized when making our second pass over argv.

However, that commit did not consider "option git <opts>" at all, or the
fact that it also used parse_one_option() for in-stream options! If the
noop code were ever filled in to actually do something, it would be a
security bug.  Luckily, it accidentally did the right thing and we are
OK, but it is a potential hazard going forward.

Building directly on top of 68061e3470, the obvious thing to do is to
mark "allow-unsafe-features" itself as unsafe, and complain when we see
it in-stream. But since that time, fast-import's argv parsing was
updated by 863937696e (fast-import: use parse_options() for command
line options, 2026-08-11). So the command-line parsing no longer needs
the noop hack from 68061e3470, and we can simply delete it entirely.

Note that a stream specifying "option git allow-unsafe-features" will
now always abort. But that behavior is reasonable, as specifying it
never did anything in any version of Git (and doesn't make any sense, as
discussed above).

Signed-off-by: Jeff King <peff@peff.net>
---
 builtin/fast-import.c  | 2 --
 t/t9300-fast-import.sh | 6 ++++++
 2 files changed, 6 insertions(+), 2 deletions(-)

diff --git a/builtin/fast-import.c b/builtin/fast-import.c
index ab5d2a2344..3ff2099c68 100644
--- a/builtin/fast-import.c
+++ b/builtin/fast-import.c
@@ -3887,8 +3887,6 @@ static int parse_one_option(struct fast_import_state *state, const char *option)
 		option_quiet();
 	} else if (!strcmp(option, "stats")) {
 		show_stats = 1;
-	} else if (!strcmp(option, "allow-unsafe-features")) {
-		; /* already handled during early option parsing */
 	} else {
 		return 0;
 	}
diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 15f511fb6b..146513d976 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -4087,4 +4087,10 @@ test_expect_success 'Y: rewrite submodules via stdin' '
 	)
 '
 
+test_expect_success 'allow-unsafe-features not respected in input stream' '
+	echo "option git allow-unsafe-features" >input &&
+	test_must_fail git fast-import <input 2>err &&
+	test_grep "does not support option: allow-unsafe-features" err
+'
+
 test_done
-- 
2.98.0.rc1.297.g86838b78cc

