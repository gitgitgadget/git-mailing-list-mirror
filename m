Authentication-Results: smtp.subspace.kernel.org; arc=none smtp.remote-ip=213.80.101.71
ARC-Seal: i=1; d=subspace.kernel.org; s=arc20261015; a=rsa-sha256; cv=none;
	t=1797025608;
	b=Th8dFGcctPQHPtKxhvzT5M6wNxbvLrrp4qhlehSNZzwlzAiXatFOAItbmRk6MbpQQYUz
	 PmdSa4myHcGV9FExh+fc8edzlcLS7KSeB6+qKiRFy6EMxpgmDgwGd/wnigg+N0plOaRQe
	 2lI8VL5MS68+jw0H0v7VC25WqM11OZfPBTrjDFnwubGYjCLckww/SyDemKd/UfjHXJ6Yv
	 GZ/EJd7HcLlVqUJEb1ox4TM9t7FpFL+/+/OUeF5TZJDNiMPv6PhTquedn1Sp0qJyPHhsa
	 jhf8lXAOAEtV+0G6P0G7j11fPyfFAG1jEmQrxcSyIePmuqDK+XrsqO4bWtD6Rz0LNNA==
ARC-Message-Signature: i=1; d=subspace.kernel.org; s=arc20261015;
	a=rsa-sha256; c=relaxed/relaxed; t=1797025608;
	h=DMARC-Filter:Received:X-Virus-Scanned:X-Spam-Flag:X-Spam-Score:
	 X-Spam-Level:X-Spam-Status:Received:Received:Received:DKIM-Signature:
	 Message-ID:Date:MIME-Version:User-Agent:Content-Language:To:From:
	 Subject:Autocrypt:Content-Type:Content-Transfer-Encoding:
	 X-Last-TLS-Session-Version;
	bh=1Hc1Ue5jrHRoiJ+kPe19GAC+Q8fVC2zXTLDiOleikqg=;
	b=nSh3e93q3yEGzA8dTIjNPVLS0pY13+zOGJutNHtAiP1rdL3n2elDeLoOWni60oQ1xHnD
	 f9ordbMkqVzwhPsDylhF0DFklyI0XG830GGzWkNXfM6ysG+R5JEsE/UZw9MWvhbbs6+lO
	 Cq1psoxbMwMZv1rUuJ/ddpQzU0Z8lrIZzKnUA34075zi6DQYAg/H4a5iP1c4w4uiLGl3y
	 RpPnxZweBm56eF32mqvTh5KIj/jlxP2foTMsYuBmDHwf9nuXnTK/J8yamXxK5e/yjHlvX
	 C2DBVIewTnW+V7vICr3jOC6T6NEfppTadu83NJTbZA7Pqv394ghQv2nTvkefzjuSqKQ==
ARC-Authentication-Results: i=1; smtp.subspace.kernel.org; 
	dmarc=pass header.from=jontes.page;
	spf=pass smtp.mailfrom=jontes.page;
	dkim=pass header.d=jontes.page header.i=@jontes.page header.a=rsa-sha256 header.s=dkim header.b=JRXLe08v;
	arc=none smtp.remote-ip=213.80.101.71
Received: from ste-pvt-msa2.bahnhof.se (ste-pvt-msa2.bahnhof.se [213.80.101.71])
	(using TLSv1.3 with cipher TLS_AES_256_GCM_SHA384 (256/256 bits)
	 key-exchange X25519 server-signature ECDSA (prime256v1) server-digest SHA256)
	(No client certificate requested)
	by smtp.subspace.kernel.org (Postfix) with ESMTPS id 0AA65606A31A
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 21:46:46 +0000 (UTC)
DMARC-Filter: OpenDMARC Filter v1.4.2 smtp.subspace.kernel.org 0AA65606A31A
Authentication-Results: smtp.subspace.kernel.org; dmarc=pass (p=reject dis=none) header.from=jontes.page
Authentication-Results: smtp.subspace.kernel.org; spf=pass smtp.mailfrom=jontes.page
Authentication-Results: smtp.subspace.kernel.org;
	dkim=pass (2048-bit key, unprotected) header.d=jontes.page header.i=@jontes.page header.a=rsa-sha256 header.s=dkim header.b=JRXLe08v
