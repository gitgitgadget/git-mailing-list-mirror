Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796129721;
	b=z3Zv/Mh3/6ZSxbGsFvz+NadDUkfTBc71/tgO8ztaJ1bRt2tmBZFcNAQEPfwLlaYK9hxJ
	 hAvRcZlb2jgBHwxDOVrIvagfktTWxAz+2rXRcVu/KbD2f72SRgtId9rN5lS03Iz1BQo3V
	 MrBBgm+gIPldmTWeCYh2LdXFJbGMqLs9zAlHiRNkhfPw1FM42XsOcOX8nBD5H+wQWtC/O
	 VQIfrHMBh72KYSNi01PRWKVghUsbmA9WgGZPFwdBX4IQkL4s8J6c8fp44b+t9DezQg8no
	 c/rOBG7hkfiBvFzB1im64pp8EnjkbrmR+dPtWAXQC5wdMcCSzksMCVD5aKHmnhUeSnQ==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796129721;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Content-Language:In-Reply-To:To:Cc:From:Subject:Content-Type:
	 Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:UI-OutboundReport;
	bh=My7qnyqAapRurKeb9JU/9Y28nPSQgP3YFIWrkZ0hWZo=;
	b=nW0QI4FhcuN776Hoh63vSjqi7nnSvUavYpklsyGqS50LbRRLLWrCxVhPlEHN6k/BuTGP
	 BcpLfm0+E5VV/7GK+RJWoo+PyIIcmxfSy07oEmIA3Q3bN9ac8j+jAngIHiEo45M+324lc
	 yhHJqu/LL8w2in36qnSPujG3JzF2bo41w6Toh/nl5ceApJtavUU6M/9HX/O03eRut23u5
	 wa0lM6uLknVEo462bgQKlRQmJc+cBWZmNDBwiJmuz1qtzLCqBogO9eM8JT7HOhOfwPU8M
	 QsLyse4dqKJHxm+Wn1K083Yry5+hzkf8Ua59hPWnXO7n8O2ML7ojUVp5xAY17UpJg0A==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adamatec.com;
	spf=pass smtp.mailfrom=adamatec.com;
	dkim=pass header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=R5DQg4yw;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 7F399606A320
	for <git@vger.kernel.org>; Tue,  1 Dec 2026 12:55:20 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 7F399606A320
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adamatec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adamatec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=R5DQg4yw
DKIM2-Signature:  i=1; m=1; t=1796129712;
 mf=PG5pY29sYXNAYWRhbWF0ZWMuY29tPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=adamatec.com;
 s=s1-ionos:rsa-sha256:GS9Qm4ZBbkCQvOr+IwR0ePaffGEQ
   iVywuOwUH5mbgRfMHrRs8K3zSOsLrsp40mnasCJysPj9BmArsIQsnhDaqW+jVpeNpY9soFtcPk1
   96GBlUR+PnTKgg+MOYLQT5/qIEuTdp8+5NOmMTQk/S6XBcwMhUAImplWOZdDYaleTVmf77aDKXs
   Fm3xRcjutmRyBA1HxLqOcGW9MpQWAVdDu57cYq4vP4ztJnFcbXz5wA5dFLrvzXeMqIOKiOU3w2i
   rKMwNEk13B1iSZrtF42z/S/hpC2MDErDBPuuzONOSvaElIRtbYZ1g3Ovh0+9JWNF5XDRpeUBjQM
   v1mpJ6ZBHx8xmQ==;
Message-Instance:  m=1;
 h=sha256:
   TUSTCeg/YmVONUlHmT3NU6ilPKBYxoNlk2Y8uZLxZ1s=:
   My7qnyqAapRurKeb9JU/9Y28nPSQgP3YFIWrkZ0hWZo=,
  sha512:
   VLsMIAtHB46paVmIbTfQTr1e7/TsvkQk+YRvaWyy69p41b8lxT1zCjanD/Ydu/It2pMh8tYbhoXP9Fyh3teIlw==:
   bFhG0MVGPdwn34/VZ1NCYNljdBMrEap0GyskjU1FAlPAD+MJ5u3EB3YcGDD0rcof7guerm2LHThyWQ2y0QRdpw==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=adamatec.com;
	s=s1-ionos; t=1796129710; x=1796734510; i=nicolas@adamatec.com;
	bh=My7qnyqAapRurKeb9JU/9Y28nPSQgP3YFIWrkZ0hWZo=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:In-Reply-To:To:Cc:
	 From:Subject:Content-Type:Content-Transfer-Encoding:cc:
	 content-transfer-encoding:content-type:date:from:message-id:
	 mime-version:reply-to:subject:to;
	b=R5DQg4ywgBKLgA10OAvlwBa3NA5uPVG+ADiPBsgXJW0MGIS97BWC2uAXDZ6exp17
	 c28R0Q5WfGr5idnHPaMK1ozGXtB1Jhkl+LL8cdx7xUxuINFviiXj8ncdzMvn2he20
	 v3k4iZadTZP6ETYAmPdNmilPkE0rfMCF+7SuMdY0gI3pyoX2Jdar9nkkP5Lrleo/v
	 mr73wzLSRqySlOBFi2n+QbhJBc8SFY3cDe1aIA87L/SqykuKuwAglbrODMY6l4Cm+
	 wgrCc+bLOiePZMKaslR3akcOkKDf+L7FJ2HCMMn8jMzQziw2/udA5xlgROadsZgUK
	 naARnE1M53Pg6kgshQ==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue010
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1Mgvev-1y8q8G3TY5-00p8Zb; Tue, 01
 Dec 2026 13:55:09 +0100
