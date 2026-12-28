Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.152
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798489347;
	b=5gcsCg4wPqVtOJvLVROqLX1g5qQet+U82BgNF/LJR0A2uQCSxtIyYtpiuCVfWGc7HHIx
	 l63jki5c9YQqimfuh7e7UJw4j8OOFB1Bg76P3Tz1Dj3/KzA3CFq9CpB5v3H1EBV6KR7F4
	 0muyq4to4UC7XQdbfa8dJrS7rQ13EbCUIqiv8jiz1xZveuhLtSdCUzU0iWZ66sy0hNB+W
	 CTEc/+YflUO7O/X1hTUJNVeqAM8kVE5cuOEkBK9PxS7MvzFhtwDknDiXg21keQuaWVCU5
	 EsVHGLNDEd9053UF+Z510/obRCleNHyNcwcCjfs6GyASg/mlvejwSdO9RMYdjrL8mgQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798489347;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:Received:X-Mailer:
	 MIME-Version:Date:From:To:Message-Id:Subject:Content-Type:
	 Content-Transfer-Encoding;
	bh=uOhBAZh2tXpjrzJLkmMd33ZYrSA9IluSTzGveBNyR2I=;
	b=MHM0M//w41HtdKJd/MewkbhwDSd8TVk46qJoI8xUl6wX4GAuj0QdTLwXF30+n9iH2ha5
	 w9g0XXwN30KHbIG3IuTnTAY99F6OVia3iShIf47c06aIliulknuSSc0AvUke4HKLNC6zp
	 YpapGTOg9wz0IPA3McoWTFb/M5HgjMspwDSpYF22qSUhAng8gOV4iDz8MiS+pXzkXYOAd
	 Ly9OpxKtXkgJ7ri4J5pp/caXtBCIH6l8pEJmKCRPsVAVsvblpDU+hz8EKBjBSAHOisobQ
	 Rh9/cm2LINN2kTSkBqUNWDBKa8KACo+yF80lmsEPhA5i3ZT+f/NEejqXWyUfEsZj6Ow==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=wolfgangfaust.com;
	spf=pass smtp.mailfrom=wolfgangfaust.com;
	dkim=pass header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Rw7zBWLh;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v32R7y5K;
	arc=none smtp.remote-ip=202.12.124.152
Received: from fhigh-b1-smtp.messagingengine.com (fhigh-b1-smtp.messagingengine.com [202.12.124.152])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id C2EBA606A31F
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 20:22:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org C2EBA606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=wolfgangfaust.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=wolfgangfaust.com header.i=@wolfgangfaust.com header.a=rsa-sha256 header.s=fm1 header.b=Rw7zBWLh;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=v32R7y5K
Received: from stl-compute-03.internal (stl-compute-03.internal [10.204.2.63])
	by mailfhigh.stl.internal (Postfix) with ESMTP id F3C587A00DA
	for <git@vger.kernel.org>; Mon, 28 Dec 2026 15:22:25 -0500 (EST)
Received: from stl-imap-03 ([10.204.2.94])
  by stl-compute-03.internal (MEProxy); Mon, 28 Dec 2026 15:22:25 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	wolfgangfaust.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:from:from:in-reply-to:message-id
	:mime-version:reply-to:subject:subject:to:to; s=fm1; t=
	1798489345; x=1798575745; bh=uOhBAZh2tXpjrzJLkmMd33ZYrSA9IluSTzG
	veBNyR2I=; b=Rw7zBWLhEkdtDv7xDDS+85g1c/cs2YaQ7V9p7uYYH3Gn0o3VRuh
	KPgxCJhZ2DvBfwb30sryzk9AMs+S4c1sNKc7wOcy/MbDwvQphMCoThrzxzyRS9sQ
	U2f8ZTo9XA1raPq11qFZH59blnQHpk/YC2jmZC0/DEUD+QRK17KeHa5UHGYs1SxT
	r2xqncWpJsWQiSwkoR0CZOy2zlWJRx/N2t/Q8OzZD7sokQaORL/VE8fC3EpEwcFO
	mYR3+WtYTowrW3+Og4m0sSi+wQMumcvOwwqHwTKKz7Qon+NVvVfdv9zyR0Xe+eLK
	gL7BTCkmxgx3+bsLAJ20Z8eVtYg0FUPiUkg==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:content-transfer-encoding:content-type
	:content-type:date:date:feedback-id:feedback-id:from:from
	:in-reply-to:message-id:mime-version:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1798489345; x=1798575745; bh=uOhBAZh2tXpjrzJLkmMd33ZYrSA9IluSTzG
	veBNyR2I=; b=v32R7y5KygXBXgLNMDxj/GClS0bkA+15cnkGc4NOPb5VEkGmvF1
	mEw1c2H11mZREuq6xWRdiErCnY1wb0o3irz9WxtjwOsE8twDqeYA1yTVTv8bST3w
	G8+zQWq2YOHFfTOTeqFXt4JOE6APDekXCZnH6B6tyR1YVxfY6UFfm93OFdcrpEAP
	dr3dt3GikSdMKTJ3QA6tKPnBp/ZEhX/a4FMLjFGM2TH+4nMhhbq5aNX6RLyQgie3
	52TYRVI1xDE7Z301tVxyh2oatDHcXEk3DSUNRzS3aCIKOwxY8mGJsuk6e4HPCXRC
	oDMgf8T/SpuMaGs7NIaevHfS9HNIriUTGug==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=wolfgangfaust.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1798489345; d=wolfgangfaust.com;
	mf=PGNvbnRyaWItZ2l0QHdvbGZnYW5nZmF1c3QuY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm1:rsa-sha256:ZfrbXNDP+cmci3SL/l+3aWlS1WLZMjth82ki2xDcLUXkwoN
	0uQE2mEkd2cMvkF59OYg5pBVgXUl4yxFrj2dCuQhaUUX2YvNXoPTYxudjmNJ0Zoi
	Oz34rssgbLyrCWTTwYhVi5CpUwXZdbATjstVjGANA/+pwR9ashdgn7LujpyJEXFn
	XeEWBjvEM2iDMY7uGuTfUdslYueVcv8/q7MSWrE1L7PAOf0pqwXhPpVUR8Y22+ED
	1grcIOf7iJu5R76enuGAV9HyUIIE7Qs64aoIIT7NWM3EbmCd+PFQpbKz8h0as4lO
	JWKYl6JVYDICEvXPi8dmUuWdK3fdJ8FkYOaXuIQ==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=9;
	hn=content-transfer-encoding,content-type,date,feedback-id,from,
	message-id,mime-version,subject,to;
