Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=202.12.124.148
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797983524;
	b=xXfVMGg57mHAUBeaMyFF56GAYB24Zh2l0hZSjVB0jcJTDf5EpFekohsRqM7geP2NbUnB
	 /HIuyPUosG8scw6R6RAmgNw+zX2OcRjZxseukNtSa86OwWZEaCnTKsqLz7XfcITfqaWPJ
	 +ji5pHQ6yvQstH81BpOqlwFHmiyxHsy/rZx9fvQPzG7cT8ox6H84q7AGw4T4s+j9u2gCz
	 wfvbV9nR1Gj079o4gIC992E2HWmyTfyFDZVql7Ql+Ci7WRz1fYsJmU29wtRny6roduKb3
	 eelD1IyZzJUt7BpXsGI8V08688uc9M52HZP5OObct6TfIp1XOCRod4OR7ZzP0DeGYCw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797983524;
	h=DMARC-Filter:Received:Received:DKIM-Signature:DKIM-Signature:
	 X-DKIM2-Info:DKIM2-Signature:X-DKIM2-Info:Message-Instance:
	 X-ME-Sender:X-ME-Received:X-ME-Proxy-Cause:X-ME-Proxy:Feedback-ID:
	 Received:From:To:Cc:Subject:In-Reply-To:References:Date:Message-ID:
	 User-Agent:MIME-Version:Content-Type;
	bh=llI8fv5PgkdRDc2h4es6k5wqz1gl/IYqe7MojXhWU+E=;
	b=qWWxP/GUSi6nRKuJ+u/btpwCSQH4MUjrv7cL1er4J64jtRh0hB8K/ZFhBCsZPs4y7d/k
	 FtKPHbj7naEq4167z9q1N+ytEF6gqhdEFcSNB3CJMFf8hZIzOt9m1NwJEhKGKSOOwoWzw
	 JveuLY9U6DRPgV/2/eYOBj2lPjfL3C2jvx86ioPDW9i9SCD2mD0W8AYH2t5XmggrJAvBv
	 eHHyo9BHtkbapWJX6JswU4aLlczrrpk4ruF6iCgW/HRcFAG0+KQzgWtR8EtUkK3ZbQdq1
	 z1ViOZ2UsVQ0L9XfY16PD6JTCvM14I3R6IA63VVa2qPUPVyOgyBaRhkJFI9aJ4ft7VQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=pobox.com;
	spf=pass smtp.mailfrom=pobox.com;
	dkim=pass header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nB2VBFg4;
	dkim=pass header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XJgcp1F4;
	arc=none smtp.remote-ip=202.12.124.148
Received: from fout-b5-smtp.messagingengine.com (fout-b5-smtp.messagingengine.com [202.12.124.148])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1))
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 3891C606A31A
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 23:52:03 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 3891C606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=pobox.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=pobox.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=pobox.com header.i=@pobox.com header.a=rsa-sha256 header.s=fm3 header.b=nB2VBFg4;
	dkim=pass (2048-bit key, unprotected) header.d=messagingengine.com header.i=@messagingengine.com header.a=rsa-sha256 header.s=fm1 header.b=XJgcp1F4
Received: from phl-compute-06.internal (phl-compute-06.internal [10.202.2.46])
	by mailfout.stl.internal (Postfix) with ESMTP id 27D4F1D00225
	for <git@vger.kernel.org>; Tue, 22 Dec 2026 18:52:03 -0500 (EST)
