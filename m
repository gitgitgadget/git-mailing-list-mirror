Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=87.251.56.140
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796221388;
	b=5cCITgJIpEbiAXWThG5Ump8ZbT8DNBPp3zAUiFYpJuxeLMRsF8ncXXqd6Jr/NvKGn4+V
	 v9aRH5Qz/RNI50aY6ezvQZALThEdJk00I3Y9nOnICn+RMg6mkv2aCF9iOfU2F7QIDWM8+
	 n8kfYKEPdV8qOkEoNzKtr8I7JIACjxfS4Hl0ggerjAsHA9pWDWHfZwV99skvFASHkkflB
	 ursEYSPLUEIX9gCKG/nOsp7uFDpzzIyZeYZLMfzkMPTtUGNeOjT6j4OJtjJBiBYPlVjgv
	 WwEQY5dk+omLG1U8FyWCZOXDUuWMMAa4mSEiLRVpgsVBo7eAoNrS+EBespnQB3fALmA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796221388;
	h=DMARC-Filter:Received:DKIM-Signature:Content-Type:Mime-Version:
	 Subject:From:In-Reply-To:Date:Cc:Content-Transfer-Encoding:Message-Id:
	 References:To:X-Mailer;
	bh=MXRIKMvsG6QFiGQNMnXy4v6335Q7RgEExfy5j84QX5Q=;
	b=QMpYqZ6rqAKlikyKfZthKgS+P1+/VfqQznjb+Ky6YEm+fn/SWiY7h7+t7udJ/qvB+dIm
	 tGCALkM07kiyjoRy5uULel02SoCpeGrZtBLEUSLYPigFNSpvOsQNfY/ta6tUjBxbaXO8U
	 FYxYMrRWrjIDlAadYjd0QpMiDSQU8N9/DWf2oKBKWirrFRHzTi1qBcIjtD+TkrjmaYXRh
	 S8J5Ld3SxdaBDjU4Um4m7HTr76RLA1qMnaxWhCWT7EpQtSzW9EiOiCEhMSkJrhWRjekj7
	 4qPFipBIqoo4dnjktMxaQSrUHvkeE6vS6Zoa0FTkTKC9Rw8d5AdqSPUxUXSh1+YlrJQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=andric.com;
	spf=pass smtp.mailfrom=andric.com;
	dkim=pass header.d=andric.com header.i=@andric.com header.a=rsa-sha256 header.s=201904 header.b=LI5FlxYj;
	arc=none smtp.remote-ip=87.251.56.140
Received: from tensor.andric.com (tensor.andric.com [87.251.56.140])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 5DABC606A322
	for <git@vger.kernel.org>; Wed,  2 Dec 2026 14:23:08 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 5DABC606A322
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=andric.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=andric.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=andric.com header.i=@andric.com header.a=rsa-sha256 header.s=201904 header.b=LI5FlxYj
Received: from smtpclient.apple (bladnoch.home.andric.com [192.168.0.20])
	(using TLSv1.2 with cipher ECDHE-ECDSA-AES256-GCM-SHA384 (256/256 bits))
	(No client certificate requested)
	by tensor.andric.com (Postfix) with ESMTPSA id DEFCB6EB0F;
	Wed, 02 Dec 2026 15:23:06 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/simple; d=andric.com; s=201904;
	t=1796221386; bh=JBXTHTrsED3sJEWtQy0k4+20ptKurq3sVRvOmpys6hc=;
	h=Subject:From:In-Reply-To:Date:Cc:Message-Id:References:To:From;
	b=LI5FlxYjXiUH8k+jc2gIMjnbZMVplna/7iqXncwIRuUpzfDYgwzDMrEIQRopvfMbM
	 aFbQOknPKXono0HG0+5XQQ5x00dayOzC0rJCQMWrX+PXQdZ2W8JXyqS8pmDUxa9lCk
	 RmEmuvpT3QDkTvm8YjexF6Zxc15cIzHjaWIgAv1GepONlAXKXXqVstgtffYeeUVwZB
	 Psk/RKhDHQyMY+LhC97uEEDyw0ApKdB3C5RwpLTqQ4hlUyQQpxFxKj5rTcW3XJrM9w
	 wSFMIKKzAEmRjGNVDYI3iVajxNAPXeTXFXe3PpbgySuoffsZWNWtuX8Zz4vENd6r5z
	 ForX+8VhXO1og==