Message-Instance: m=1; h=sha256:bxlOqn7qtpXdKYq5GG3GLT4TaJ66KPG6+g/P8Y67/c0=:uTi/PdPYU47cdXv3SpiHOvOcIr6cnP5ZuM6B7/ZS/mQ=;
X-ME-Sender: <xms:AcUya5dYTMeUbdrpFmBvKwEgw4k4stppBdHj1q6nryEKSLxzIE94yw>
    <xme:AcUyayA23OvpnAP9W8boUFGh82zHcFI9CTWqtHK4HhSZp-tmrarBS0NUYOa2hVzjs
    Gkz3_JOknkmntnqxTpAT89bKJg5czdAK0rW225_58d-9SsyhhVLOCNb>
X-ME-Proxy-Cause: dmFkZTFfF4MknB/DRKr10VbF1Qu1tQ4tSdkB/pQysOHc/g4k7qAgi0Nc7d9chXHTor+Y4a
    W047q3tesaGUCYLTvvIFfprWDiihSsdYnJZWbMPYH/NH0aCiTJHNOOjzEVnxEC9Lddrk0n
    s/ABC6X8zMm1b2rFp60bI9G9qdQ7mqH0QklME7OFLNT55G+YNrdvqHWdD4d9mdhUhNzmje
    z+SvfbSFZOG76hPx3tX1Io/invuzE2JJ9Z9/LAzMobhbNnxD2m8WnaHRo9KEycaaa/FTeZ
    djfCIL+luyBUT0N3q8ZkZbYPKS/Q8SVEO+SduRKbGE7amW2dnArj/0cJrEzvV/umnpCxGz
    FCD4tbSwEUW2bNDeqckPdTVypTo4UNZ9AdowC9HdWOuPrio07F0/u4Ca19aFdWdVlyMb12
    QZYGQ48dJx76ewmGxsy6M/IYSIA11bd+6mlNVX3sL5tZ2KwuQ26OnWlK9lfOyIuJcSpQtW
    wKyRoGa9/IaTSFA7CaHQqKgPJ6hAVt9YIVSnmGw4HM3+KZtlDTgJFT+AFm8Ip3ycCTKZPz
    QsiYmgwuJ3s4v28AmgPilNPMQdGOwInYuvsBJ+KH9MUfa9xybA7rMjzcW0wXXBtb5DAHYK
    Y9e9KtN8ZcA0snd+MGVOHRepUwI50wqkwzhycwT6/wFMNwjXo0IFWtdpnEng
X-ME-Proxy: <xmx:AcUya6NLuAwXNtuH_Q15WmQ7xyrrZn5mkBmbd7vTY4Q3L6EYKK8j2w>
    <xmx:AcUya44nJnv7lmliHkBpVUk7l5aL8CouqQrQ0xOvfwueDYFuVZE5KA>
    <xmx:AcUya-Jg1fIppcx8NrLAd-YPjO7MUDAbZZmNWNuL6bVVYw1DEjaEsQ>
    <xmx:AcUyayc56CeR0-q-2dyerkcaQv58hcAJy-Bl_TQLDLxiBnKrl8EmDg>
    <xmx:AcUya4j8yw9PqW9FKlhHHlWqnRWfqbNjoo-m5JGbkwttPy3-YR2Aydt2>