Message-ID: <833d94b8-f313-4717-8e48-48bd35a6ab4f@adamatec.com>
Date: Tue, 1 Dec 2026 13:55:09 +0100
X-Mailing-List: git@vger.kernel.org
List-Id: <git.vger.kernel.org>
List-Post: <mailto:git@vger.kernel.org>
List-Help: <mailto:git+help@vger.kernel.org>
List-Subscribe: <mailto:git+subscribe@vger.kernel.org>
List-Unsubscribe: <mailto:git+unsubscribe@vger.kernel.org>
List-Owner: <mailto:git+owner@vger.kernel.org>
Precedence: list
MIME-Version: 1.0
User-Agent: Mozilla Thunderbird
Content-Language: en-US
In-Reply-To: <as4z1SskiPyrSKIa@vader>
To: Erik Cervin-Edin <erik@cervined.in>
Cc: git@vger.kernel.org, Paul Tarjan <github@paulisageek.com>,
 Patrick Steinhardt <ps@pks.im>
From: Nicolas Riebesel <nicolas@adamatec.com>
Subject: Re: fsmonitor (Linux): edits in subdirectories of a renamed directory
 are missed
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:n7fIMfKIwPAFYuL9BJbPvH9wFxob2ys84H+qe61WudEQq3SXxme
 2C/HXYS4CEhhZVpzYKpUxuPsOMBg1KfD+ZhdmAWl1YNJZVAUn7ZisGuEWuAqMJcjHgcbwa2
 ZnZdlZTKK8DCbfm0KckBZiZeftmSLUxmMd9DY8PZHbzuV+syvPijxbFFLTeV68Pjf5lk7eB
 b7se0bO6WxlNcoG2XH8Zg==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:ls30wsqpfHQ=;xltmzJbwD3anEjfFNmb0mlAy/SM
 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
 y3YTTv7yCle6L5rb+vtm+yLHmdmw==

Hi Erik,

On Tue, 13 Oct 2026 15:39:28 +0200, Erik Cervin-Edin wrote:
 > With the built-in fsmonitor daemon on Linux, I renamed a directory that
 > has a subdirectory, then edited a file in each:
[...]
 > Only the file directly in the renamed directory is listed. The daemon
 > reports the edit in the subdirectory under its path from before the
 > rename

I can confirm this with the released git 2.56.0 (NixOS, x86_64,
core.fsmonitor=3Dtrue set globally), using a slightly smaller
reproduction:

 =C2=A0 =C2=A0 git init repro && cd repro
 =C2=A0 =C2=A0 mkdir -p old/sub
 =C2=A0 =C2=A0 echo a >old/top.txt
 =C2=A0 =C2=A0 echo a >old/sub/f.txt
 =C2=A0 =C2=A0 git add . && git commit -qm init
 =C2=A0 =C2=A0 git status --short=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 # star=
ts the daemon
 =C2=A0 =C2=A0 git mv old new
 =C2=A0 =C2=A0 git commit -qm rename
 =C2=A0 =C2=A0 echo b >>new/top.txt
 =C2=A0 =C2=A0 echo b >>new/sub/f.txt
 =C2=A0 =C2=A0 GIT_TRACE_FSMONITOR=3D1 git status --short

Only "M new/top.txt" is listed; the trace shows the edit in the
subdirectory reported as 'old/sub/f.txt'.
"git -c core.fsmonitor=3Dfalse status --short" lists both files.

 > Changes anywhere below a subdirectory of a renamed directory are
 > missing from status and diff, with no warning.

This bit me in practice as well: after renaming a directory, a whole
series of later edits in its subdirectories was silently missing from
"git add -A". The resulting commits did not build, while the working
tree did, so nothing looked wrong until the commits were checked out
on their own.

 > I believe the cause is in add_watch() in
 > compat/fsmonitor/fsm-listen-linux.c. [...] When the rename is
 > processed, they are registered again under their new paths with
 > IN_MASK_CREATE, inotify_add_watch() fails with EEXIST, and add_watch()
 > returns early without updating the descriptor-to-path map.

I came to the same conclusion reading the code on master: after
rename_dir(), register_inotify() recurses into the subdirectories and
calls add_watch() for each new path, which hits the EEXIST early
return, so the watch descriptors of the subdirectories keep their old
paths.

As far as I can tell, master has no change to fsm-listen-linux.c since
the series was merged, and t7527's "rename directory" test only checks
the rename event itself, not later edits below the renamed directory,
so this is not covered.

Until this is fixed, setting core.fsmonitor=3Dfalse in affected
repositories is the only workaround I am aware of; restarting the
daemon helps only until the next directory rename.

Thanks,
Nicolas Riebesel

