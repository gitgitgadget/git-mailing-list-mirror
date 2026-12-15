Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.15.19
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797353332;
	b=Xg0FelB4dpE9D5GVBBLwaQB+qYrsl5IAlKlpsZIzrc/19YDY2CqzCMLZf1TZKIUuh6PW
	 xYaPXjdLHNnhVLT6F5zAPgVgsZRIe0P4h8b+xqQVyORCDaUMsUzEiQXB2t+d+7ODoB40o
	 4eCcW0VX1WOc2Eh1cWXEqF5XODr3XVNxrUi/o59LcO/VuFliTMXMySQDoXl6uq1GhSQJW
	 ps58fWVUZXHR/ed4d1fLsDTKQfeq2t+v4CpPiF0FXQM4okp6QxnkJfSXu3T3MXguCmTJ/
	 2rfK1iImZ2X2syeR64cy7Wu+ck9dzdeLoMiBtkv6ofwxViCF88hRwyGUUXhdVIQo6gQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797353332;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Date:From:To:Subject:MIME-Version:
	 Content-Type:Message-ID:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=B0K+W67WzhYBLp5nWYR7B1oCNdn8GvKoQUtM3/XpQyY=;
	b=kh97pubC5aioNJugf0sHUGnw1aHOgpsp4szdsKomrC1wUrFjmYtPGYVPmmfzwywhOQM+
	 vDviwUqSplze0dXDwjiUNWN7a3pBXq0muWgMwOAlMlyKbvKCtQqlH+4H7jdAZVc4yzKIr
	 ihTob2hd55DkCqQpdPPOHcFmEqmIe8/DjCP7n3rcDxGvJmhPD/N5tyyet+fEqFCUWzoSl
	 LF2mrm/NIw7dRTMvMDXRD/8zNXQtQk7EWYsxgqRZdc/3Rc0TCtOqxVetE0PQJsXvv5bJl
	 C93t+54kTqrif6mXqYPcNV3si6rvhzo9peiA9jr3b74ncBFrEo7advCI90MO6VJdDlQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=gmx.de;
	spf=pass smtp.mailfrom=gmx.de;
	dkim=pass header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FYdxzXH7;
	arc=none smtp.remote-ip=212.227.15.19
Received: from mout.gmx.net (mout.gmx.net [212.227.15.19])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 904CD606A31D
	for <git@vger.kernel.org>; Tue, 15 Dec 2026 16:48:51 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 904CD606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=quarantine dis=none) header.from=gmx.de
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=gmx.de
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key) header.d=gmx.de header.i=johannes.schindelin@gmx.de header.a=rsa-sha256 header.s=s31663417 header.b=FYdxzXH7
DKIM2-Signature:  i=1; m=1; t=1797353329;
 mf=PGpvaGFubmVzLnNjaGluZGVsaW5AZ214LmRlPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=gmx.de;
 s=s31663417:rsa-sha256:LsKNSQIVmsJDg1WBcvwqdTJm/3nx
   aP/0GZC55UpCF/iOjfYUwSPtd8CU2uSzSLanxWXrG6KRfdhKOrpaZwel46jY1e8GnKkiOd2LABL
   lX8n+1zPQxnEOStLoSZK8WAI1meH2XEiqs1iHMrbuxS0X0B279mQk0obtIpEKvrVXsFqS9fH2XV
   XYbLcmuCjO0RjF5GjxrY6jNPXYa4mRXry3k918GvXtVCHK4hoksWlpzrhTZ1nbFYpCeo0qzdkuY
   SxYWRanzGvkDwuf0GS9NXDNRI1wo7tZ8SdkmfUrne4o2GstKaJDefea3OZur7mlnC/DimjaL8Fs
   bA+JVMOJ1yG+/g==;
Message-Instance:  m=1;
 h=sha256:
   rezvqaNdkUNuLHljmEF27Wtcy9ZSud3U6PuzTjJCZ4Y=:
   oG9EIvxLnyKcdLy87Cbgp3LjeFDVpMHSd8BWnrg+F88=,
  sha512:
   ptnYQMC/rmqEz+EYxzGc54xq+Z1l2vN+7GWuuvZDa8OCTqDrMREqyxxyRAJdf9wUgwJdFCDeqrWI+ZVpSpLwsA==:
   SCYqpnSxaFmUKM/kvnGA7hKlc7JWnDvS0ifuMJgkBPM0fiuSlzGLvEE09/ZAkp/Uxxy1mlNLmXVw1jZ8mlb8Jg==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=gmx.de;
	s=s31663417; t=1797353329; x=1797958129;
	i=johannes.schindelin@gmx.de;
	bh=B0K+W67WzhYBLp5nWYR7B1oCNdn8GvKoQUtM3/XpQyY=;
	h=X-UI-Sender-Class:Date:From:To:Subject:MIME-Version:Content-Type:
	 Message-ID:cc:content-transfer-encoding:content-type:date:from:
	 message-id:mime-version:reply-to:subject:to;
	b=FYdxzXH7yq2lMxZ8rvNHwaNnQtOFu6dPaVVsNMTMF0j1abKKxJ1GIXUhjBJiLjgq
	 b9pgQwCxA1XZ1Dif7Prx4pk9Dq07nOt2Vj8ay2h7RTkuir9tTJVA4TsTrjGonXceg
	 BmkNELNGUOdDtd9Bd5Tp1rn5I86KZIV97A3ZtqO2jOzOiIFIWidsqWA1WkyG/UeKv
	 ldzEYN4GgReweU4/U1uXepNytpYUn7MlTDTzzlWsl9XF0+pyV+bCd2zFr3C6855hZ
	 /okV/LRmOGO27IQpC9UyZ49lQl1iDvcbM+XuqtUDl0qIxBfpzq1v9RnfBgQemkuVa
	 r5Y6WCRivJHzIV54kA==
