Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=209.85.128.53
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1798751102;
	b=mx0JKT0dpv1DefXxcsJci7pXm+IqiNjAbfukuhEQp07zpU7RGIJW3+0+KoRGVgUxzWBW
	 d7hf6EoXb3QG3D+7oeLg3NndiywK3/MV+7+574bHoaAdWBAr+/029NBTlFe/BJ20F4jPY
	 sTZaS4WPeN+B2dqgMt3NwFbF0+KT8THvBYxzAPXybGakLXJD/X3LchFYJq0wMFLZPfIWi
	 4QbDTdc3n6XfuSAkbQ6xBKF78D7/eq7gdm4HA7XolGFZqD02hmhv/epx5cjap+s0iE12H
	 nNmBJqpkXhGfrWElvs7Qc6eoX2Xs7Fh2k5yNa/KzeG3LfyJ1Gk4Ecrf9xOYEEHVQSFA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1798751102;
	h=DMARC-Filter:Received:DKIM-Signature:X-Google-DKIM-Signature:
	 X-Gm-Message-State:X-Gm-Gg:X-Received:Received:From:To:Cc:Subject:
	 Date:Message-ID:X-Mailer:MIME-Version:Content-Transfer-Encoding;
	bh=OydAycWKg21N+yV0pjx2AxTw3y48EVhLdnPgMuVcT40=;
	b=O/N11g0w4ACs6IwX3G51Hf6s4uqWDROr+cAgEY5bdj553V1RWjV+bv0+ldNGyfO1ehhh
	 EAZNcejEkA9N3iBo9wwpnnr+Ogk0Zet66j/lILgY4Qy3aStsQneRhRhVdBVDthaLq5Tm4
	 1hewJdjVKUIcS2Mf8IuNY7wIqA/QG7cr/4B+itJ9eaNHUdvgPdfsZVcR+5w2EZstzBmgm
	 w/ph1Rcxuc6dMd/tJ+CkKQWRjLR8nsXeoqRo6HBxgJ1uLLGuD3FF/1dGinr6E6LF4UZTi
	 7nbaJNzgX+icHuQMryfKfQR8xoF8Fe7Rhz4HzLQgdq3bkbIaEnU+UVMvhWAh14BFXbg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmail.com;
	spf=pass smtp.mailfrom=gmail.com;
	dkim=pass header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b="KDB7/Y8L";
	arc=none smtp.remote-ip=209.85.128.53