Received: from localhost (localhost [127.0.0.1])
	by ste-pvt-msa2.bahnhof.se (Postfix) with ESMTP id E8D1B3FF34
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 22:46:38 +0100 (CET)
X-Virus-Scanned: Debian amavisd-new at bahnhof.se
X-Spam-Flag: NO
X-Spam-Score: -2.1
X-Spam-Level:
Authentication-Results: ste-pvt-msa2.bahnhof.se (amavisd-new);
	dkim=pass (2048-bit key) header.d=jontes.page
Received: from ste-pvt-msa2.bahnhof.se ([127.0.0.1])
	by localhost (ste-pvt-msa2.bahnhof.se [127.0.0.1]) (amavisd-new, port 10024)
	with ESMTP id 6nqafUqbnWXQ for <git@vger.kernel.org>;
	Fri, 11 Dec 2026 22:46:36 +0100 (CET)
Received: 
	by ste-pvt-msa2.bahnhof.se (Postfix) with ESMTPA id 8ED333FB77
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 22:46:36 +0100 (CET)
Received: from [127.0.0.1] (localhost [127.0.0.1]) by localhost (Mailerdaemon) with ESMTPSA id CE73F43804
	for <git@vger.kernel.org>; Fri, 11 Dec 2026 22:46:33 +0100 (CET)
DKIM-Signature: v=1; a=rsa-sha256; c=relaxed/relaxed; d=jontes.page; s=dkim;
	t=1797025593; h=from:subject:date:message-id:to:mime-version:content-type:
	 content-transfer-encoding:content-language:autocrypt;
	bh=1Hc1Ue5jrHRoiJ+kPe19GAC+Q8fVC2zXTLDiOleikqg=;
	b=JRXLe08veoweQ5Qj4ItcGGNbbVPGWJ5De1CTSwBc8qhH/as4MNMZ9x3zrGqpnZUJXWtUmI
	k0VeA3C4GqdfJmcJ2bDQcXWSc7ZcLET78l1ej7HhzF1jBNXGTgQyAWCNNstF3AWq4KR6ik
	E1dpIgFM9t07X1/w1QmHnvClxbh3D4l+PgvScSGN487OauEYWt7TyZsxQgC60vVRQc31Pc
	KD6dwkaZs/eBdQrsKYWoWEOLdgg4nSOFyhAjQrDarAwefV+0LNAer62frpjSzmm3P9PD98
	NStQufzrM2Iw6xE8ZeGXRYXy099KxdpM7FYi3PiichvVM1IB9sEme6PMCNTupA==
