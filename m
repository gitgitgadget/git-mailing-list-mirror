Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.4
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1795966101;
	b=cRFHzNecrURqpW7PfEZr2LyUh8qDizurcdzVzx8VtMB2KMjvObNxRN7IpdE2EppEA8QW
	 gowsXoTyJNSkh8m+pPxgBEvBLCp74RRqIv7BT7XcVeingsNDvtu3C2whiZRSUqFDdCNzL
	 /vv9VGoLNWMOnMIctfk7lOm1ONHHFJRW+xron7JT9oBOtdFrUP2gzAmfiZhvwWaMRLXc2
	 KTDT4D7cvK3xBDSmLP3GzRJiGLXwLhqMvBCKGwOUMsv+wLBgYgQGb67u/qlwWRO1sk1K+
	 kF4+mR681OOHD7pI77NPVuczkF9PeJkSVt33nMx0f4aXwwVXOp0esijeTrB2ghRtUpw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1795966101;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:From:To:Subject:Date:Message-ID:X-Mailer:
	 In-Reply-To:References:MIME-Version:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=j+v8QO4cprAO8HRb9XnX0zX0vq+7QHvuc0EyzYtkz7s=;
	b=JPWoUOIUa58LMiRRFLq3qbQ8GlTyqke7QpmgrB4NY0HJG7Bzpo/iu9NIOrUSHpVFarjZ
	 WdjwL9LrxFxRZahBkDou33ueIcccj6OnDOy8kwU5ZTYgMmi6Tct8jSI3XLpgm9z5xFe8B
	 rbGH/AwRDqoEzruPKcI4c5NwY4lcnt2r9Yx03VeHLFGsjoTXUAnAd+/iJD0cgzw/taABD
	 hg3YseR2s6NdcZTvvi/iOG79s3eA2PhkxcBpnrs7WphFHozCnqXclEZm97y/IvHWAot6K
	 m66SLSx1548IsheVzPBNfMAqMzZLorWvS7U7oBAmovRI6evT5CtQpDMWi5Q2unROLPA==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=web.de;
	spf=pass smtp.mailfrom=web.de;
	dkim=pass header.d=web.de header.i=tboegi@web.de header.a=rsa-sha256 header.s=s29768273 header.b=lsRqLbep;
	arc=none smtp.remote-ip=212.227.15.4
Received: from mout.web.de (mout.web.de [212.227.15.4])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id ADB33606A31C
	for <git@vger.kernel.org>; Sun, 29 Nov 2026 15:28:19 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org ADB33606A31C
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=web.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=web.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=web.de header.i=tboegi@web.de header.a=rsa-sha256 header.s=s29768273 header.b=lsRqLbep
DKIM2-Signature:  i=1; m=1; t=1795966092;
 mf=PHRib2VnaUB3ZWIuZGU+;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=web.de;
 s=s29768273:rsa-sha256:SLjvOkw9g4LB6l5nLnyMMPYw5yw1
   NX8KkvgvPVkqJd7/xVyxliSz6nFHw4MofMDqjSLHeH+bp4iZB2/8rfQomMXhFg71UVvmu7w5RGg
   SeVjA9/TZFt/B2VaOwHCmNocyYg5ySXAotSrPQpkLwQaBs3NSqCNcMq3brkkOw7dIu2tnzs6KVj
   TfgD8hkfF1UDVH/EUbV9Vil3qq2BMT7JINqpnAJn9b+rVBPjiJ4iCxShSQ59zG/G2WgXUPSI++4
   azVHfnLF0acR8tsKzeIp3mAwPDAV7UQUD8mZweXzo37sOq1TLS+YUKuj6UBekdS+ZXI8TFNebHo
   3a2QqJzoxa1TvA==;
Message-Instance:  m=1;
 h=sha256:
   GW8kx4qd1rIuB2JyrYHI33xkl/Yz49s8y0MPxIgrqrI=:
   AX94aV7PFCXzAOhVyy8Hli4+Ziu1RmcN1NZYT3s7dJM=,
  sha512:
   q23j2RigEbB7gp50c+RlvIhKmGN0yxLEmot9vgZ17YU+XPxlh0vgR1N9tasImChJ2KWuCF82z5HZAVv61liS9A==:
   y8YQv6rgj/LBoflK3yidgZDwzn4Vjm563eb68Qytp+yEInNFKLTONfjHoieFeEknHW9r4ld2+b4WET2+uRqqPA==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=web.de;
	s=s29768273; t=1795966092; x=1796570892; i=tboegi@web.de;
	bh=j+v8QO4cprAO8HRb9XnX0zX0vq+7QHvuc0EyzYtkz7s=;
	h=X-UI-Sender-Class:From:To:Subject:Date:Message-ID:In-Reply-To:
	 References:MIME-Version:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=lsRqLbepqNk92+HY9EpuwqPCxBF0t/jsNHKWW1Jbesy4fB3QQSU8EcikK1Lv7q6b
	 vq9sxpLMt5VpyE+0N4TGSqQJTcsN7cKvh44theYwMJZJ1AVypoWO4X/4vDVNkfM4v
	 blCXDZhzyqHBjo4Y02ahq5l0GiHrSGonyHv6nMi3fyV8b+CnRoo2cseiGjjQEqQY6
	 km+2ruiHKsrgJzgU/JqoIWm8ZVSh1knjvJksvQIG01KscB+OT2gMYCzklrWG5SWEQ
	 AnYA9opTaS8440gWhyCkE+5Lu7YXODisBeS+3IIPKwRCJixUdaYNwSiTwsp6aPxWK
	 5fQmLt6UiGOos7AVjA==