Feedback-ID: ifd814412:Fastmail
Received: by mailuser.stl.internal (Postfix, from userid 501)
	id 6AB9E1FC0092; Mon, 28 Dec 2026 15:22:25 -0500 (EST)
X-Mailer: MessagingEngine.com Webmail Interface
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Date: Mon, 28 Dec 2026 12:22:02 -0800
From: "Wolfgang Faust" <contrib-git@wolfgangfaust.com>
To: git@vger.kernel.org
Message-Id: <52be380e-a8a6-44bd-864a-f351afbe3bec@slotsi03m44>
Subject: [PATCH] rebase: fail when the initial state cannot be written
Content-Type: text/plain
Content-Transfer-Encoding: 7bit

When the rebase merge backend cannot create its state directory,
init_basic_state() reports an error but the command still exits 0. The
cause is that do_interactive_rebase() initialises "ret" to -1, but then
stores sequencer_make_script()'s result in it. Once that call succeeds,
"ret" is 0, so the "goto cleanup" after a later failure returns success.

This was introduced by ade14bffd7 (rebase: write script before
initializing state, 2025-06-10), which moved init_basic_state() from before
the call to sequencer_make_script() to after it. sequencer_make_script()
isn't involved in the diff at all; but its result, stored in "ret", is now
allowed to fall through because the complete_action call has moved and no
longer immediately overwrites the success value.

Stop storing that result in "ret" (it seems to be either 0 or -1, so we
don't need to preserve it) so that later code works as intended.

Signed-off-by: Wolfgang Faust <contrib-git@wolfgangfaust.com>
---
This fix is trivial, but points to a broader weakness with this
error-handling pattern: reusing the return value variable for
intermediate values makes each section of the function look correct on
its own, but introduces a subtle interdependency such that a failure
branch may report the wrong value if it happened to be set by some
previous code.

The commit that introduced this bug is a good illustration: in its
diff, the assignment to "ret" is an unchanged context line, and the
init_basic_state() check is moved verbatim, so nothing visible in the
patch is wrong; even knowing what the bug is, it is still hard to spot.
This also isn't the only instance of this kind of problem; for example,
d10543ce94 (object-file: return error on index-pack abnormal exit,
2026-11-03) fixes exactly the same kind of bug in index-pack, and
5a563d4ad1 (ref_transaction_commit(): correctly report close_ref()
failure, 2016-04-25) a related one where the variable started out as
success.

The simplest way to prevent this seems to be a rule:

    When a function uses a cleanup label to release resources, the
    variable used to hold the return value must hold the right status
    on every path that reaches that label. To ensure this, prefer
    initializing it to a failure value and setting it only once the
    function has succeeded or failed. Do not use it for anything else;
    otherwise a later failure that jumps to the label without setting
    the return value may return a value left over from earlier code.

Many functions already follow this rule, from simple ones such as
reset_index() in builtin/reset.c to longer ones such as read_patches()
in range-diff.c (which jumps to its cleanup label from inside nested
loops and still assigns "ret" only once, just before the label).

Should something like this be added to CodingGuidelines, or possibly
even be made into some kind of linter rule?
---
 builtin/rebase.c               | 5 ++---
 t/t3438-rebase-broken-files.sh | 9 +++++++++
 2 files changed, 11 insertions(+), 3 deletions(-)

diff --git a/builtin/rebase.c b/builtin/rebase.c
index 10a306310c..2013dbda39 100644
--- a/builtin/rebase.c
+++ b/builtin/rebase.c
@@ -305,9 +305,8 @@ static int do_interactive_rebase(struct rebase_options *opts, unsigned flags)
 		strvec_pushf(&make_script_args, "^%s",
 			     oid_to_hex(&opts->restrict_revision->object.oid));
 
-	ret = sequencer_make_script(the_repository, &todo_list.buf,
-				    &make_script_args, flags);
-	if (ret) {
+	if (sequencer_make_script(the_repository, &todo_list.buf,
+				  &make_script_args, flags)) {
 		error(_("could not generate todo list"));
 		goto cleanup;
 	}
diff --git a/t/t3438-rebase-broken-files.sh b/t/t3438-rebase-broken-files.sh
index 78d42f4c79..4f34ff5ac2 100755
--- a/t/t3438-rebase-broken-files.sh
+++ b/t/t3438-rebase-broken-files.sh
@@ -57,6 +57,15 @@ test_expect_success 'unknown key in author-script' '
 	check_resolve_fails
 '
 
+test_expect_success 'failure to create the state directory is reported' '
+	test_when_finished "rm -f .git/rebase-merge" &&
+	git checkout -B tmp branch2 &&
+	>.git/rebase-merge &&
+	test_must_fail git rebase --merge branch1 2>err &&
+	test_grep "could not create temporary" err &&
+	test_cmp_rev branch2 HEAD
+'
+
 test_expect_success POSIXPERM,SANITY 'unwritable rebased-patches does not leak' '
 	>.git/rebased-patches &&
 	chmod a-w .git/rebased-patches &&

base-commit: 03b41523c576f26ad34085378717a0c1b287470f
-- 
2.43.0

