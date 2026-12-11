Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=217.216.95.84
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797013211;
	b=qJUmBlExEPeVtJNmqCeviCpv6ncj2tygVuY17tKO2BMyOR7WKqvwnAUMVaZrWKqznd7O
	 kZ3F+I34CV2JQvq58UJq2mfiRhwZE/hRx/ydC/CgH60UNbZIibG6Zmf6dj9qrRYzjWkb9
	 j3hSAr4lb4sIVCbM46QuJFxyF5wFjVH7zknBoaAEuXxz6MqaD/ufQlv9utxzvS07sg7Hq
	 mtkmfdEiNXOomRv4YRt0WAJ4uvSMYkFzr3o5KeOJZo2SLlfjLy0IfqYHLxVeQHDA98fGz
	 1cqIN3FcH39fgJf1aH7lAYbdnt2KzozjWXBJFkbx9vI86zAAri4Do9ESNiqBChxpHqw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797013211;
	h=DMARC-Filter:Received:DKIM-Signature:Received:Received:Received:Date:
	 From:To:Subject:Message-ID:MIME-Version:Content-Type:
	 Content-Disposition;
	bh=XcHKL6IDW/A1fuiwrRWX0GAmsPvdwn7Z53diHjThVrw=;
	b=occPjN9plb7D1UFf+j3Yl08o4YWpqWrGKkNbHWNfl5R/7SLT1Kecvs9yyOl4/eV+1VrD
	 Ef9pGyb9inRsJgi+k9s3ZbPHF1wZxJMzbqqC3fAUmi9Nmiu55UDfnygHxDv2JFqIk+/b+
	 Ekw1UZ/OtqKQv404F1Uhjj5fqroMSzxP/2GK/86PC0ztzOfd34z9qZd9AsetcQjNWeyia
	 nnlCl0QDkrCXh8A98mPboMh2FlmZpDuyWpXVGK8KmzgT5kuuXsNTnilBTlPa2rG8Bz0DU
	 wyFPVGZtMyp/A8sXH0g3sGGNXbbjXaoG2IAVGTb98MZJmrKwkPMq1/Vxv+yQ0H/oB2g==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=peff.net;
	spf=pass smtp.mailfrom=peff.net;
	dkim=pass header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=gBSlN2z0;
	arc=none smtp.remote-ip=217.216.95.84
Received: from cloud.peff.net (cloud.peff.net [217.216.95.84])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 03E3C606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 18:20:09 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 03E3C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=peff.net
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=peff.net
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=peff.net header.i=@peff.net header.a=rsa-sha256 header.s=20240930 header.b=gBSlN2z0
Received: (qmail 48657 invoked by uid 106); 11 Dec 2026 18:20:01 -0000
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed; d=peff.net; h=date:from:to:subject:message-id:mime-version:content-type; s=20240930; bh=+QCJy3/oY6ZFGxPPbhsxI/8R7wKB0qTem7ts8z+JjH8=; b=gBSlN2z0Ev0qlOLPt3M0ECG8IaOrlpEFQ0uMhaim7HlDMceRsYHMIYLlM0iZXLwzbmlrEJ8UiJzejtPfvfuJDzk81sUviBlQ/RvmIO39oe2P2TnuYfNJLg6E8gqdMpX618cErW07ZegZkhSDcf8upL0PWYmoK8snt23ahoSynOJmL8HqI56/T6WO9sn5t4PNA4Lszro5/6RaNIZzaCTR/inpjNdEDvpiUW8AuZ7OMIDd74shy3RjLnh8truzrjIK8ac0M61ueeS8Cu+1O+YMzJ5QRcTWvaNn5EV5XgciBgqlz7Pn+spCQUKllpJSBgKpkTQbBe4BYnA9lmoghzyy0g==
Received: from Unknown (HELO peff.net) (10.0.1.1)
 by cloud.peff.net (qpsmtpd/0.94) with ESMTP; Fri, 11 Dec 2026 18:20:01 +0000
Authentication-Results: cloud.peff.net; auth=none
Received: (qmail 61878 invoked by uid 103); 11 Dec 2026 18:20:01 -0000
Received: from coredump.intra.peff.net (HELO coredump.intra.peff.net) (10.0.0.2)
 by peff.net (qpsmtpd/0.94) with (TLS_AES_256_GCM_SHA384 encrypted) ESMTPS; Fri, 11 Dec 2026 13:20:01 -0500
Authentication-Results: peff.net; auth=none
Date: Fri, 11 Dec 2026 13:20:01 -0500
From: Jeff King <peff@peff.net>
To: git@vger.kernel.org
Subject: [PATCH] fast-import: explicitly disallow "option git
 allow-unsafe-features"
Message-ID: <20261211182001.GA179983@coredump.intra.peff.net>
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

Our option and feature parsers can take input from the command line
(which we trust), or from the input stream (which may not be trusted).
We protect ourselves against unsafe options by default, but allow the
user to override that with --allow-unsafe-features.

Obviously we only want to allow that override from the command-line, as
taking it in the options stream would defeat the purpose. This
fortunately works correctly, but it is mostly by accident.

When we added the option in 68061e3470 (fast-import: disallow "feature
export-marks" by default, 2019-08-29), we focused on parse_feature(),
not realizing that "option git <opts>" even existed. However, because of
ordering constraints discussed in that commit message, we had to parse
--allow-unsafe-features separately up front, before we look at the
stream at all. It is only in parse_one_option() as a stub so that we
can flag it as recognized when making our second pass over argv.

So we allow "option git allow-unsafe-features" in the input stream, but
fortunately it does nothing. Still, this is a scary near-miss on a
security problem, so let's make sure we explicitly mark it as unsafe and
reject it from within the stream.

We do allow it if --allow-unsafe-features was provided on the command
line, which is obviously kind of silly (it is either forbidden, or by
definition a noop). But implementing it just like the other options
keeps the code simple.

Signed-off-by: Jeff King <peff@peff.net>
---
I sent this a while ago to the security list as part of a series, but
the rest of the series was superseded by patches that are now public
(e.g., 2b50a97225c). I don't think this is urgent, but it seems like it
makes the code less likely to surprise somebody.

 builtin/fast-import.c  | 1 +
 t/t9300-fast-import.sh | 6 ++++++
 2 files changed, 7 insertions(+)

diff --git a/builtin/fast-import.c b/builtin/fast-import.c
index ab5d2a2344..b0bfb529a7 100644
--- a/builtin/fast-import.c
+++ b/builtin/fast-import.c
@@ -3888,6 +3888,7 @@ static int parse_one_option(struct fast_import_state *state, const char *option)
 	} else if (!strcmp(option, "stats")) {
 		show_stats = 1;
 	} else if (!strcmp(option, "allow-unsafe-features")) {
+		check_unsafe_option(state, "allow-unsafe-features");
 		; /* already handled during early option parsing */
 	} else {
 		return 0;
diff --git a/t/t9300-fast-import.sh b/t/t9300-fast-import.sh
index 15f511fb6b..26f9b052d1 100755
--- a/t/t9300-fast-import.sh
+++ b/t/t9300-fast-import.sh
@@ -4087,4 +4087,10 @@ test_expect_success 'Y: rewrite submodules via stdin' '
 	)
 '
 
+test_expect_success 'forbid allow-unsafe-features from input stream' '
+	echo "option git allow-unsafe-features" >input &&
+	test_must_fail git fast-import <input 2>err &&
+	test_grep "forbidden in input" err
+'
+
 test_done
-- 
2.98.0.rc1.288.gb14c822904
