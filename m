Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=212.227.126.135
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1796633367;
	b=qQtI8EhqFR85c9jc7x/i1lSMxdYOgLuN1vbIm1QJWaM03J5CCpo4X9lAYElS1oIuoLHs
	 M5tiB7xlnDWzSNkPR7ACPV04JxreE1zlIupXUdgwIoZut1gzrHNb9HkZ8GNQi3HjTKiAD
	 DMH2QyuqSAcdKI3va1VaSLAGqaH7Z5XMfxY6d7tFrU8g4spuw2OZbBee/XLQdqk08R+T9
	 aY9H3S4uuTf3DEY+4sknA7LTMkTH6OJhTy3nnsw2ooV2GsLmRTKY3ncezlnwXW5PTwYpN
	 UAk0CaIplcU3Z+BmGJ1vufQSftpv9fvo/jpqg7cnYskEU8OPnsIcdlniLIvHnmHfIHw==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1796633367;
	h=DMARC-Filter:DKIM2-Signature:Message-Instance:DKIM-Signature:
	 X-UI-Sender-Class:Received:Message-ID:Date:MIME-Version:User-Agent:
	 Subject:To:Cc:References:Content-Language:From:In-Reply-To:
	 Content-Type:Content-Transfer-Encoding:X-Provags-ID:X-Spam-Flag:
	 UI-OutboundReport;
	bh=tojQVg3RFne5tIOImZU4E0zOjhvBMNEyPnDHoWw7ytQ=;
	b=uxieEuFYQfvgRty5opqNSxx5Me69LWjMiYtiZqhF6YtcWf4Y5vrRF2S4uXLbr2yUJCd3
	 e5Z4AYjHR/1eub3X9sgJwJRxVKGhh35y3f7cpgrbmGGy9PQ8ziPiz9ywyIbZpDwRafEMs
	 zXTfQzCql9ODNLTYuURoKivR0fqK5BD2u4lYO6qTMq1KOVxyhvpsy7DLOJj7ErpW1oAkd
	 ITh6OcRRW43eD6luPmK+hlam/JMdbGi83AYVL6kMQ8vkVnrCfxrgQxIUO5AtfU61xMrfk
	 9LCELZiilIcVZPK2aRJ20rdcnyCAcevy9AiB0NBl26LCIZezMFiZvIWRhfHmVSQ+Jeg==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=adamatec.com;
	spf=pass smtp.mailfrom=adamatec.com;
	dkim=pass header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=cQRm7WPP;
	arc=none smtp.remote-ip=212.227.126.135
Received: from mout.kundenserver.de (mout.kundenserver.de [212.227.126.135])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange ECDHE (prime256v1) server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id B8D0C606A31D
	for <git@vger.kernel.org>; Mon,  7 Dec 2026 08:49:26 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org B8D0C606A31D
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=none dis=none) header.from=adamatec.com
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=adamatec.com
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=adamatec.com header.i=nicolas@adamatec.com header.a=rsa-sha256 header.s=s1-ionos header.b=cQRm7WPP
DKIM2-Signature:  i=1; m=1; t=1796633359;
 mf=PG5pY29sYXNAYWRhbWF0ZWMuY29tPg==;
 rt=PGdpdEB2Z2VyLmtlcm5lbC5vcmc+;
 d=adamatec.com;
 s=s1-ionos:rsa-sha256:NWnDhyA3Qg1h0EouNspnf0KIU7rT
   HBvJQkNV1u6SFs77I8xoiikpxzRyHioGcK24HMutvkN1+6EwvKiMiGxfcBcj1WRhpiRFphPt1CT
   hVhus70M8h9oC5At6oSaTy1IMteZr7+ZFZbM013lCy2n5nYwoYx6o/dly9px532Ba8xTgcpP7lb
   P5gq2Ye3poMxSVGcOkPZcg7xZrl0qpJvOeyc8JLoJ69aLWKWcLLQ7heRCZgrqfcYLJDQm/jcLHS
   w3DnCpBw5Yj2DrfWaBhJwZv5TUwM928Ip/xbFv+uf8WzXi3kP6Z70diDamKQqEpPOMjNC7VJJkh
   o3GYwZqRxQ1u6g==;