X-UI-Sender-Class: 814a7b36-bfc1-4dae-8640-3722d8ec6cd6
Received: from client.hidden.invalid by smtp.web.de (mrweb006
 [213.165.67.108]) with ESMTPSA (Nemesis) id 1Mr7ek-1yJitp3JAM-00iZmQ; Sun, 29
 Nov 2026 16:28:11 +0100
From: tboegi@web.de
To: tboegi@web.de,
	git@vger.kernel.org,
	curtis.allen.smith@gmail.com
Subject: [PATCH v7 1/1] read-cache: do not trust a size change when conversion is active
Date: Sun, 29 Nov 2026 16:28:05 +0100
Message-ID: <20261129152805.758456-1-tboegi@web.de>
X-Mailer: git-send-email 2.56.1.713.geb3bf631d6
In-Reply-To: <xmqqwm1no29m.fsf@gitster.g>
References: <xmqqwm1no29m.fsf@gitster.g>
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
Content-Type: text/plain; charset=UTF-8
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:qBsDJamCTPLFur+OE33cM73vuMvzV8viKaO+LtLpNTg7ToiRclZ
 4V8o3tK9EXZJIBz0oJVIUbuytRajpqjWhN3b7MpUDeTBQ0I6s0FLY+RWnyIkhEYvRFNkUSR
 y3VVFMmw5bUHGAnSFQmDbk3VwmRvs7lDJ626d5US4k18mljPYO83ww+Rbo01mvY7rMqNbm8
 vax0GmY9DPUH8NVXQZ7+w==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:3NFcB7kQ/1Y=;ZnDK2QuNnv4n+dGOcgEnn7obnem
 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
 whvCNm

From: Torsten B=C3=B6gershausen <tboegi@web.de>

"git status" can report a file as modified while "git diff" and
"git add" agree that its contents are unchanged:

  git init t && cd t
  printf '* text eol=3Dlf\n' >.gitattributes
  printf 'one\ntwo\nthree\n' >file.txt
  git add . && git commit -m init
  git ls-files --debug file.txt | grep size # size: 14 flags: 0

  printf 'one\r\ntwo\r\nthree\r\n' >file.txt
  git ls-files --debug file.txt | grep size # size: 14 flags: 0

  git status --short      # ->  M file.txt
  git ls-files --debug file.txt | grep size # size: 14 (*)

  git diff                # -> empty
  git add file.txt        # -> nothing to commit
  git ls-files --debug file.txt  | grep size #  size: 17 flags: 0

The problem is that `git status` assumes that a file is modified when
the size on disk is different from what is recorded in the index.

This assumption was valid when Git was created in 2005.
It is no longer valid since core.autocrlf and the 'crlf' attributes
had been introduced in 2007, followed by clean and other input filters.

Today different different file contents and/or file length may result
in the same content in the index using `git add`, when all input
conversions are run.
(*) With this change: size: 17

This change removes the 'shortcut' in read-cache/ie_modified():
when a regular file has a different size compared to what is
recorded in the index then the file is modified.
When the path is subject to conversion
(the "text" and "eol" attributes, core.autocrlf, a clean filter),
different bytes can convert to the same blob, as the CRLF rewrite
above does.

Now `git update-index --refresh` succeeds instead of reporting
"needs update", `git ls-files -m` and `git status`
no longer report the file as modified.
`git rebase` and `git pull --rebase` no longer refuse to run.
`git diff` itself is unchanged; it already reads and converts the
file and prints nothing.

The analyses of the problem, the new tests in t0020-crlf.sh
and the first versions of a fix was done by Curtis Allen Smith.

Helped-by: Curtis Allen Smith <curtis.allen.smith@gmail.com>
Signed-off-by: Torsten B=C3=B6gershausen <tboegi@web.de>
=2D--
Next version of a patch - only 1 commit, achiving the final code
in one go.
The commit message and comments may need improvements,
as well as the comments. In short: A review is appreciated.
And yes, there is no artifical i involved.
And no, the "racy git" code path is not involved or changed.