Received: from phl-frontend-02 ([10.202.2.161])
  by phl-compute-06.internal (MEProxy); Tue, 22 Dec 2026 18:52:03 -0500
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=pobox.com; h=cc
	:cc:content-type:content-type:date:date:from:from:in-reply-to
	:in-reply-to:message-id:mime-version:references:reply-to:subject
	:subject:to:to; s=fm3; t=1797983522; x=1798069922; bh=llI8fv5Pgk
	dRDc2h4es6k5wqz1gl/IYqe7MojXhWU+E=; b=nB2VBFg47V85l/usjMTW504Y8M
	nLGRP8qMNguGWbAXdOHv7IMVEGaEvcvD/ObDPa9rt79qstgcjbaUSc/UpSxARWS3
	p3d0NbUUh55HngeYHa5lBb9fD7h83NAxiZbShGErjPFWHxt2nv7eHiC4NYdIdcKW
	JYwVXWjhiQut4B29eR+b7doYuC0PcsryL3kZR2bS3doxJFkpkFo8jTSW9Cjwz7+Z
	ROi2DVnxW3plVDBeudSYmHLvrIRre1D04pkzBZtQ+m1OKOPuriCTuSrsApLqeFds
	ozU4LDyHgewZtvKH8PzK5+ZDRXZQuElkKJgsDodA08Qsv8pHTHtjNVCRn3PA==
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=
	messagingengine.com; h=cc:cc:content-type:content-type:date:date
	:feedback-id:feedback-id:from:from:in-reply-to:in-reply-to
	:message-id:mime-version:references:reply-to:subject:subject:to
	:to:x-me-proxy:x-me-sender:x-me-sender:x-sasl-enc; s=fm1; t=
	1797983522; x=1798069922; bh=llI8fv5PgkdRDc2h4es6k5wqz1gl/IYqe7M
	ojXhWU+E=; b=XJgcp1F4bugVTG0vPKWdv5o+eQ/opAg37pW87P89oO9Uo1o9dhK
	vzVM0RH+3L21qLEN/EyQzmBzOTOlVoFKjfXwyDcsfHmY96J7cn7k58tnRjeyZqtx
	RhnPQfaCCXYIW2NHvJHqZuLx8QejO5e0bFWv+QOVMDe4TAFiZ7dYag6tbV1wPksJ
	3tfYNai0mT60VPxIGBwiLl1fO65wZ1stl0bk+fHNvGtUUyOi5fDsSLltMty5Gq8Y
	JvlatqINeoDVjqVg0ze98zBtPXcqhCAKC/iN+YEZKNSKl4FBPHYygNrfSSx0sdyH
	dUqosTvfTRtWNUC14K8bt69mjV3kvt6F5oA==
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=sign d=pobox.com a=rsa-sha256;
DKIM2-Signature: i=1; m=1; t=1797983522; d=pobox.com;
	mf=PGdpdHN0ZXJAcG9ib3guY29tPg==;
	rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
	s=fm3:rsa-sha256:YXO1b3WmTBiXVibF8o4KHC3kcLscIPJ69KOg6csYI+KjFFK
	LMvTnElMMxUz0RXNJ8kAQZbz7VjZMqmlbvZ6035tygUnYEV2e1yJ8dxZvhXgZmot
	YsXjjcNCXQKLjvz0VzHYqvyoOD+/U5lZaZs6yA/4sG/IgjszplEskRfYsqnAV+ah
	zhYTZ4AMPp+2s0Y0LqP02mL+RM675ALtzcf0ZA9Jpuk0uThitVKu4RVQyW0vjITv
	pJCqilzXsuHrwvnLMJiUOlZYWzM9edn0S1hsnJlt/2mRT6GpKoL8DCQI639ZEffg
	T1T47JJxVehWLr72uaGn1lU5aCJJS4z9V5Jny3A==;
X-DKIM2-Info: draft=ietf-dkim-dkim2-spec-09;
	repo=github.com/dkim2wg/interop; date=2026-11-03; sw=lmtpprox;
	action=mi-m=1; hc=12;
	hn=cc,content-type,date,feedback-id,from,in-reply-to,message-id,
	mime-version,references,subject,to,user-agent;
Message-Instance: m=1; h=sha256:KeII9+ccO3SQ1Wf67PZ9oCpIKspMyB/t/T+///CtL8g=:Dgnpx+waLvS94JMkLMp+2yBxDzZZuIMsgJAq6DYnsc0=;
X-ME-Sender: <xms:Ig0rayB5NwhwwLHYNl5xZsjY1brRogd6eTl5_F5nIS8CIMRu_j2T7A>
    <xme:Ig0raz9Kw3GPz8N7JoAzdlJqlW-PutpIY0epszBZIRAPlfIzlNvdhTkEG5jbuS3fT
    2FPWItgP0FlqiQFk_QKck4u5Pb3PqGaGkW2X5hYSJPdEPgIiCrltxQ>
X-ME-Received: <xmr:Ig0ray8_bS1djoK-KYzSMnxhDFgkBZwZU7V-XltgdgpsKZRFVDGfqY1DDPil65_WAghkBJ1rDQossY-lDKNKMnu7yn0fzFUvtg>
X-ME-Proxy-Cause: dmFkZTGV7SzWBjJ01uopKm9fM+QwA9yIrb0GPZ/o42BqPmy1mwkha5fsT+XAY1WE8N50Rx
    GKeIEOnPxU9f27cAaUOrvQ+pdP3c6ngOrni5Wia9MA7tpG/eQ3zjHCIIqOlasccr2OU/CM
    5AzL3zI/aIS1gt9qmdFNn7F4GAXfuqzydipaTSxPV7JeF38R7UuxpzPeUed1T+sZiJsojX
    E8007s7aTjwctYHnO8rl3g2oxAsp7tmpdLmHAW3kOb/y/9H6zJY7TpO5cLxCBjXK6ZGaH7
    Cd1zk4OYKEV7np9gdAqKK9D24XDbAxk5g+KoAfNfkPeu8glNp7ge0cIEm4Qqz9c7POHxBY
    GqAynzENtJoFkqRpHVyGUg1xpG9YWntR//m47dymv2Vj8jcu08IyYL2dkAk/w+nTK6+ef0
    YXofICTEzV0yz/59qIa06Kddorpd7VS4L/7/4MFzuIG1R/jxVJ6E3Y84waN0EV2s/+wToG
    yI0LQDWdV93k3CgI1+TSieNRZkY5w+zWHUsikDAs5XnhbqijWUQJCorpi3nCzyhL8WTRy6
    CJBWQ84XI//aMJkcr3sByLUbL+V8MQ9E0YVljpVR982NegLVOj0SnL+8MclRSvXahHmdsP
    LDZDzMZafqXxa5lOyCy0w9AvSRMYaRzA/9CPXt3iZ11pLjNj+QCPs7b2j9zQ