Received: from mail-wm1-f53.google.com (mail-wm1-f53.google.com [209.85.128.53])
	(using TLSv1.3 with cipher TLS_AES_128_GCM_SHA256 (128/128 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 710AD606A31F
	for <git@vger.kernel.org>; Thu, 31 Dec 2026 21:05:02 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 710AD606A31F
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=gmail.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmail.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmail.com header.i=@gmail.com header.a=rsa-sha256 header.s=20260707 header.b=KDB7/Y8L
Received: by mail-wm1-f53.google.com with SMTP id 5b1f17b1804b1-4bf3a271d7aso32298505e9.3
        for <git@vger.kernel.org>; Thu, 31 Dec 2026 13:05:02 -0800 (PST)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=gmail.com; s=20260707; t=1798751101; x=1799355901; darn=vger.kernel.org;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:from:to:cc:subject:date:message-id:reply-to:content-type;
        bh=OydAycWKg21N+yV0pjx2AxTw3y48EVhLdnPgMuVcT40=;
        b=KDB7/Y8LbINyQhipUEW9t3P8bjGregoIwLFLjDSRJpdWJ072D3EyTgRo0aa/+gxUZV
         Gz4sfEv7iLTq+gaWmRnmRKsnVwT/+QSwEX3Rccj0S3/A2eSERRC1d9mNszbN2xCEXWuR
         x3hHMHxwpeXXFapQY4IL1msViwYmYses3l+RxYA2swBewV/ZFCFS1TMLzoQhYQ3xp7pq
         e4vkFhmkPAowuGOXbsYJRi14OYPD04L8OHInRhurVBU5y+kuo2StP39cY/zPlJPHyiCx
         XtX67EhKUcYW2TqEdQ5GdMUw4jZflfJ7AQDis3zjvI8g7hJrMw7IaEskWAqbdCTISID6
         r/oA==
X-Google-DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed;
        d=1e100.net; s=20260707; t=1798751101; x=1799355901;
        h=content-transfer-encoding:mime-version:message-id:date:subject:cc
         :to:from:x-gm-gg:x-gm-message-state:from:to:cc:subject:date
         :message-id:reply-to:content-type;
        bh=OydAycWKg21N+yV0pjx2AxTw3y48EVhLdnPgMuVcT40=;
        b=an/4gxpuzDwZCIke6UWBRHawIdORW4TIkvvgByHJIx42NmILuBz6SWKH/qq04f+/66
         ksTNCA68ISxNAFnCUhV/w5G7NM3v8i0KBjNqGk8rj7Suk69SFhO1Z1iTEkkDR+Pl4FBQ
         nJ9X0/53q52tXx/MgtTxZyqZO3dHm1t8dKud2c4oKMoqTu+0qsRQFwCp4cW0Y/2JlYtd
         tswNH1miFfvtuW+jETz+36/IEj7jFW2mY660KKJgrUpSLUy76dq7Nkb9lOzCnAUnh1WP
         HXqg7WbsAOkhuJOR38nCAiR95Bu/ClR3cMOuIiaJU7fz7bEWfb37lnFu0Z9OiTVXclwF
         B9bQ==
X-Gm-Message-State: AB4q+uG7ZNRgM1wJXH+uE4zMxPQlaZYUXnO5PkW++qr8CNjy9cN3+hIQ
	Jvk+lxt1Gjf1EN/3fOwY4H+26cm60d1y95MRKRl2NrzabDq5eA/kL44pganzsE6e9ZY=
X-Gm-Gg: AZFdTZe5xQ6yrFi56YyNnwM9sMFRlzqs0MIuj1q8iy2KBTeV79winBR9oO05OFwhOcR
	FcDPUY6ATpNyfIm2neLIp+L4CMLKNA4jD+Ewu0fd6n8+INh1sLDyUquii2Sgo80KZLMtIlWb45b
	EMlBQK7BwXWkcXdQfe+ESFaqDDPmyeMMqqhfn4mzquRTvxrRJ++ubBCwfneecBZDjy5GrJm2l3o
	QtKluRBhX+VjEqYixEOuCyN8brvfK9SnC94Olyi0vNZuEzp02q7Ia/AV25GNZjNnkvAkFzeBNoK
	XPv7bwTMO2sRHSIaRtPlY8zwfYglyAgqKqK0bt8Crtjytoko7xtvkNZNDFvVkXNUE+pqN05/JWk
	w1Nm+zI3RLKx26v+wgPqxPXxqPyOUuV1FwDibbBlrWdy5RWadz7AA/bVW/+8RM63l8w5s9aB7m/
	Bc1ORiUrURzKEi+P0gQWxdQ1F/DLp/sD5evqp2VA33iGu96qEon79taxLhN/EvOZSyLADWedESc
	Pdg2YwSZUX29APYGsnREmZMEgl0yorIIgi9LxuUCGyRY6piIBdscQ9uScOirRsrL4XRsTpnCj5a
	VyoTetm5zQ8recL5C+RYMSmC8kZmRoe+NO7EX8KHpO3r6FT6Y8/j+MCfpbZIfN8N2zCcUG0jdtW
	5DgB+D+tsLw1Y15i1Lxzmnbl0nqG8Ddx2ug9eFIe/sSA=
X-Received: by 2002:a05:600c:8b84:b0:4bc:245f:67ab with SMTP id 5b1f17b1804b1-4bdcf8c0617mr436879365e9.35.1798751100631;
        Thu, 31 Dec 2026 13:05:00 -0800 (PST)
Received: from u.ad.analog.com (sgyl-40-b2-v4wan-169439-cust3365.vm6.cable.virginm.net. [92.234.157.38])
        by smtp.gmail.com with ESMTPSA id 5b1f17b1804b1-4bdb104a20esm832631915e9.11.2026.12.31.13.04.59
        (version=TLS1_3 cipher=TLS_AES_256_GCM_SHA384 bits=256/256);
        Thu, 31 Dec 2026 13:04:59 -0800 (PST)
From: Andy Koppe <andy.koppe@gmail.com>
To: git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>,
	Tao Klerks <tao@klerks.biz>
Subject: [PATCH] push: use upstream name only on its own remote
Date: Thu, 31 Dec 2026 21:04:40 +0000
Message-ID: <636cf74a8127853451527eff9ab91bd77116db75.1798750889.git.andy.koppe@gmail.com>
X-Mailer: git-send-email 2.98.GIT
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

With push.default=upstream, "git push <remote> <branch>" pushes to the
name of the branch's upstream, even if that is on a different remote.
For example, "topic" here implicitly gets origin/main as its upstream,
so the push updates main rather than topic on remote "fork". With -u, it
would also change topic's upstream to fork/main:

    $ git switch -c topic origin/main
    $ git push fork topic

The same behavior without the branch argument was called "totally bogus"
and fixed in 135dadef71 (push: error out when the "upstream" semantics
does not make sense, 2012-03-30), by refusing the push.

The mapping for named branches was added later in fc9261ca61 (push: also
use "upstream" mapping when pushing a single ref, 2013-12-03), but
without checking the remote.

Skip that mapping when pushing to a different remote, so that the branch
is pushed to the same name instead, as with other push.default modes.
There's no need to refuse the push when the branch is named explicitly.

Note that the mapping is also skipped when pushing to a URL instead of a
named remote, even if it's the URL of the upstream's remote. Without a
branch argument, such pushes are refused.

Signed-off-by: Andy Koppe <andy.koppe@gmail.com>
---
 builtin/push.c          |  3 ++-
 t/t5528-push-default.sh | 12 ++++++++++++
 2 files changed, 14 insertions(+), 1 deletion(-)

diff --git a/builtin/push.c b/builtin/push.c
index 83359f1408..7660bf2610 100644
--- a/builtin/push.c
+++ b/builtin/push.c
@@ -94,7 +94,8 @@ static void refspec_append_mapped(struct refspec *refspec, const char *ref,
 	if (cfg->push_default == PUSH_DEFAULT_UPSTREAM &&
 	    skip_prefix(matched->name, "refs/heads/", &branch_name)) {
 		struct branch *branch = branch_get(branch_name);
-		if (branch->merge_nr == 1 && branch->merge[0]->src) {
+		if (branch->merge_nr == 1 && branch->merge[0]->src &&
+		    !strcmp(remote->name, remote_for_branch(branch, NULL))) {
 			refspec_appendf(refspec, "%s:%s",
 					ref, branch->merge[0]->src);
 			return;
diff --git a/t/t5528-push-default.sh b/t/t5528-push-default.sh
index 0c009f3543..d31cf4bc2b 100755
--- a/t/t5528-push-default.sh
+++ b/t/t5528-push-default.sh
@@ -94,6 +94,18 @@ test_expect_success '"upstream" does not push when remotes do not match' '
 	test_must_fail git push parent2
 '
 
+test_expect_success '"upstream" maps named branch for matching remote only' '
+	git checkout main &&
+	test_config branch.main.remote parent1 &&
+	test_config branch.main.merge refs/heads/foo &&
+	test_config push.default upstream &&
+	test_commit upstream-mapping &&
+	git push parent1 main &&
+	check_pushed_commit HEAD foo repo1 &&
+	git push parent2 main &&
+	check_pushed_commit HEAD main repo2
+'
+
 test_expect_success '"current" does not push when multiple remotes and none origin' '
 	git checkout main &&
 	test_config push.default current &&
-- 
2.98.GIT