Message-Instance:  m=1;
 h=sha256:
   DIs6H0tp0u5xGLTJiZMW3NvS0BWzbjjm9Zq1B9oqIc4=:
   tojQVg3RFne5tIOImZU4E0zOjhvBMNEyPnDHoWw7ytQ=,
  sha512:
   VMmDKoRJ9WZtJ5YrVsPpN1MB3zrXwCZfO/GvtOTlCNQTrUgY4BqMrXBMHzCpnNtXWRQw9zjXWBN+FjOy/Tgd1g==:
   x2A40YLhizbloN7GIRmg0X3UUCCwjVua2agywJGbTsrES6iqzx5Elt3HhI+ZsHbDoLU5bBvGaoNRLScfAPaj6A==;
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=adamatec.com;
	s=s1-ionos; t=1796633356; x=1797238156; i=nicolas@adamatec.com;
	bh=tojQVg3RFne5tIOImZU4E0zOjhvBMNEyPnDHoWw7ytQ=;
	h=X-UI-Sender-Class:Message-ID:Date:MIME-Version:Subject:To:Cc:
	 References:From:In-Reply-To:Content-Type:
	 Content-Transfer-Encoding:cc:content-transfer-encoding:
	 content-type:date:from:message-id:mime-version:reply-to:subject:
	 to;
	b=cQRm7WPPP2jrpqzJoOMxAnxs8JaT4lmB8sSipvpHRlfJ0dPjQSqH+10oR7uK/U2M
	 gODd4oWExj1tFV/jY8i3re5DOYviEG6+7xiCpc0izJSJTBEe7AFhYj0BdVIUpuXfi
	 J1wkbWkojVaw1X6ZutHT8dtuwrQ6Q50jpg/PixRbhO/w3Y49kiZQlRYGY0k/5Fv8L
	 0tXA6euQi0h3MseKzKhpsqOBhFsgygoi4yoZGNmSEeEDlCoavaPBoD6KgMXdQ3ouj
	 CATAsXFCQ97OvRL44pvuitNGpM1aKEt59gUvkiccexxRRFwB7yTuRyv0jtBWIKl3D
	 jg3UTYJnWl1lKvInUA==
X-UI-Sender-Class: 55c96926-9e95-11ee-ae09-1f7a4046a0f6
Received: from client.hidden.invalid by mrelayeu.kundenserver.de (mreue012
 [213.165.67.97]) with ESMTPSA (Nemesis) id 1N62mG-1yXudA2epE-00vXsF; Mon, 07
 Dec 2026 09:49:16 +0100
Message-ID: <e9e4112e-9195-456c-8c39-ae23c2b8884f@adamatec.com>
Date: Mon, 7 Dec 2026 09:49:16 +0100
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
Subject: Re: [PATCH 0/3] fsmonitor: fix rename handling in the Linux listener
To: Abhishek Agarwal <agab0323@gmail.com>, git@vger.kernel.org
Cc: Junio C Hamano <gitster@pobox.com>, Patrick Steinhardt <ps@pks.im>,
 Paul Tarjan <github@paulisageek.com>, Erik Cervin-Edin <erik@cervined.in>,
 John Mellor <johnme@google.com>