Message-ID: <f9a23991-c3e9-4310-8ae2-4457beca6c23@jontes.page>
Date: Fri, 11 Dec 2026 22:46:29 +0100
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
Content-Language: en-US, sv-SE
To: "git@vger.kernel.org" <git@vger.kernel.org>
From: Jonatan Holmgren <jonatan@jontes.page>
Subject: [RFC] Downloading files/directories from remotes
Autocrypt: addr=jonatan@jontes.page; keydata=
 xsBNBGk7AzEBCADfKU896PNW7nxXtZaJp2oOVXbPHutBrfiGG8XAxqtSs3HQIZN96SVFSVLP
 XLX2iYUtL0VynTAhxnvnbbaPSIMfyNDkXJV7PTv7SAWzKBqe8FK8i24MjEPt5KZ5k8RZypvN
 3gITqGC9w2VE7UvaPsGySRz7m3VvyC6nM8ebertEJL7hGsUqYChmgDh5ub1FmaapEgv8SCBF
 HUyI+ngeeuG0x6cSTJKGtILPyERETY+4u+6R9f7OysqVturUvwQGjaYSmKpC1/Dmhsy6K3IF
 upgeRhL5l5xYVomx/P2WctMQTE0JmyLaLoAhn97g53XXMSU4kncKdH5aw3kVhC9e2v5tABEB
 AAHNK0pvbmF0YW4gTG92ZSBIb2xtZ3JlbiA8am9uYXRhbkBqb250ZXMucGFnZT7CwJcEEwEI
 AEEWIQRY5/Zk+ojqVw9nWxsLlDHy9wLKvwUCanZUMQIbAwUJAiyivwULCQgHAgIiAgYVCgkI
 CwIEFgIDAQIeBwIXgAAKCRALlDHy9wLKv1+6B/90iWkjA9QG3TMbEssDhuFNZteOczamcOLW
 jIJ+rTHNjM5/W3lZBkLKuWeLvGdo1lu82bxzn0EjbcotOtLk8Et9o/XFP1UJyDT5pOScZ8ar
 foiY2fRWXCjGQ64Iz/Dl6eIbGQznZPPV0yp9BT/6TCoc2waayAo/T5BcDHPmTQiyV2gZn4HP
 ShxBl5cQBT0DddeEhg6472tYUnRn3mKouyNrrbM3c4eBbdjdrx9UoCTwaHdSVTGJngGOq4cE
 dTq5o7w1cKW9xIXTWTZ7o1UozilpTRZGSut5KfxkiKVw8A9z4NSk7cb9bsw6o1SHQhdhC/NZ
 ggVY2P9n1K78ZL33QUVdzsBNBGk7AzEBCADB+rt3zbY/vPL5IxeztguTR6FsaHA2PL1Q62T8
 5YJEwbP6VC9d5mJqWKbOjSG9Ne3+a0qlxOWzMnjFBko/qS3VjCCgQmO0AVMpsQO9OQSDYprJ
 v9Ul2EMoDsUv2o4Mr/RzPPspXrTi08t55yoqXu8AWOm0SWSf58+4klWBDFZTrMolVnoG5Cx4
 cwV6bSvPQbkTDb51w5Gjf4inNT/WYOfUrsJXehm5olOtw2XrH96YMvx5Jdw61wHMU+IErnlZ
 G9Z0u4KBDwMcJX/hPl0S3yi0tztnM6PcbwQ/BJMwPdcp3J8yqx6c7NvGhR1vFlyYYhwkvZKq
 f3uumgcdBn/fXDmfABEBAAHCwHwEGAEIACYWIQRY5/Zk+ojqVw9nWxsLlDHy9wLKvwUCaTsD
 MQIbDAUJAeDUfwAKCRALlDHy9wLKv6V+CADGgArvUyA1iDajf9ZePUtEjLLOAfzknSYCfgjv
 4xhR7XwYhQjK9YaedCkNtW6BV3xBCJqEMU0G55Yef7z0buXLLNShwZHVWYh/jHOQ4N/9tk3o
 f/Yv1WCugW5vcTpYNTBTFmPhmuy9KP56kbiHdg+8tGVtezWWxzgb9+ij58p11+abuZ47d4b9
 izkbJ9TdCBANS6GJ+D4VQ73zE9NzJSxWmo2nsHuiuPZ+Vcmn3+CH8bchm7wZLoof8xhh++Y2
 c+BhZBBx3+fS6kAaYEbrK7FfcXZ7oUHHzEtBRdGVySSaAM8tTNnorRj86JxRzPPfW7+sbPVv
 hgEaxRiE8q/AMlfe
Content-Type: text/plain; charset=UTF-8; format=flowed
Content-Transfer-Encoding: 7bit
X-Last-TLS-Session-Version: TLSv1.3

Hi again,

I'd like to propose an easier way to download individual files or 
directories from a remote without creating a local repository. The UX 
could look something like this:
`git download git@remote.example:repo.git HEAD Documentation/` [1]

The motivation is to support developers interested in obtaining a subset 
of a repository's contents rather than working with the repo itself. 
Examples include config file examples, docs, etc.

Currently this can be achieved with:
`git archive --remote=<someremote> HEAD <somepath> | tar -xf -`

However this requires the remote to support git-upload-archive, which is 
not widely available.

Alternatively, one can combine shallow partial clone with a sparse 
checkout, copy the desired files and remove the temp repo. That does not 
spark joy.

There appears to be considerable user demand for something like this. 
For example the following SO question has over two million views:
https://stackoverflow.com/questions/7106012/

Since the proposed implementation would already support retrieving tree 
objects independently of file contents, it could also enable shell 
completion of remote paths without downloading the corresponding blobs.

Several third party tools are available:
https://github.com/MinhasKamal/DownGit
https://github.com/Rich-Harris/degit

These solutions are often forge-specific because they rely on non-Git 
protocol interfaces.

I'd like to see something that does a partial clone and shallow fetch 
and does not leave a git repo behind.

Would this be something worth having in Git itself or is this too far 
out of scope? I'd be interested in working on it of course.

[1] I reckon it's pretty scary to add a new porcelain top-level command, 
no? Maybe this is a job for extending `git archive`, which has a very 
similar syntax? Just sharing my thoughts.

Jonatan Holmgren