read-cache.c    | 26 ++++++++++++--------------
 t/t0020-crlf.sh | 39 +++++++++++++++++++++++++++++++++++++++
 2 files changed, 51 insertions(+), 14 deletions(-)

diff --git a/read-cache.c b/read-cache.c
index 595497d14c..2757bbb6ff 100644
=2D-- a/read-cache.c
+++ b/read-cache.c
@@ -593,20 +593,18 @@ int ie_modified(struct index_state *istate,
 		return changed;
=20
 	/*
-	 * Immediately after read-tree or update-index --cacheinfo,
-	 * the length field is zero, as we have never even read the
-	 * lstat(2) information once, and we cannot trust DATA_CHANGED
-	 * returned by ie_match_stat() which in turn was returned by
-	 * ce_match_stat_basic() to signal that the filesize of the
-	 * blob changed.  We have to actually go to the filesystem to
-	 * see if the contents match, and if so, should answer "unchanged".
+	 * gitlinks do not go through any conversion, see below.
+	 * When the size if different, the content is different.
+	 *
+	 * When the length field of a regular file is zero or changed,
+	 * this does not always mean a changed blob in the index.
+	 * All input filters (CRLF line endings, clean filter..)
+	 * need to be applied followed by a hash and oideq().
+	 * This is done in ce_modified_check_fs() below,
+	 * which calls ce_compare_data().
 	 *
-	 * The logic does not apply to gitlinks, as ce_match_stat_basic()
-	 * already has checked the actual HEAD from the filesystem in the
-	 * subproject.  If ie_match_stat() already said it is different,
-	 * then we know it is.
 	 */
-	if ((changed & DATA_CHANGED) &&
+	if ((S_ISGITLINK(ce->ce_mode) &&
 #ifdef GIT_WINDOWS_NATIVE
 	    /*
 	     * Work around Git for Windows v2.27.0 fixing a bug where symlinks'
@@ -616,9 +614,9 @@ int ie_modified(struct index_state *istate,
 	     * So let's just special-case symlinks with a target path length
 	     * (i.e. `sd_size`) of 4096 and force them to be re-checked.
 	     */
-	    (!S_ISLNK(st->st_mode) || ce->ce_stat_data.sd_size !=3D MAX_PATH) &&
+	    (ce->ce_stat_data.sd_size !=3D MAX_PATH) &&
 #endif
-	    (S_ISGITLINK(ce->ce_mode) || ce->ce_stat_data.sd_size !=3D 0))
+	    (changed & DATA_CHANGED)))
 		return changed;
=20
 	changed_fs =3D ce_modified_check_fs(istate, ce, st);
diff --git a/t/t0020-crlf.sh b/t/t0020-crlf.sh
index fd1cae09ed..9c8d07cfc4 100755
=2D-- a/t/t0020-crlf.sh
+++ b/t/t0020-crlf.sh
@@ -397,4 +397,43 @@ test_expect_success 'New CRLF file gets LF in repo' '
 	test_cmp alllf alllf2
 '
=20
+test_expect_success 'status does not report a CRLF-only rewrite as modifi=
ed' '
+	test_when_finished "git reset --hard autocrlf-checkpoint" &&
+	echo "eol.txt text eol=3Dlf" >.gitattributes &&
+	printf "one\ntwo\nthree\n" >eol.txt &&
+	git add .gitattributes eol.txt &&
+	git commit -m "eol.txt" &&
+
+	# a generator rewrites the file with CRLF, same content
+	printf "one\r\ntwo\r\nthree\r\n" >eol.txt &&
+	git status --porcelain -uno >actual &&
+	test_must_be_empty actual &&
+	git diff --exit-code &&
+
+	# a real change is still reported
+	printf "one\r\ntwo\r\nfour\r\n" >eol.txt &&
+	git status --porcelain -uno >actual &&
+	echo " M eol.txt" >expect &&
+	test_cmp expect actual
+'
+
+test_expect_success 'status sees through a CRLF rewrite of a file with a =
lone CR' '
+	test_when_finished "git reset --hard autocrlf-checkpoint" &&
+	echo "cr.txt text eol=3Dlf" >.gitattributes &&
+	printf "one\rtwo\nthree\n" >cr.txt &&
+	git add .gitattributes cr.txt &&
+	git commit -m "cr.txt" &&
+
+	# "git add" keeps the lone CR and drops the others
+	printf "one\rtwo\r\nthree\r\n" >cr.txt &&
+	git status --porcelain -uno >actual &&
+	test_must_be_empty actual &&
+
+	# the converted length matches the blob, the content does not
+	printf "one\rtwo\nthrEE\r\n" >cr.txt &&
+	git status --porcelain -uno >actual &&
+	echo " M cr.txt" >expect &&
+	test_cmp expect actual
+'
+
 test_done
=2D-=20
2.56.1.713.geb3bf631d6