References: <20261206070045.12607-1-agab0323@gmail.com>
Content-Language: en-US
From: Nicolas Riebesel <nicolas@adamatec.com>
In-Reply-To: <20261206070045.12607-1-agab0323@gmail.com>
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: quoted-printable
X-Provags-ID: V03:K1:+By62M8OMnU33XwVxIZgJjAWyEpENPbqG9ik3x+wUn2fdmilyGD
 j3WvNa6uDP+ORQJQNFKkzyRTLNbo+ka4AjSnsDzET4NjgFCAihovxQXx8F5ENYcxIRDoAWs
 5TKng6Pb1lDnRppz7ziw9WE8xtRYmkiMN5X3M8R9ts9bdHSGqiURyL4QXrFAON+gHa/MUx1
 ZJks7/QuCpgur3l7CEXiQ==
X-Spam-Flag: NO
UI-OutboundReport: notjunk:1;M01:P0:uIQmWX18GOI=;xAxw/uBgeTmoxKyzeqhr+CTIfNX
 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

Hi Abhishek,

On Sun, 6 Dec 2026 12:30:42 +0530, Abhishek Agarwal wrote:
 > The Linux fsmonitor listener loses track of directories in three ways.

Thanks for picking this up. I tested the series on top of 566b6997dd
(Git 2.98-rc0) on NixOS, x86_64, Linux 6.18:

 =C2=A0- t7527 passes completely with the series applied (74 tests). With
 =C2=A0 =C2=A0the new t7527 but without the fixes, exactly the four new te=
sts
 =C2=A0 =C2=A0fail, and the other 70 pass in both cases.

 =C2=A0- My reproduction from the earlier thread, and a larger case closer
 =C2=A0 =C2=A0to what bit me in practice (renaming a directory with severa=
l
 =C2=A0 =C2=A0levels of subdirectories, editing files at each level, then
 =C2=A0 =C2=A0renaming a subdirectory inside it again), now give the same
 =C2=A0 =C2=A0"git status" output as with core.fsmonitor=3Dfalse. Without =
the
 =C2=A0 =C2=A0series, every edit below the renamed directory was missing.

Two comments, neither of which affects the results above:

1. In 3/3, a failure to add the watch is only traced:

 >> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 if (add_watch(path, data))
 >> + trace_printf_key(&trace_fsmonitor,
 >> +=C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0=
 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0 =C2=A0"failed to =
add watch for=20
'%s'", path);

 =C2=A0 =C2=A0This follows the existing code for the matched-cookie branch=
, but
 =C2=A0 =C2=A0if the watch cannot be added (e.g. when the watch limit is r=
eached),
 =C2=A0 =C2=A0changes in that directory are silently missed again. The han=
dler
 =C2=A0 =C2=A0for newly created directories sets SHUTDOWN_ERROR instead, s=
o the
 =C2=A0 =C2=A0client falls back to a full scan. Would it make sense to do =
the
 =C2=A0 =C2=A0same in both branches of rename_dir()?

2. Pending renames still identify their watch by path: add_dir_rename()
 =C2=A0 =C2=A0stores re->dir, and rename_dir() looks it up in revwatches w=
ith
 =C2=A0 =C2=A0NULL keydata. With two watches under one path (the situation=
 from
 =C2=A0 =C2=A01/3), that lookup can find either one, and if a subdirectory=
 with
 =C2=A0 =C2=A0a pending rename gets its path updated by update_watch_path(=
) in
 =C2=A0 =C2=A0between, the lookup by the old path fails. I have not hit ei=
ther
 =C2=A0 =C2=A0case, so this is only a suggestion for hardening: storing th=
e watch
 =C2=A0 =C2=A0descriptor in the rename entry (it is known in add_dir_renam=
e())
 =C2=A0 =C2=A0would make the lookup in rename_dir() unambiguous.

Two smaller things: the new test in 2/3 could use
check_fsmonitor_status from 1/3, which would also notice a daemon that
died, and update_watch_path() could mention in a comment that calling
inotify_add_watch() without IN_MASK_CREATE replaces the event mask,
which is harmless here because it is the same WATCH_MASK.

Tested-by: Nicolas Riebesel <nicolas@adamatec.com>

Thanks,
Nicolas