X-ME-Proxy: <xmx:Ig0ra6ekZmjFI_L85nNz5dDEvBineWP9SyPyzX6kyEbeRfQMYLL45w>
    <xmx:Ig0ra7Gg97HVn2o1f98EwjYyAEWFjmAG6_-vvO3-GG7G4E4h-62ARQ>
    <xmx:Ig0ra4fyi-yGfjV7iksDW3rTze5GBJ_mE8cf-yon-ZFYdbmcZWUkXQ>
    <xmx:Ig0ra1GXwochfiMp0of7EGOIsxc9igGBPZj5iDTMAUNJYr5v__Fj9w>
    <xmx:Ig0ra3nk55jXUELFEuYhpAKFAzMSWR7Iy4kF1_rlNuflI4vVlR4cx1Qp>
Feedback-ID: if26b431b:Fastmail
Received: by mail.messagingengine.com (Postfix) with ESMTPA; Tue,
 22 Dec 2026 18:52:02 -0500 (EST)
From: Junio C Hamano <gitster@pobox.com>
To: Christian Sagstetter <christian.sagstetter@gmail.com>
Cc: git@vger.kernel.org
Subject: Re: [PATCH RESEND v2 1/2] ls-files: use the advice API for
 --error-unmatch
In-Reply-To: <CAFsHQ-aCKKgwamS4mUhAf29syWXS79VU7HGj8ppy5FZ+uqSYCQ@mail.gmail.com>
	(Christian Sagstetter's message of "Wed, 16 Dec 2026 22:37:04 -0800")
References: <CAFsHQ-aCKKgwamS4mUhAf29syWXS79VU7HGj8ppy5FZ+uqSYCQ@mail.gmail.com>
Date: Wed, 23 Dec 2026 08:52:01 +0900
Message-ID: <xmqqzetwrhzy.fsf@gitster.g>
User-Agent: Gnus/5.13 (Gnus v5.13)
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

Christian Sagstetter <christian.sagstetter@gmail.com> writes:

> My mailer wrapped long lines in v2. This is the same series with
> the diffs sent as inline text/x-patch parts.

This is unreviewable, though.  Your v1 patches did not have such an
issue.  Did anything change?

--- >8 ---
From: Christian Sagstetter <christian.sagstetter@gmail.com>
Date: Wed, 16 Dec 2026 22:37:04 -0800
Subject: [PATCH 1/2] ls-files: use the advice API for --error-unmatch

When a pathspec fails to match, "git ls-files --error-unmatch" prints
a hint directly to stderr, even with "git --no-advice".

Use advice_enabled() and advise() to give the hint the usual prefix
and let callers turn it off with advice.lsFilesErrorUnmatch or the
global advice controls. Keep the error and exit status unchanged.

Signed-off-by: Christian Sagstetter <christian.sagstetter@gmail.com>
Signed-off-by: Junio C Hamano <gitster@pobox.com>
---
 Documentation/config/advice.adoc  | 3 +++
 advice.c                          | 1 +
 advice.h                          | 1 +
 builtin/ls-files.c                | 4 +++-
 t/t3005-ls-files-relative.sh      | 4 ++--
 t/t3020-ls-files-error-unmatch.sh | 9 +++++++++
 6 files changed, 19 insertions(+), 3 deletions(-)

diff --git a/Documentation/config/advice.adoc b/Documentation/config/advice.adoc
index 81f80a9274..da6e19a9d1 100644
--- a/Documentation/config/advice.adoc
+++ b/Documentation/config/advice.adoc
@@ -66,6 +66,9 @@ all advice messages.
 		Shown when the user's information is guessed from the
 		system username and domain name, to tell the user how to
 		set their identity configuration.
+	lsFilesErrorUnmatch::
+		Shown when a pathspec given to `git ls-files --error-unmatch`
+		does not match any of the selected files.
 	mergeConflict::
 		Shown when various commands stop because of conflicts.
 	nestedTag::
diff --git a/advice.c b/advice.c
index 63bf8b0c5f..271bec7b71 100644
--- a/advice.c
+++ b/advice.c
@@ -60,6 +60,7 @@ static struct {
 	[ADVICE_GRAFT_FILE_DEPRECATED]			= { "graftFileDeprecated" },
 	[ADVICE_IGNORED_HOOK]				= { "ignoredHook" },
 	[ADVICE_IMPLICIT_IDENTITY]			= { "implicitIdentity" },
+	[ADVICE_LS_FILES_ERROR_UNMATCH]			= { "lsFilesErrorUnmatch" },
 	[ADVICE_MERGE_CONFLICT]				= { "mergeConflict" },
 	[ADVICE_NESTED_TAG]				= { "nestedTag" },
 	[ADVICE_OBJECT_NAME_WARNING]			= { "objectNameWarning" },
diff --git a/advice.h b/advice.h
index 66f6cd6a77..7932be1832 100644
--- a/advice.h
+++ b/advice.h
@@ -27,6 +27,7 @@ enum advice_type {
 	ADVICE_GRAFT_FILE_DEPRECATED,
 	ADVICE_IGNORED_HOOK,
 	ADVICE_IMPLICIT_IDENTITY,
+	ADVICE_LS_FILES_ERROR_UNMATCH,
 	ADVICE_MERGE_CONFLICT,
 	ADVICE_NESTED_TAG,
 	ADVICE_OBJECT_NAME_WARNING,
diff --git a/builtin/ls-files.c b/builtin/ls-files.c
index b044520f9e..1732a8a2a3 100644
--- a/builtin/ls-files.c
+++ b/builtin/ls-files.c
@@ -9,6 +9,7 @@
 #define DISABLE_SIGN_COMPARE_WARNINGS
 
 #include "builtin.h"
+#include "advice.h"
 #include "config.h"
 #include "convert.h"
 #include "environment.h"
@@ -780,7 +781,8 @@ int cmd_ls_files(int argc,
 		show_ru_info(repo, repo->index);
 
 	if (ps_matched && report_path_error(ps_matched, &pathspec)) {
-		fprintf(stderr, "Did you forget to 'git add'?\n");
+		if (advice_enabled(ADVICE_LS_FILES_ERROR_UNMATCH))
+			advise(_("Did you forget to 'git add'?"));
 		ret = 1;
 	}
 
diff --git a/t/t3005-ls-files-relative.sh b/t/t3005-ls-files-relative.sh
index db13aabf62..77b91c330b 100755
--- a/t/t3005-ls-files-relative.sh
+++ b/t/t3005-ls-files-relative.sh
@@ -39,7 +39,7 @@ test_expect_success 'ls-files -c' '
 	(
 		cd top/sub &&
 		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../y* >expect.err &&
-		echo "Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../x* >expect.out &&
 		test_must_fail git ls-files -c --error-unmatch ../[xy]* >actual.out 2>actual.err &&
 		test_cmp expect.out actual.out &&
@@ -51,7 +51,7 @@ test_expect_success 'ls-files -o' '
 	(
 		cd top/sub &&
 		printf "error: pathspec $SQ%s$SQ did not match any file(s) known to git\n" ../x* >expect.err &&
-		echo "Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
+		echo "hint: Did you forget to ${SQ}git add${SQ}?" >>expect.err &&
 		ls ../y* >expect.out &&
 		test_must_fail git ls-files -o --error-unmatch ../[xy]* >actual.out 2>actual.err &&
 		test_cmp expect.out actual.out &&
diff --git a/t/t3020-ls-files-error-unmatch.sh b/t/t3020-ls-files-error-unmatch.sh
index ac82c9cee8..2649f50472 100755
--- a/t/t3020-ls-files-error-unmatch.sh
+++ b/t/t3020-ls-files-error-unmatch.sh
@@ -26,4 +26,13 @@ test_expect_success 'git ls-files --error-unmatch should succeed with matched pa
 	git ls-files --error-unmatch foo bar
 '
 
+test_expect_success 'disabling advice leaves the pathspec error intact' '
+	echo "error: pathspec ${SQ}missing${SQ} did not match any file(s) known to git" >expect &&
+	test_expect_code 1 git --no-advice ls-files --error-unmatch missing 2>err &&
+	test_cmp expect err &&
+	test_expect_code 1 git -c advice.lsFilesErrorUnmatch=false \
+		ls-files --error-unmatch missing 2>err &&
+	test_cmp expect err
+'
+
 test_done
-- 
2.98.0-192-g36e7990ca5