Content-Type: text/plain;
	charset=us-ascii
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
Mime-Version: 1.0 (Mac OS X Mail 16.0 \(3901.200.71.1.16\))
Subject: Re: [BUG] git-svn: 'Duplicate specification "id|i=s" for option "i"'
From: Dimitry Andric <dimitry@andric.com>
In-Reply-To: <d8940847-896b-4cc5-81d4-f6512326e15f@gmx.li>
Date: Wed, 2 Dec 2026 15:23:06 +0100
Cc: optik@gmx.li
Content-Transfer-Encoding: quoted-printable
Message-Id: <C941E703-87CB-4FFF-9DE9-0EFA8652817C@andric.com>
References: <d8940847-896b-4cc5-81d4-f6512326e15f@gmx.li>
To: git@vger.kernel.org
X-Mailer: Apple Mail (2.3901.200.71.1.16)

On 10 May 2026, at 23:30, optik@gmx.li wrote:
>=20
> Fedora 43 aarch64
>=20
> git version 2.54.0
>=20
> Installed package: "git-2.54.0-1.fc43.aarch64"
>=20
>=20
> I get this "warning" ("become a fatal error in a future") while using =
git-svn meanwhile:
>=20
> > Duplicate specification "id|i=3Ds" for option "i"
>=20
>=20
> This problem is here in the git code:
>=20
> > my $rv =3D GetOptions(%opts, 'h|H' =3D> \$_help, 'version|V' =3D> =
\$_version,
> >                     'minimize-connections' =3D> =
\$Git::SVN::Migration::_minimize,
> >                     'id|i=3Ds' =3D> \$Git::SVN::default_ref_id,
> >                     'svn-remote|remote|R=3Ds' =3D> sub {
> >                        $Git::SVN::no_reuse_existing =3D 1;
> >                        $Git::SVN::default_repo_id =3D $_[1] });
>=20
> Link: https://github.com/git/git/blob/master/git-svn.perl#L352
>=20
>=20
> Source is a change in Getopt:Long 2.55
>=20
> Installed package: "util-linux-2.41.4-7.fc43.aarch64"
>=20
> > * Fix long standing bug that duplicate options were not detected =
when
> >   the options differ in case while ignore_case is in effect.
> >   This will now yield a warning and become a fatal error in a future
> >   release.
>=20
> Link: https://metacpan.org/dist/Getopt-Long/changes
>=20
>=20
> Currently it still works as expectd, until getopt is changed

I am also seeing this on Debian and Ubuntu when using "git svn dcommit". =
Proposed fix:

diff --git a/git-svn.perl b/git-svn.perl
index 32c648c395..f32b2d6b83 100755
--- a/git-svn.perl
+++ b/git-svn.perl
@@ -349,7 +349,7 @@ sub term_init {
 }
 my $rv =3D GetOptions(%opts, 'h|H' =3D> \$_help, 'version|V' =3D> =
\$_version,
                     'minimize-connections' =3D> =
\$Git::SVN::Migration::_minimize,
-                    'id|i=3Ds' =3D> \$Git::SVN::default_ref_id,
+                    'id=3Ds' =3D> \$Git::SVN::default_ref_id,
                     'svn-remote|remote|R=3Ds' =3D> sub {
                        $Git::SVN::no_reuse_existing =3D 1;
                        $Git::SVN::default_repo_id =3D $_[1] });

This is what I have been patching my local copies of git-svn with.

-Dimitry