X-UI-Sender-Class: 724b4f7f-cbec-4199-ad4e-598c01a50d3a
Received: from client.hidden.invalid by mail.gmx.net (mrgmx005
 [212.227.17.190]) with ESMTPSA (Nemesis) id 1Mw9UE-1yVTIz16JQ-00s702; Tue, 15
 Dec 2026 17:48:49 +0100
Date: Tue, 15 Dec 2026 17:48:47 +0100 (CET)
From: Johannes Schindelin <johannes.schindelin@gmx.de>
To: git@vger.kernel.org, git-packagers@googlegroups.com
Subject: [ANNOUNCE] Git for Windows 2.98.0-rc2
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
Message-ID: <1MQe9s-1y16IR1M8M-00NkKa@mail.gmx.net>
X-Provags-ID: V03:K1:VutBBUmEEX0E+2cpaHgL68NZ0TCc/uW904193hg+1zvLV383G9R
 2BnAxYa9XSNQDhprD0mTNreMuDUUegPE+Q/HHgt/HHKjpgfJRnghS5kjyoywfxu+2hdnwRb
 Wt6DJ6/S+hJpLDd5FQKP8P1p7JkamzSLzJRP62YVKQyTeWEHYz550sbpeK4P/QxjWiGCzlZ
 rLMyRexcCyA/A10vh9hSQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:Y7WuLcxDzl4=;FephBXUt5cECapqSqDnPiPQ2C9+
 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

Dear Git users,

I hereby announce that Git for Windows 2.98.0-rc2 is available from:

    https://github.com/git-for-windows/git/releases/tag/v2.98.0-rc2.windows.1

Changes since Git for Windows v2.56.1(2) (November 30th 2026)

New Features

  * Comes with Git v2.98.0-rc2.
  * Git for Windows' launchers, including cmd\git.exe and bin ash.exe,
    now start faster.
  * Git Bash and the other MSYS2 programs that come with Git for
    Windows can now run inside Windows AppContainer sandboxes, such as
    the process containers of Microsoft's MXC (previously, they would
    not even start).
  * Git Bash and the other MSYS2 programs now work under system-wide
    Mandatory ASLR without any exclusions. The installer's
    corresponding workaround option was removed, and exclusions added
    by previous installs are now removed upon upgrade.
  * Comes with cURL v8.24.0.

Bug Fixes

  * When Git for Windows marks loose objects as needed ("freshen") to
    prevent garbage collection from deleting them, they are now no
    longer marked as writable by mistake.
  * Any find / <options> call in Git Bash (which enters /proc/) no
    longer leaks thousands of handles per second.
  * Reading symbolic links with targets of 260 to 4095 UTF-8 bytes
    could fail with Result too large, which has been fixed.
  * An MSYS2 runtime regression that could cause SSH to exit
    unexpectedly with poll: No error has been fixed.
  * git archive now preserves 4GB entries instead of truncating them.
  * Renames that failed because the file in question is opened are now
    retried gracefully.

Git-2.98.0-rc2-64-bit.exe | a90a4529e228eeb5c5fc2b2ccd07a3998fd182b5a252c50b20b05eff8199cd05
Git-2.98.0-rc2-arm64.exe | 7e263575208d4bdbbd48d0f49746e56c5470d8cf8122def8918f8fdd0a954389
PortableGit-2.98.0-rc2-64-bit.7z.exe | c13f2614df47bf2e2630b5a4a16add35af77af422de9b4be1cffc382c43bfb5a
PortableGit-2.98.0-rc2-arm64.7z.exe | f9072d22139040eed4001c4a71b30b1bc53c313e4685d04ac767ed4fbd31eacb
MinGit-2.98.0-rc2-64-bit.zip | 3a4d071c762f1227e576fb28fc9c0c84290811017a529a8b3316c60d39bf6187
MinGit-2.98.0-rc2-arm64.zip | 5db2d971aa9e3b2c1102aa5df6af7b22429884821c18b2736719e8f87d0fa3cc
MinGit-2.98.0-rc2-32-bit.zip | f257ec87a947cd2d8070d874735f3b86f2e4d4ba12a7323065e76545d25288a2
MinGit-2.98.0-rc2-busybox-64-bit.zip | 03f0c72dbd0f0c4b89aa7bf7f67fca995a9349345a8ecb02f9abf63c929e953f
MinGit-2.98.0-rc2-busybox-arm64.zip | c54c2ff59266ceba717f305fcec176b8138085c60aa90ee8eae4f4ac9ffabea0
MinGit-2.98.0-rc2-busybox-32-bit.zip | 69e72bd254d50fdc1925d8fdc7ff48a43098864ef9a282ae2a76c472729b7f64
Git-2.98.0-rc2-64-bit.tar.bz2 | a1c414ae229f844a8c46d0d6fc2db7b78571b6683b627118ea29bf08d4448579
Git-2.98.0-rc2-arm64.tar.bz2 | 1d68d1cf48119b00ae3d16baf89d6342ab270167c506a3d2b212f296fbe5ce08

Ciao,
Johannes
